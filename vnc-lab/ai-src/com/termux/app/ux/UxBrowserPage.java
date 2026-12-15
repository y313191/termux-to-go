package com.termux.app.ux;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.app.Dialog;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.net.Uri;
import android.text.InputType;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.view.Window;
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.Locale;

import org.mozilla.geckoview.AllowOrDeny;
import org.mozilla.geckoview.GeckoResult;
import org.mozilla.geckoview.GeckoRuntime;
import org.mozilla.geckoview.GeckoRuntimeSettings;
import org.mozilla.geckoview.GeckoSession;
import org.mozilla.geckoview.GeckoView;

/**
 * "浏览" bottom-tab page: an in-app browser backed by <b>GeckoView</b> (Mozilla's engine), NOT the
 * system WebView.
 *
 * <p>Why GeckoView: this device's system WebView is stuck at Chrome 97 (shipped in the MIUI
 * firmware, no supported way to upgrade on Android 11). Modern sites — GitHub's React SPA is the
 * canonical case — download their CSS fine but their JS bundle cannot boot on 97, so they render
 * as a bare unstyled skeleton. Bundling GeckoView puts a current engine inside the app, completely
 * independent of whatever the ROM ships, so those pages render correctly.
 *
 * <p>Cost, stated plainly: libxul.so alone is ~156MB and the whole engine adds ~180MB of native
 * libraries + a 15MB omni.ja, so the APK grows from ~44MB to ~220MB. That is the price of not
 * depending on the system WebView, and it was an explicit, accepted trade-off.
 *
 * <p>Structure: a single compact top bar (Via-style), then the GeckoView filling the rest:
 * <pre>
 *   [ ← ] [ → ] [ —— address pill (flex) —— ] [ ⟳ ] [ ⋮ ]
 * </pre>
 * Rare actions (home / open in system browser / copy URL) live in the ⋮ menu.
 *
 * <p>Address-field behaviour:
 * <ul>
 *   <li>first tap (field not focused) → select the whole URL so typing replaces it;</li>
 *   <li>tapping again while already editing → place the caret normally (character-level edits).</li>
 * </ul>
 * This must live in onTouch — EditText consumes touches itself and never fires View.onClick.
 */
public class UxBrowserPage extends UxBasePage implements UxBrowserPages.Host {

    private static final String HOME_URL = "https://www.bing.com/";

    /** One GeckoRuntime per process (it owns the engine); shared by every browser session. */
    private static GeckoRuntime sRuntime;

    /**
     * URL handed over from other pages (e.g. the update card's "打开网页"). Consumed by onShow()
     * once the browser tab becomes visible, so the caller only needs switchTo(browse index).
     */
    private static String sPendingUrl;

    private LinearLayout rootLayout;
    private EditText address;
    private ProgressBar progress;
    private GeckoView geckoView;
    private GeckoSession session;
    private ImageView back;
    private ImageView forward;
    private ImageView reload;
    private ImageView more;
    private LinearLayout noticeBar;
    private TextView noticeText;
    /** Open tabs, in strip order. Each holds its own page history. */
    private final java.util.List<GeckoSession> tabSessions = new java.util.ArrayList<>();
    private final java.util.List<String> tabTitles = new java.util.ArrayList<>();
    private final java.util.List<String> tabUrls = new java.util.ArrayList<>();
    private int activeTab;
    /** Incognito: skip history recording. */
    private boolean incognito;

    /** Pending <input type=file> prompt; the document picker result arrives via UxVpnPage.handleFileResult. */
    private static volatile GeckoResult<GeckoSession.PromptDelegate.PromptResponse> sFilePromptResult;
    private static volatile GeckoSession.PromptDelegate.FilePrompt sFilePrompt;

    private FrameLayout contentWrap;
    private FrameLayout overlayHost;
    /** Transparent full-screen host for the floating web-debug (F12) window. */
    private FrameLayout floatHost;
    /** Current floating debug window wrapper, null when closed. */
    private View devPanel;
    private View newTabView;
    /** In-page find bar (keyword + prev/next + match counter), floats at the top of contentWrap. */
    private LinearLayout findBar;
    private EditText findInput;
    private TextView findCount;
    private boolean findBarShown;
    private int findSeq;
    /** Via-style bottom tab switcher: scrim + rounded sheet with tab rows and a + button. */
    private FrameLayout tabSheetHost;
    private LinearLayout tabSheet;
    private LinearLayout tabRows;
    private ScrollView tabScroll;
    private View tabScrim;
    private boolean tabSheetShown;
    private LinearLayout bottomBar;
    private ImageView navBack;
    private ImageView navForward;
    private TextView tabCounterView;

    private int pageBg;
    private int barBg;
    private int stroke;
    private int textMain;
    private int textDim;
    private int accent;

    private boolean sessionReady;
    private boolean pageLoading;
    private boolean canGoBack;
    private boolean canGoForward;
    private boolean addressHadFocusOnDown;
    private boolean loadRequested;
    /** Current page title (set by Gecko), used as the bookmark label when adding one. */
    private String currentTitle = "";
    /** Last committed URL of the active tab (survives the address bar showing the title). */
    private String lastUrl = "";
    /** Desktop (true) vs mobile (false) user-agent mode. */
    private boolean desktopUa;

    public UxBrowserPage(UxShellActivity a) {
        super(a);
    }

    // ---- session restore (reopen last tabs) --------------------------------

    private static final String PREF_RESTORE = "restore_tabs";
    private static final String PREF_LAST_TABS = "last_tabs";
    private static final String PREF_LAST_ACTIVE = "last_active_tab";

    /** Persist the current tab URLs + active index so the next launch can reopen them. */
    private void saveTabState() {
        try {
            if (incognito) {
                return;
            }
            if (!browserSettings().getBoolean(PREF_RESTORE, true)) {
                return;
            }
            int n = tabSessions.size();
            if (n <= 0) {
                return;
            }
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < n; i++) {
                if (i > 0) {
                    sb.append('\n');
                }
                String u = i < tabUrls.size() ? tabUrls.get(i) : "";
                if (u == null) {
                    u = "";
                }
                sb.append(u.replace("\n", "").replace("\r", ""));
            }
            browserSettings().edit()
                    .putString(PREF_LAST_TABS, sb.toString())
                    .putInt(PREF_LAST_ACTIVE, activeTab)
                    .apply();
        } catch (Throwable ignored) {
        }
    }

    /**
     * Reopen the tabs from the last session (when the setting is on).
     * Returns true when at least one saved tab was restored (so the home page is not loaded).
     */
    private boolean restoreLastTabs() {
        if (incognito) {
            return false;
        }
        try {
            if (!browserSettings().getBoolean(PREF_RESTORE, true)) {
                return false;
            }
            String saved = browserSettings().getString(PREF_LAST_TABS, "");
            if (saved == null || saved.isEmpty()) {
                return false;
            }
            String[] raw = saved.split("\n", -1);
            java.util.List<String> urls = new java.util.ArrayList<String>();
            for (int i = 0; i < raw.length; i++) {
                String u = raw[i] == null ? "" : raw[i].trim();
                // only restore real web pages / blank tabs; drop junk schemes
                if (u.isEmpty() || u.startsWith("http://") || u.startsWith("https://")
                        || u.startsWith("about:")) {
                    urls.add(u);
                }
            }
            if (urls.isEmpty()) {
                return false;
            }
            boolean anyWeb = false;
            for (int i = 0; i < urls.size(); i++) {
                if (!urls.get(i).isEmpty() && !"about:blank".equals(urls.get(i))) {
                    anyWeb = true;
                    break;
                }
            }
            if (!anyWeb) {
                return false;
            }

            // First tab reuses the already-created session.
            GeckoSession first = session;
            String u0 = urls.get(0);
            tabUrls.set(0, u0);
            tabTitles.set(0, u0.isEmpty() || "about:blank".equals(u0) ? "新标签" : hostOf(u0));
            GeckoSession prev = session;
            for (int i = 1; i < urls.size(); i++) {
                String u = urls.get(i);
                GeckoSession ns = new GeckoSession();
                ns.open(sRuntime);
                ns.setActive(true);
                tabSessions.add(ns);
                tabTitles.add(u.isEmpty() || "about:blank".equals(u) ? "新标签" : hostOf(u));
                tabUrls.add(u);
                // bind delegates while the field temporarily points at ns (same trick as
                // openBackgroundTab) so background tabs also get titles/URLs updated.
                session = ns;
                bindDelegates();
                session = prev;
            }

            int want = browserSettings().getInt(PREF_LAST_ACTIVE, 0);
            if (want < 0 || want >= tabSessions.size()) {
                want = 0;
            }
            activeTab = want;
            session = tabSessions.get(want);
            lastUrl = want < tabUrls.size() ? tabUrls.get(want) : "";
            currentTitle = want < tabTitles.size() ? tabTitles.get(want) : "";
            geckoView.setSession(session);
            bindDelegates();

            for (int i = 0; i < urls.size(); i++) {
                String u = urls.get(i);
                if (!u.isEmpty() && !"about:blank".equals(u)) {
                    try {
                        tabSessions.get(i).loadUri(u);
                    } catch (Throwable ignored) {
                    }
                } else if (i == activeTab) {
                    showNewTabPage();
                }
            }
            refreshTabCounter();
            refreshNavButtons();
            refreshAddressDisplay();
            updateNewTabVisibility();
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    // ---- search engine settings --------------------------------------------

    public static final String[] SEARCH_NAMES = {"必应", "百度", "Google", "自定义"};
    public static final String[] SEARCH_IDS = {"bing", "baidu", "google", "custom"};
    public static final String SEARCH_BING = "https://www.bing.com/search?q=%s";
    public static final String SEARCH_BAIDU = "https://www.baidu.com/s?wd=%s";
    public static final String SEARCH_GOOGLE = "https://www.google.com/search?q=%s";

    private static android.content.SharedPreferences searchPrefs(android.content.Context c) {
        return c.getSharedPreferences("ux_browser_settings", Context.MODE_PRIVATE);
    }

    /** Stable id: bing / baidu / google / custom. */
    public static String searchEngineId(Context c) {
        String id = searchPrefs(c).getString("search_engine", "bing");
        return id == null ? "bing" : id;
    }

    /** Human-readable name of the active engine (for the settings row / toasts). */
    public static String searchEngineName(Context c) {
        String id = searchEngineId(c);
        for (int i = 0; i < SEARCH_IDS.length; i++) {
            if (SEARCH_IDS[i].equals(id)) {
                return SEARCH_NAMES[i];
            }
        }
        return SEARCH_NAMES[0];
    }

    /** URL template of the active engine, always containing "%s" for the query. */
    public static String searchTemplate(Context c) {
        String id = searchEngineId(c);
        if ("baidu".equals(id)) {
            return SEARCH_BAIDU;
        }
        if ("google".equals(id)) {
            return SEARCH_GOOGLE;
        }
        if ("custom".equals(id)) {
            String t = searchPrefs(c).getString("search_custom", "");
            if (t != null && !t.trim().isEmpty()) {
                return normalizeSearchTemplate(t.trim());
            }
        }
        return SEARCH_BING;
    }

    /** Store a custom search template, accepting {query} / bare ?q= forms and forcing %s. */
    public static String normalizeSearchTemplate(String raw) {
        String t = raw == null ? "" : raw.trim();
        if (t.isEmpty()) {
            return SEARCH_BING;
        }
        if (t.contains("%s")) {
            return t;
        }
        if (t.contains("{query}")) {
            return t.replace("{query}", "%s");
        }
        if (t.contains("{q}")) {
            return t.replace("{q}", "%s");
        }
        return t + (t.contains("?") ? (t.endsWith("?") || t.endsWith("&") ? "" : "&") : "?")
                + "q=%s";
    }

    public static void setSearchEngine(Context c, String id, String customTemplate) {
        android.content.SharedPreferences.Editor e = searchPrefs(c).edit();
        e.putString("search_engine", id == null ? "bing" : id);
        if ("custom".equals(id) && customTemplate != null) {
            e.putString("search_custom", normalizeSearchTemplate(customTemplate));
        }
        e.apply();
    }

    /** Build the search results URL for a query with the active engine. */
    public static String searchUrl(Context c, String query) {
        String tpl = searchTemplate(c);
        String enc;
        try {
            enc = Uri.encode(query == null ? "" : query);
        } catch (Throwable t) {
            enc = query == null ? "" : query;
        }
        return tpl.replace("%s", enc);
    }

    /** Ask the browser tab to load a URL the next time it is shown. */
    public static void requestOpenUrl(String url) {
        sPendingUrl = url;
    }

    /** Pending flag: the UA toggle came from the settings page, so reload on next show. */
    private static boolean sPendingUaReload;

    /** Ask the browser to re-read the UA pref and reload the page on next show. */
    public static void requestUaReload() {
        sPendingUaReload = true;
    }

    @Override
    public void onCreate(Context ctx, ViewGroup container) {
        resolveTheme();

        rootLayout = new LinearLayout(ctx);
        rootLayout.setOrientation(LinearLayout.VERTICAL);
        rootLayout.setBackgroundColor(pageBg);
        rootLayout.setLayoutParams(new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // ---- top bar: ONE compact row (Via-style) -----------------------
        LinearLayout topBar = new LinearLayout(ctx);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setGravity(Gravity.CENTER_VERTICAL);
        topBar.setBackgroundColor(barBg);
        topBar.setPadding(dp(4), dp(6), dp(4), dp(6));

        back = barIcon(ctx, "ux_ic_back");
        forward = barIcon(ctx, "ux_ic_forward");   // used by the bottom bar
        reload = barIcon(ctx, "ux_ic_refresh");
        more = barIcon(ctx, "ux_ic_more");

        topBar.addView(back, barIconLp());

        address = new EditText(ctx);
        address.setSingleLine(true);
        address.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        address.setImeOptions(EditorInfo.IME_ACTION_GO);
        address.setTextSize(13.5f);
        address.setTextColor(textMain);
        address.setHint("输入网址或搜索");
        address.setHintTextColor(textDim);
        address.setPadding(dp(14), dp(9), dp(14), dp(9));
        address.setBackground(pillBg());
        LinearLayout.LayoutParams addrLp = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        addrLp.leftMargin = dp(2);
        addrLp.rightMargin = dp(2);
        topBar.addView(address, addrLp);

        topBar.addView(reload, barIconLp());

        // Close the browser entirely (all tabs + GeckoSession). The top-left arrow only leaves
        // the page for the app's 更多 tab and keeps the tabs alive; this is the real "关闭".
        TextView closeBrowserBtn = new TextView(ctx);
        closeBrowserBtn.setText("关闭");
        closeBrowserBtn.setTextSize(13f);
        closeBrowserBtn.setGravity(Gravity.CENTER);
        closeBrowserBtn.setTextColor(textMain);
        closeBrowserBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        closeBrowserBtn.setPadding(dp(10), 0, dp(10), 0);
        closeBrowserBtn.setBackground(rippleCircle());
        closeBrowserBtn.setClickable(true);
        closeBrowserBtn.setFocusable(true);
        closeBrowserBtn.setContentDescription("关闭浏览器");
        closeBrowserBtn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                closeBrowser();
            }
        });
        topBar.addView(closeBrowserBtn, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, dp(40)));
        rootLayout.addView(topBar);

        // Address field: first tap selects all; later taps edit at the caret.
        address.setSelectAllOnFocus(true);
        address.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            public void onFocusChange(View v, boolean hasFocus) {
                if (hasFocus) {
                    String url = rawUrl();
                    if (url != null && !url.isEmpty() && !"about:blank".equals(url)) {
                        address.setText(url);
                        address.selectAll();
                    } else {
                        address.setText("");
                    }
                } else {
                    refreshAddressDisplay();
                }
            }
        });
        address.setOnTouchListener(new View.OnTouchListener() {
            public boolean onTouch(View v, MotionEvent event) {
                if (address == null) {
                    return false;
                }
                if (event.getAction() == MotionEvent.ACTION_DOWN) {
                    addressHadFocusOnDown = address.hasFocus();
                    return false;
                }
                // First tap (field was NOT focused) clears the old URL so the next input starts
                // fresh. selectAll() raced with fast input ("egithub.comxample.com"), clearing is
                // bullet-proof. A later tap while already editing does nothing, so the caret lands
                // where the user taps and the URL can still be edited character by character.
                if (event.getAction() == MotionEvent.ACTION_UP && !addressHadFocusOnDown) {
                    String url = rawUrl();
                    if (url != null && !url.isEmpty() && !"about:blank".equals(url)) {
                        address.setText(url);
                        address.selectAll();
                    } else {
                        address.setText("");
                    }
                }
                return false;
            }
        });
        address.setOnEditorActionListener(new TextView.OnEditorActionListener() {
            public boolean onEditorAction(TextView v, int actionId, KeyEvent event) {
                if (actionId == EditorInfo.IME_ACTION_GO
                        || (event != null && event.getKeyCode() == KeyEvent.KEYCODE_ENTER)) {
                    submitAddress();
                    return true;
                }
                return false;
            }
        });

        // ---- progress line (thin, under the bar) -------------------------
        progress = new ProgressBar(ctx, null, android.R.attr.progressBarStyleHorizontal);
        progress.setMax(100);
        progress.setVisibility(View.GONE);
        rootLayout.addView(progress, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(2)));

        // ---- nav / reload / more handlers -------------------------------
        // Top-left: leave the browser and return to the app's 更多 page. Page history lives on
        // the bottom bar (退回/前进), so this is unambiguous.
        back.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                activity.switchTo(UxTabNav.MORE_PAGE);
            }
        });
        forward.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (session != null && canGoForward) {
                    session.goForward();
                }
            }
        });
        reload.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (session == null) {
                    return;
                }
                if (pageLoading) {
                    session.stop();
                } else {
                    session.reload();
                }
            }
        });
        more.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                showMoreMenu(v);
            }
        });

        // ---- render-fail notice bar (hidden until a page cannot render) ---
        noticeBar = new LinearLayout(ctx);
        noticeBar.setOrientation(LinearLayout.HORIZONTAL);
        noticeBar.setGravity(Gravity.CENTER_VERTICAL);
        noticeBar.setPadding(dp(12), dp(8), dp(8), dp(8));
        GradientDrawable noticeBg = new GradientDrawable();
        noticeBg.setColor(0x1F000000);
        noticeBar.setBackground(noticeBg);
        noticeBar.setVisibility(View.GONE);

        noticeText = new TextView(ctx);
        noticeText.setTextSize(12f);
        noticeText.setTextColor(textDim);
        noticeText.setText("此站显示不全，建议用系统浏览器打开");
        noticeBar.addView(noticeText, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView noticeBtn = new TextView(ctx);
        noticeBtn.setText("用浏览器打开");
        noticeBtn.setTextSize(12f);
        noticeBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        noticeBtn.setTextColor(0xFFFFFFFF);
        noticeBtn.setGravity(Gravity.CENTER);
        noticeBtn.setPadding(dp(12), dp(5), dp(12), dp(5));
        GradientDrawable nb = new GradientDrawable();
        nb.setColor(accent);
        nb.setCornerRadius(dp(14));
        noticeBtn.setBackground(nb);
        LinearLayout.LayoutParams nbLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        nbLp.leftMargin = dp(8);
        noticeBar.addView(noticeBtn, nbLp);
        noticeBtn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                openInSystemBrowser(currentUrl());
            }
        });
        rootLayout.addView(noticeBar);

        // ---- divider + gecko view ---------------------------------------
        View divider = new View(ctx);
        divider.setBackgroundColor(stroke);
        rootLayout.addView(divider, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(1)));

        contentWrap = new FrameLayout(ctx);
        rootLayout.addView(contentWrap, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        geckoView = new GeckoView(ctx);
        geckoView.setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        // Keep MIUI's autofill framework away from the engine. Its "miui.autofill" service returns
        // code -1 on this ROM and Gecko then dereferences the null session and SIGSEGVs on any
        // page with a form. Excluding the whole subtree from autofill stops the system from ever
        // being consulted for the web view.
        try {
            geckoView.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS);
        } catch (Throwable ignored) {
        }
        contentWrap.addView(geckoView);
        try {
            geckoView.setBackgroundColor(pageBg);
        } catch (Throwable ignored) {
        }

        initGecko(ctx);

        // Native "new tab" surface: shown while the session is on about:blank, so the first
        // screen is a search box + bookmarks instead of a blank white page.
        newTabView = buildNewTabPage(ctx);
        FrameLayout.LayoutParams ntlp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        contentWrap.addView(newTabView, ntlp);

        // Find-in-page bar: overlays the top of the web content while searching.
        findBar = buildFindBar(ctx);
        FrameLayout.LayoutParams fblp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        fblp.gravity = Gravity.TOP;
        contentWrap.addView(findBar, fblp);

        // Tab switcher sheet sits above the web content (top bar + bottom bar stay usable),
        // mirroring Via: dimmed page, rounded bottom sheet with tab rows + a centered "+".
        tabSheetHost = buildTabSheet(ctx);
        contentWrap.addView(tabSheetHost, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        buildBottomBar(ctx);

        FrameLayout rootFrame = new FrameLayout(ctx);
        rootFrame.addView(rootLayout, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // Full-screen overlay for the in-browser pages (bookmarks / downloads / settings), so they
        // read as real pages (covering the browser chrome) rather than a floating dialog.
        overlayHost = new FrameLayout(ctx);
        overlayHost.setVisibility(View.GONE);
        overlayHost.setBackgroundColor(pageBg);
        rootFrame.addView(overlayHost, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // Transparent layer for the floating F12 debug window. It is not clickable, so touches
        // outside the floating card fall through to the browser underneath.
        floatHost = new FrameLayout(ctx);
        floatHost.setClipChildren(false);
        rootFrame.addView(floatHost, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        root = rootFrame;
        if (container != null) {
            container.addView(rootFrame);
        }
    }

    /** Show a full-screen in-browser page (bookmarks/downloads/settings) inside the overlay. */
    public void showOverlay(View page) {
        if (overlayHost == null || page == null) {
            return;
        }
        overlayHost.animate().cancel();
        int oldCount = overlayHost.getChildCount();
        for (int i = 0; i < oldCount; i++) {
            overlayHost.getChildAt(i).animate().cancel();
        }
        overlayHost.removeAllViews();
        overlayHost.addView(page, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        overlayHost.setVisibility(View.VISIBLE);
        overlayHost.setAlpha(1f);
        // Same gentle fade + lift (and click-feedback install) as the shell pages.
        UxPageAnim.animateIn(page);
    }

    /** Close the overlay page and return to the browser (fade + sink, then clear). */
    public void hideOverlay() {
        if (overlayHost == null || overlayHost.getVisibility() != View.VISIBLE) {
            return;
        }
        final View page = overlayHost.getChildCount() > 0
                ? overlayHost.getChildAt(0) : overlayHost;
        page.animate().cancel();
        final Runnable clear = new Runnable() {
            public void run() {
                if (overlayHost != null && overlayHost.getChildCount() > 0
                        && overlayHost.getChildAt(0) == page) {
                    overlayHost.setVisibility(View.GONE);
                    overlayHost.removeAllViews();
                }
            }
        };
        page.animate()
                .alpha(0f)
                .translationY(dp(14))
                .setDuration(170)
                .setInterpolator(new android.view.animation.AccelerateInterpolator(1.4f))
                .withEndAction(clear)
                .start();
        // Overlay pages (history / bookmarks / downloads) hand URLs over through
        // requestOpenUrl(); closing the overlay does NOT trigger onShow(), so the pending
        // URL must be consumed here or tapping a history/bookmark row does nothing.
        consumePendingUrl();
    }

    /** Load the URL handed over by another page (history / bookmarks rows, update card). */
    private void consumePendingUrl() {
        String pending = sPendingUrl;
        sPendingUrl = null;
        if (pending == null || pending.isEmpty() || session == null) {
            return;
        }
        try {
            if (newTabView != null) {
                newTabView.animate().cancel();
                newTabView.setVisibility(View.GONE);
                newTabView.setAlpha(1f);
            }
            hideKeyboard();
            session.loadUri(pending);
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------------ close browser

    /**
     * "关闭浏览器": ask first when there is something to lose (more than one tab or a real web
     * page), then tear every session down and leave the browser page.
     */
    private void closeBrowser() {
        int n = tabSessions.size();
        boolean hasPage = n > 1;
        for (int i = 0; i < tabUrls.size() && !hasPage; i++) {
            String u = tabUrls.get(i);
            if (u != null && !u.isEmpty() && !"about:blank".equals(u)) {
                hasPage = true;
            }
        }
        if (hasPage) {
            UxDialog.Opts o = new UxDialog.Opts();
            o.positive = "关闭";
            o.negative = "取消";
            o.onPositive = new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface d, int which) {
                    closeBrowserNow();
                }
            };
            UxDialog.message(activity, "关闭浏览器",
                    "将关闭 " + Math.max(1, n) + " 个标签页并停止加载。", o);
            return;
        }
        closeBrowserNow();
    }

    /** Close all tabs/sessions, release the engine view and return to the app's 更多 page. */
    private void closeBrowserNow() {
        hideDevTools();
        dismissTabSheetNow();
        closeFind();
        hideKeyboard();
        if (overlayHost != null && overlayHost.getVisibility() == View.VISIBLE) {
            hideOverlay();
        }
        try {
            if (geckoView != null) {
                geckoView.releaseSession();
            }
        } catch (Throwable ignored) {
        }
        for (int i = 0; i < tabSessions.size(); i++) {
            try {
                tabSessions.get(i).close();
            } catch (Throwable ignored) {
            }
        }
        tabSessions.clear();
        tabTitles.clear();
        tabUrls.clear();
        session = null;
        sessionReady = false;
        activeTab = 0;
        lastUrl = "";
        currentTitle = "";
        pageLoading = false;
        canGoBack = false;
        canGoForward = false;
        setReloadIcon();
        try {
            if (progress != null) {
                progress.setVisibility(View.GONE);
            }
            if (newTabView != null) {
                newTabView.animate().cancel();
                newTabView.setVisibility(View.GONE);
                newTabView.setAlpha(1f);
            }
            if (address != null) {
                address.setText("");
            }
        } catch (Throwable ignored) {
        }
        // Forget the closed tabs so a later browser launch starts clean instead of restoring them.
        try {
            browserSettings().edit()
                    .remove(PREF_LAST_TABS)
                    .remove(PREF_LAST_ACTIVE)
                    .apply();
        } catch (Throwable ignored) {
        }
        refreshNavButtons();
        refreshTabCounter();
        activity.switchTo(UxTabNav.MORE_PAGE);
    }

    // ------------------------------------------------------------------ gecko setup

    // ------------------------------------------------------------------ chrome

    /** Bottom bar, Via-style: five bare icons, no labels. */
    private void buildBottomBar(Context ctx) {
        View line = new View(ctx);
        line.setBackgroundColor(stroke);
        rootLayout.addView(line, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(1))));

        bottomBar = new LinearLayout(ctx);
        bottomBar.setOrientation(LinearLayout.HORIZONTAL);
        bottomBar.setGravity(Gravity.CENTER_VERTICAL);
        bottomBar.setBackgroundColor(barBg);
        rootLayout.addView(bottomBar, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(52)));

        navBack = navIcon("ux_ic_back", "网页后退", new View.OnClickListener() {
            public void onClick(View v) {
                if (session != null && canGoBack) {
                    session.goBack();
                }
            }
        });
        bottomBar.addView(navBack, barGlyphLp());

        navForward = navIcon("ux_ic_forward", "网页前进", new View.OnClickListener() {
            public void onClick(View v) {
                if (session != null && canGoForward) {
                    session.goForward();
                }
            }
        });
        bottomBar.addView(navForward, barGlyphLp());

        bottomBar.addView(navIcon("ux_ic_home", "主页", new View.OnClickListener() {
            public void onClick(View v) {
                if (session != null) {
                    session.loadUri(HOME_URL);
                }
            }
        }), barGlyphLp());

        bottomBar.addView(tabCounter(), barGlyphLp());

        bottomBar.addView(navIcon("ux_ic_more", "菜单", new View.OnClickListener() {
            public void onClick(View v) {
                showMorePanel();
            }
        }), barGlyphLp());
    }

    private ImageView navIcon(String drawableName, String desc, View.OnClickListener click) {
        ImageView iv = new ImageView(activity);
        int res = resDrawable(drawableName);
        if (res != 0) {
            iv.setImageResource(res);
        }
        iv.setColorFilter(textMain);
        iv.setPadding(dp(12), dp(12), dp(12), dp(12));
        iv.setClickable(true);
        iv.setContentDescription(desc);
        iv.setOnClickListener(click);
        return iv;
    }

    /** Tab count as a stroked square — reads as "how many tabs" without an icon. */
    private View tabCounter() {
        LinearLayout wrap = new LinearLayout(activity);
        wrap.setGravity(Gravity.CENTER);
        wrap.setClickable(true);
        wrap.setContentDescription("标签");
        wrap.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (tabSheetShown) {
                    hideTabSheet();
                } else {
                    showTabSheet();
                }
            }
        });

        tabCounterView = new TextView(activity);
        tabCounterView.setTextSize(11.5f);
        tabCounterView.setGravity(Gravity.CENTER);
        tabCounterView.setTextColor(textMain);
        tabCounterView.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0x00000000);
        bg.setCornerRadius(dp(5));
        bg.setStroke(Math.max(1, dp(1.4f)), textMain);
        tabCounterView.setBackground(bg);
        tabCounterView.setText(String.valueOf(Math.max(1, tabCount())));
        wrap.addView(tabCounterView, new LinearLayout.LayoutParams(dp(22), dp(22)));
        return wrap;
    }

    private void refreshTabCounter() {
        if (tabCounterView != null) {
            tabCounterView.setText(String.valueOf(Math.max(1, tabCount())));
        }
    }

    private LinearLayout.LayoutParams barGlyphLp() {
        return new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
    }

    /** First screen: wordmark, a search field that hands focus to the address bar, bookmarks. */
    private View buildNewTabPage(Context ctx) {
        ScrollView sv = new ScrollView(ctx);
        sv.setBackgroundColor(pageBg);
        sv.setFillViewport(true);

        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(22), dp(46), dp(22), dp(28));
        sv.addView(col, new ScrollView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView title = new TextView(ctx);
        title.setText("浏览");
        title.setTextSize(28f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        title.setTextColor(textMain);
        col.addView(title);

        TextView sub = new TextView(ctx);
        sub.setText("搜索或输入网址，或从下方书签开始");
        sub.setTextSize(12f);
        sub.setTextColor(textDim);
        sub.setPadding(0, dp(4), 0, 0);
        col.addView(sub);

        TextView search = new TextView(ctx);
        search.setText("搜索或输入网址");
        search.setTextSize(13.5f);
        search.setTextColor(textDim);
        search.setPadding(dp(16), dp(12), dp(16), dp(12));
        search.setBackground(pillBg());
        search.setClickable(true);
        search.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (address != null) {
                    address.requestFocus();
                }
            }
        });
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = dp(20);
        col.addView(search, slp);

        String[] marks = loadBookmarks();
        if (marks.length > 0) {
            TextView label = new TextView(ctx);
            label.setText("书签");
            label.setTextSize(12f);
            label.setTextColor(textDim);
            LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            llp.topMargin = dp(28);
            col.addView(label, llp);

            LinearLayout grid = new LinearLayout(ctx);
            grid.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams glp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            glp.topMargin = dp(10);
            col.addView(grid, glp);

            LinearLayout row = null;
            int count = Math.min(marks.length, 8);
            for (int i = 0; i < count; i++) {
                if (i % 4 == 0) {
                    row = new LinearLayout(ctx);
                    row.setOrientation(LinearLayout.HORIZONTAL);
                    LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                    rlp.topMargin = i == 0 ? 0 : dp(14);
                    grid.addView(row, rlp);
                }
                String entry = marks[i];
                int tab = entry.indexOf('\t');
                String t = tab >= 0 ? entry.substring(0, tab) : entry;
                String u = tab >= 0 ? entry.substring(tab + 1) : entry;
                row.addView(bookmarkTile(t, u), new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            }
            // keep the last row's cells aligned with the ones above
            int fill = count % 4;
            if (fill != 0) {
                for (int k = fill; k < 4; k++) {
                    row.addView(new View(ctx), new LinearLayout.LayoutParams(0, 1, 1f));
                }
            }
        }
        return sv;
    }

    private View bookmarkTile(String title, final String url) {
        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER_HORIZONTAL);
        box.setPadding(dp(4), 0, dp(4), 0);
        box.setClickable(true);
        box.setContentDescription(title);
        box.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (session != null) {
                    session.loadUri(url);
                }
            }
        });

        TextView tile = new TextView(activity);
        String glyph = title == null || title.trim().isEmpty() ? "?" : title.trim().substring(0, 1);
        tile.setText(glyph.toUpperCase());
        tile.setTextSize(17f);
        tile.setGravity(Gravity.CENTER);
        tile.setTextColor(textMain);
        tile.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(UxTokens.SURFACE_2);
        bg.setCornerRadius(dp(14));
        tile.setBackground(bg);
        box.addView(tile, new LinearLayout.LayoutParams(dp(54), dp(54)));

        TextView name = new TextView(activity);
        name.setText(hostOf(url));
        name.setTextSize(10f);
        name.setTextColor(textDim);
        name.setGravity(Gravity.CENTER);
        name.setSingleLine(true);
        name.setEllipsize(android.text.TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams nlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        nlp.topMargin = dp(5);
        box.addView(name, nlp);
        return box;
    }

    private static String hostOf(String url) {
        try {
            String h = url;
            int i = h.indexOf("://");
            if (i >= 0) {
                h = h.substring(i + 3);
            }
            int slash = h.indexOf('/');
            if (slash >= 0) {
                h = h.substring(0, slash);
            }
            if (h.startsWith("www.")) {
                h = h.substring(4);
            }
            return h;
        } catch (Throwable t) {
            return url;
        }
    }

    /** Shows the wordmark page only while the session sits on about:blank (soft fade). */
    private void updateNewTabVisibility() {
        if (newTabView == null) {
            return;
        }
        final View v = newTabView;
        String url = rawUrl();
        final boolean blank = url == null || url.isEmpty() || "about:blank".equals(url);
        if (blank) {
            if (v.getVisibility() != View.VISIBLE) {
                v.animate().cancel();
                v.setAlpha(0f);
                v.setVisibility(View.VISIBLE);
                v.animate().alpha(1f).setDuration(220)
                        .setInterpolator(new android.view.animation.DecelerateInterpolator(1.6f))
                        .start();
            }
        } else if (v.getVisibility() == View.VISIBLE) {
            v.animate().cancel();
            v.animate().alpha(0f).setDuration(160)
                    .setInterpolator(new android.view.animation.AccelerateInterpolator(1.4f))
                    .withEndAction(new Runnable() {
                        public void run() {
                            String u = rawUrl();
                            boolean stillBlank = u == null || u.isEmpty() || "about:blank".equals(u);
                            if (!stillBlank) {
                                v.setVisibility(View.GONE);
                                v.setAlpha(1f);
                            }
                        }
                    }).start();
        }
    }

    /** Soft cross-fade when the visible Gecko tab changes (tab switch / new / close). */
    private void animateTabSwap() {
        try {
            if (geckoView == null) {
                return;
            }
            geckoView.animate().cancel();
            geckoView.setAlpha(0f);
            geckoView.animate()
                    .alpha(1f)
                    .setDuration(220)
                    .setInterpolator(new android.view.animation.DecelerateInterpolator(1.5f))
                    .start();
        } catch (Throwable ignored) {
        }
    }

    /**
     * Address field shows the page title while idle and the raw URL while focused, so the bar
     * reads like a title bar but still edits the URL.
     */
    private void refreshAddressDisplay() {
        if (address == null || address.hasFocus()) {
            return;
        }
        String url = rawUrl();
        if (url == null || url.isEmpty() || "about:blank".equals(url)) {
            address.setText("");
            return;
        }
        String label = currentTitle == null || currentTitle.trim().isEmpty() ? url : currentTitle.trim();
        address.setText(label);
    }

    private void initGecko(Context ctx) {
        try {
            if (sRuntime == null) {
                // Start the in-process hosts-aware proxy FIRST, then point Gecko at it. This is the
                // only way to redirect a hostname for the bundled engine: Gecko's native resolver
                // ignores Android's /etc/hosts and Termux's private hosts, and network.dns.*
                // prefs cannot express domain→IP mappings (verified on device). See UxLocalProxy.
                boolean proxyUp = UxLocalProxy.get().start(activity.getApplicationContext());

                // This device has no GMS / autofill framework, and GeckoView's form autofill path
                // dereferences a null service there: on any page with a <form> (github.com/login
                // reliably) the Gecko thread SIGSEGVs right after "Autocomplete:Fetch:Login".
                // Disable both login and credit-card autofill so that path is never entered.
                // Also keep the engine in the main process (MIUI reaps its helper processes).
                GeckoRuntimeSettings.Builder builder = new GeckoRuntimeSettings.Builder()
                        .javaScriptEnabled(true)
                        .remoteDebuggingEnabled(false)
                        .loginAutofillEnabled(false)
                        .creditCardSecurityCodeEnabled(false)
                        .isolatedProcessEnabled(false)
                        .appZygoteProcessEnabled(false)
                        .extensionsProcessEnabled(false);

                // -setPref startup args only reliably carry the autofill-kill prefs (crash
                // workaround). Proxy prefs MUST go through GeckoPreferenceController with explicit
                // types below — string "1" via -setPref was silently ignored by this engine.
                //
                // 2026-12-15 github.com/login SIGSEGV root cause: the login page probes Passkey
                // support via PublicKeyCredential.isUserVerifyingPlatformAuthenticatorAvailable().
                // Gecko answers that by JNI-calling
                // org.mozilla.geckoview.WebAuthnTokenManager.webAuthnIsUserVerifyingPlatformAuthenticatorAvailable(),
                // which calls com.google.android.gms.fido.Fido.getFido2PrivilegedApiClient(ctx).
                // On this GMS-less ROM that throws; Gecko's JNI wrapper sees the pending exception
                // and aborts with MOZ_CRASH("JNI exception") -> SIGSEGV addr 0x0 in Gecko thread.
                // security.webauth.webauthn gates the WebAuthn WebIDL (PublicKeyCredential), and
                // security.webauthn.webauthn_enable_android_fido2 gates the GMS-backed Android
                // authenticator. Both off => feature-detect resolves without touching GMS.
                // (The real hard stop is in smali_classes18 WebAuthnTokenManager: its <clinit>
                // and 3 @WrapForJNI entries no longer reference com.google.android.gms.fido.)
                GeckoRuntimeSettings settings = builder
                        .arguments(new String[] {
                            "-setPref", "dom.forms.autocomplete.formautofill=false",
                            "-setPref", "extensions.formautofill.available=false",
                            "-setPref", "security.webauth.webauthn=false",
                            "-setPref", "security.webauthn.webauthn_enable_android_fido2=false"
                        })
                        .build();
                sRuntime = GeckoRuntime.create(activity.getApplicationContext(), settings);
                UxWebDebug.install(sRuntime);

                // Point the engine at the loopback proxy. 1 = manual; both http and ssl (https) go
                // to 127.0.0.1:PORT. no_proxies_on="" so every hostname is decided by our table.
                if (proxyUp) {
                    applyProxyPrefs();
                }
            }
            session = new GeckoSession();
            session.open(sRuntime);
            session.setActive(true);
            tabSessions.clear();
            tabTitles.clear();
            tabUrls.clear();
            tabSessions.add(session);
            tabTitles.add("新标签");
            tabUrls.add("");
            activeTab = 0;
            lastUrl = "";
            currentTitle = "";

            // Apply persisted UA mode (desktop/mobile) before the first load.
            desktopUa = uaPrefs().getBoolean("desktop", false);
            applyUaMode();

            bindDelegates();

            geckoView.setSession(session);
            sessionReady = true;

            // Make sure the proxy's domain→IP table reflects the current hosts file on every fresh
            // session (covers app restarts / a hosts edit done outside the browser panel).
            UxLocalProxy.get().reload(ctx);

            if (!loadRequested) {
                loadRequested = true;
                if (!restoreLastTabs()) {
                    session.loadUri(HOME_URL);
                }
            }
        } catch (Throwable t) {
            try {
                Toast.makeText(activity, "内核初始化失败：" + t.getClass().getSimpleName(),
                        Toast.LENGTH_LONG).show();
                android.util.Log.e("UxBrowser", "GeckoView init failed", t);
            } catch (Throwable ignored) {
            }
        }
    }

    /**
     * Apply the loopback-proxy prefs to the running engine with explicit types. Startup
     * {@code -setPref} args could not set these (string "1" was ignored for the int pref), but the
     * GeckoPreferenceController API is confirmed working on this device. Also logs the effective
     * values back so we can prove from logcat that the engine really is proxied.


    /**
     * Wires every delegate onto the CURRENT {@link #session}. Called for the first session and
     * again on every tab switch, because GeckoSession holds a single delegate instance.
     */
    private void bindDelegates() {
        if (session == null) {
            return;
        }
            session.setProgressDelegate(new GeckoSession.ProgressDelegate() {

                @Override
                public void onPageStart(GeckoSession s, String url) {
                    if (s != session) {
                        return;
                    }
                    // Any real navigation hides the new-tab cover immediately — otherwise the
                    // "浏览 / 搜索或输入网址" surface stays on top of a loading page (e.g. GitHub).
                    if (newTabView != null && url != null && !"about:blank".equals(url)) {
                        newTabView.setVisibility(View.GONE);
                    }
                    currentTitle = "";
                    setLoading(true);
                }

                @Override
                public void onPageStop(GeckoSession s, boolean success) {
                    if (s == session) {
                        setLoading(false);
                    }
                }

                @Override
                public void onProgressChange(GeckoSession s, int p) {
                    if (s == session) {
                        updateProgress(p);
                    }
                }
            });

            session.setNavigationDelegate(new GeckoSession.NavigationDelegate() {
                @Override
                public void onLocationChange(GeckoSession s, String url,
                                             java.util.List<GeckoSession.PermissionDelegate.ContentPermission> perms,
                                             Boolean isSameDocument) {
                    int idx = tabSessions.indexOf(s);
                    boolean sameDoc = isSameDocument != null && isSameDocument;
                    if (url != null && !url.isEmpty()) {
                        if (idx >= 0 && idx < tabUrls.size()) {
                            tabUrls.set(idx, url);
                        }
                        if (!sameDoc && idx >= 0 && idx < tabTitles.size()) {
                            tabTitles.set(idx, "about:blank".equals(url) ? "新标签" : hostOf(url));
                        }
                        if (idx >= 0) {
                            saveTabState();
                        }
                    }
                    if (s != session) {
                        return;
                    }
                    if (url != null && !url.isEmpty()) {
                        lastUrl = url;
                    }
                    refreshAddressDisplay();
                    updateNewTabVisibility();
                    if (url != null && !url.isEmpty() && !"about:blank".equals(url)) {
                        addressHadFocusOnDown = false;
                        // 新文档此刻还没有标题，别把上一页的 currentTitle 记到新 URL 上；
                        // 标题稍后由 onTitleChange 回填同一条记录（recordHistory 按 URL 去重）。
                        recordHistory(url, sameDoc ? currentTitle : "");
                    }
                    if (tabSheetShown) {
                        refreshTabSheet();
                    }
                }

                @Override
                public void onCanGoBack(GeckoSession s, boolean value) {
                    if (s != session) {
                        return;
                    }
                    canGoBack = value;
                    refreshNavButtons();
                }

                @Override
                public void onCanGoForward(GeckoSession s, boolean value) {
                    if (s != session) {
                        return;
                    }
                    canGoForward = value;
                    refreshNavButtons();
                }


                @Override
                public org.mozilla.geckoview.GeckoResult<org.mozilla.geckoview.AllowOrDeny>
                        onLoadRequest(GeckoSession s,
                                      GeckoSession.NavigationDelegate.LoadRequest req) {
                    // Direct file links (.apk/.zip/.mp4/… ) are downloads, not pages. Hand them to
                    // our proxy-aware downloader instead of letting Gecko try to render them.
                    try {
                        if (req != null && req.uri != null && isDownloadUrl(req.uri)) {
                            final String dlUrl = req.uri;
                            final String name = UxDownloader.nameFromUrl(dlUrl);
                            // Ask first (file name + link, 复制链接 / 直接下载) instead of silently
                            // starting — and never trigger the download from the Gecko callback.
                            geckoView.post(new Runnable() {
                                public void run() {
                                    showDownloadConfirm(dlUrl, name);
                                }
                            });
                            return org.mozilla.geckoview.GeckoResult.fromValue(
                                    org.mozilla.geckoview.AllowOrDeny.DENY);
                        }
                    } catch (Throwable ignored) {
                    }
                    return org.mozilla.geckoview.GeckoResult.fromValue(
                            org.mozilla.geckoview.AllowOrDeny.ALLOW);
                }

                @Override
                public org.mozilla.geckoview.GeckoResult<GeckoSession> onNewSession(
                        final GeckoSession s, String uri) {
                    // target=_blank / window.open now spawns a real tab.
                    if (uri != null && geckoView != null) {
                        final String target = uri;
                        geckoView.post(new Runnable() {
                            public void run() {
                                newTab(target);
                            }
                        });
                    }
                    return null;
                }
            });

            session.setContentDelegate(new GeckoSession.ContentDelegate() {
                @Override
                public void onTitleChange(GeckoSession s, String title) {
                    if (title != null && !title.isEmpty()) {
                        int idx = tabSessions.indexOf(s);
                        if (idx >= 0 && idx < tabTitles.size()) {
                            tabTitles.set(idx, title);
                        }
                        if (s == session) {
                            currentTitle = title;
                            // 标题总是晚于 onLocationChange 到达：用 title 重写同 URL 的历史条目。
                            recordHistory(lastUrl, title);
                        }
                    }
                    if (s == session) {
                        refreshAddressDisplay();
                    }
                    if (tabSheetShown) {
                        refreshTabSheet();
                    }
                }

                @Override
                public void onContextMenu(GeckoSession s, int screenX, int screenY,
                                          GeckoSession.ContentDelegate.ContextElement el) {
                    if (s != session || el == null) {
                        return;
                    }
                    showContextMenu(el);
                }

                @Override
                public void onCrash(GeckoSession s) {
                    try {
                        Toast.makeText(activity, "浏览器内核崩溃，请重试", Toast.LENGTH_SHORT).show();
                    } catch (Throwable ignored) {
                    }
                }
            });

            // REQUIRED. Without an Autofill delegate, GeckoView dispatches
            // GeckoView:Autocomplete:Fetch:* events with no listener and then SIGSEGVs on any page
            // that contains a form (the GitHub login page did it reliably: "No listener for
            // GeckoView:Autocomplete:Fetch:Login" immediately before "Fatal signal 11 ... in tid
            // (Gecko)"). An empty delegate — every method is a default no-op — is enough to stop it.
            session.setAutofillDelegate(new org.mozilla.geckoview.Autofill.Delegate() {
            });

            // JS dialogs (alert / confirm / prompt / <select>), beforeunload, HTTP auth, popups
            // and <input type=file>. Without this GeckoView auto-answers every prompt with
            // "cancel", so e.g. a delete form's confirm() returns false and nothing happens.
            bindPromptDelegate();

            // Native message delegate for the webdebug WebExtension (F12 panel), bound per session
            // because content-script ports are looked up on the session, not the extension.
            UxWebDebug.bindSession(session);
    }

    private void applyProxyPrefs() {
        final int USER = org.mozilla.geckoview.GeckoPreferenceController.PREF_BRANCH_USER;
        try {
            java.util.List<org.mozilla.geckoview.GeckoPreferenceController.SetGeckoPreference<?>> prefs =
                    new java.util.ArrayList<org.mozilla.geckoview.GeckoPreferenceController.SetGeckoPreference<?>>();
            prefs.add(org.mozilla.geckoview.GeckoPreferenceController.SetGeckoPreference
                    .setIntPref("network.proxy.type", Integer.valueOf(1), USER));
            prefs.add(org.mozilla.geckoview.GeckoPreferenceController.SetGeckoPreference
                    .setStringPref("network.proxy.http", "127.0.0.1", USER));
            prefs.add(org.mozilla.geckoview.GeckoPreferenceController.SetGeckoPreference
                    .setIntPref("network.proxy.http_port", Integer.valueOf(UxLocalProxy.PORT), USER));
            prefs.add(org.mozilla.geckoview.GeckoPreferenceController.SetGeckoPreference
                    .setStringPref("network.proxy.ssl", "127.0.0.1", USER));
            prefs.add(org.mozilla.geckoview.GeckoPreferenceController.SetGeckoPreference
                    .setIntPref("network.proxy.ssl_port", Integer.valueOf(UxLocalProxy.PORT), USER));
            prefs.add(org.mozilla.geckoview.GeckoPreferenceController.SetGeckoPreference
                    .setBoolPref("network.proxy.share_proxy_settings", Boolean.TRUE, USER));
            prefs.add(org.mozilla.geckoview.GeckoPreferenceController.SetGeckoPreference
                    .setStringPref("network.proxy.no_proxies_on", "", USER));

            org.mozilla.geckoview.GeckoPreferenceController.setGeckoPrefs(prefs)
                    .accept(new org.mozilla.geckoview.GeckoResult.Consumer<java.util.Map<String, Boolean>>() {
                        @Override
                        public void accept(java.util.Map<String, Boolean> result) {
                            android.util.Log.i("UxProxyPrefs", "set result=" + result);
                            verifyProxyPrefs();
                        }
                    });
        } catch (Throwable t) {
            android.util.Log.e("UxProxyPrefs", "apply failed", t);
        }
    }

    /** Read back the two most important proxy prefs and log them for verification. */
    private void verifyProxyPrefs() {
        try {
            org.mozilla.geckoview.GeckoPreferenceController
                    .getGeckoPrefs(java.util.Arrays.asList("network.proxy.type", "network.proxy.http",
                            "network.proxy.http_port", "network.proxy.ssl_port"))
                    .accept(new org.mozilla.geckoview.GeckoResult.Consumer<
                            java.util.List<org.mozilla.geckoview.GeckoPreferenceController.GeckoPreference<?>>>() {
                        @Override
                        public void accept(
                                java.util.List<org.mozilla.geckoview.GeckoPreferenceController.GeckoPreference<?>> list) {
                            if (list != null) {
                                for (org.mozilla.geckoview.GeckoPreferenceController.GeckoPreference<?> p : list) {
                                    android.util.Log.i("UxProxyPrefs",
                                            p.pref + "=" + p.getValue() + " (user=" + p.getHasUserChangedValue() + ")");
                                }
                            }
                        }
                    });
        } catch (Throwable t) {
            android.util.Log.e("UxProxyPrefs", "verify failed", t);
        }
    }

    private void setLoading(boolean loading) {
        pageLoading = loading;
        try {
            if (progress != null) {
                progress.setVisibility(loading ? View.VISIBLE : View.GONE);
            }
        } catch (Throwable ignored) {
        }
        setReloadIcon();
    }

    private void updateProgress(int value) {
        try {
            if (progress == null) {
                return;
            }
            if (value >= 100) {
                progress.setVisibility(View.GONE);
            } else {
                progress.setVisibility(View.VISIBLE);
                progress.setProgress(value);
            }
        } catch (Throwable ignored) {
        }
    }

    @Override
    public void onShow() {
        resolveTheme();
        if (session == null) {
            // The browser was closed (closeBrowserNow): build a fresh session for this visit.
            loadRequested = false;
            initGecko(activity);
        }
        incognito = browserSettings().getBoolean("incognito", false);
        setReloadIcon();
        try {
            if (session != null) {
                session.setActive(true);
            }
        } catch (Throwable ignored) {
        }
        if (sPendingUaReload) {
            sPendingUaReload = false;
            desktopUa = uaPrefs().getBoolean("desktop", false);
            applyUaMode();
            if (session != null) {
                try {
                    session.reload();
                } catch (Throwable ignored) {
                }
            }
        }
        // Consume a URL handed over from another page (update card etc.).
        consumePendingUrl();
        setBottomBarVisible(false);
    }

    @Override
    public void onHide() {
        hideDevTools();
        dismissTabSheetNow();
        closeFind();
        setBottomBarVisible(true);
        hideKeyboard();
        try {
            if (session != null) {
                session.setActive(false);
            }
        } catch (Throwable ignored) {
        }
    }

    @Override
    public boolean onBackPressed() {
        // Tab sheet is open: back closes it first.
        if (tabSheetShown) {
            hideTabSheet();
            return true;
        }
        // Find bar is open: back closes it first.
        if (findBarShown) {
            closeFind();
            return true;
        }
        // Floating debug window is open: back closes it first.
        if (devPanel != null) {
            hideDevTools();
            return true;
        }
        // An in-browser page (bookmarks/downloads/settings) is open: back closes it first.
        if (overlayHost != null && overlayHost.getVisibility() == View.VISIBLE) {
            hideOverlay();
            return true;
        }
        if (session != null && canGoBack) {
            session.goBack();
            return true;
        }
        activity.switchTo(UxTabNav.MORE_PAGE);
        return true;
    }

    /**
     * The browser is a full-bleed surface: while it is on screen the app tab bar is hidden so the
     * page has the whole height. Also hides the hairline that sits above the bar.
     */
    private void setBottomBarVisible(boolean visible) {
        try {
            int id = activity.getResources().getIdentifier("ux_bottom_bar", "id",
                    activity.getPackageName());
            if (id == 0) {
                return;
            }
            View bar = activity.findViewById(id);
            if (bar == null) {
                return;
            }
            bar.setVisibility(visible ? View.VISIBLE : View.GONE);
            if (bar.getParent() instanceof ViewGroup) {
                ViewGroup parent = (ViewGroup) bar.getParent();
                int idx = parent.indexOfChild(bar);
                if (idx > 0) {
                    View divider = parent.getChildAt(idx - 1);
                    if (divider != null) {
                        divider.setVisibility(visible ? View.VISIBLE : View.GONE);
                    }
                }
            }
        } catch (Throwable ignored) {
        }
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent e) {
        return false;
    }

    private void refreshNavButtons() {
        try {
            if (back != null) {
                back.setAlpha(canGoBack ? 1f : 0.35f);
            }
            if (forward != null) {
                forward.setAlpha(canGoForward ? 1f : 0.35f);
            }
        } catch (Throwable ignored) {
        }
    }

    private void setReloadIcon() {
        if (reload == null) {
            return;
        }
        try {
            String name = pageLoading ? "ux_ic_close" : "ux_ic_refresh";
            int res = activity.getResources().getIdentifier(name, "drawable",
                    activity.getPackageName());
            if (res != 0) {
                reload.setImageResource(res);
                reload.setColorFilter(textMain);
            }
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------------ address & url

    private void submitAddress() {
        if (address == null) {
            return;
        }
        String raw = address.getText() == null ? "" : address.getText().toString().trim();
        if (raw.isEmpty()) {
            return;
        }
        String url = normalize(raw);
        hideKeyboard();
        // Drop focus so the NEXT tap on the bar is treated as a "fresh" tap that clears it —
        // otherwise the field keeps focus after submit and a later tap lands in "edit" mode,
        // concatenating the new input onto the old URL ("gbing.comithub.com/login").
        try {
            address.clearFocus();
        } catch (Throwable ignored) {
        }
        if (session != null) {
            session.loadUri(url);
        }
    }

    private String normalize(String raw) {
        if (raw.startsWith("http://") || raw.startsWith("https://")
                || raw.startsWith("file://") || raw.startsWith("about:")) {
            return raw;
        }
        boolean looksLikeUrl = raw.indexOf('.') > 0 && raw.indexOf(' ') < 0;
        if (looksLikeUrl) {
            return "https://" + raw;
        }
        try {
            return searchUrl(activity, raw);
        } catch (Throwable t) {
            return "https://" + raw;
        }
    }

    /** True when a URL points at a file we should download rather than render. */
    private static boolean isDownloadUrl(String url) {
        if (url == null) {
            return false;
        }
        String s = url.toLowerCase(Locale.US);
        int q = s.indexOf('?');
        if (q > 0) {
            s = s.substring(0, q);
        }
        String[] exts = {
                ".apk", ".zip", ".rar", ".7z", ".tar", ".gz", ".bz2", ".xz",
                ".exe", ".msi", ".dmg", ".iso", ".deb", ".rpm",
                ".mp3", ".mp4", ".mkv", ".avi", ".mov", ".flac", ".wav",
                ".pdf", ".doc", ".docx", ".xls", ".xlsx", ".ppt", ".pptx", ".txt", ".bin"
        };
        for (String e : exts) {
            if (s.endsWith(e)) {
                return true;
            }
        }
        return false;
    }

    /** Real URL of the active tab, including about:blank / empty when it is a blank tab. */
    private String rawUrl() {
        return lastUrl == null ? "" : lastUrl;
    }

    @Override
    public String currentUrl() {
        String raw = rawUrl();
        if (!raw.isEmpty() && !"about:blank".equals(raw)) {
            return raw;
        }
        try {
            if (address != null) {
                String t = address.getText() == null ? "" : address.getText().toString().trim();
                if (t.startsWith("http://") || t.startsWith("https://")) {
                    return t;
                }
            }
        } catch (Throwable ignored) {
        }
        return HOME_URL;
    }

    // ------------------------------------------------------------------ UxBrowserPages.Host

    @Override
    public void openUrl(String url) {
        if (url != null && !url.isEmpty()) {
            UxBrowserPage.requestOpenUrl(url);
        }
    }

    @Override
    public String currentTitle() {
        return currentTitle;
    }

    @Override
    public void showPage(View page) {
        showOverlay(page);
    }

    @Override
    public void closePage() {
        hideOverlay();
    }

    @Override
    public void download(String url) {
        if (url == null || url.isEmpty()) {
            return;
        }
        String name = UxDownloader.nameFromUrl(url);
        UxDownloader.enqueue(activity.getApplicationContext(), url, name, false);
    }

    private void openInSystemBrowser(String url) {
        try {
            Intent i = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            activity.startActivity(i);
        } catch (Throwable t) {
            Toast.makeText(activity, "没有可用的系统浏览器", Toast.LENGTH_SHORT).show();
        }
    }

    private void showNotice(String text) {
        try {
            if (noticeBar == null) {
                return;
            }
            if (noticeText != null && text != null) {
                noticeText.setText(text);
            }
            noticeBar.setVisibility(View.VISIBLE);
        } catch (Throwable ignored) {
        }
    }

    private void hideNotice() {
        try {
            if (noticeBar != null) {
                noticeBar.setVisibility(View.GONE);
            }
        } catch (Throwable ignored) {
        }
    }

    private void hideKeyboard() {
        try {
            InputMethodManager imm = (InputMethodManager)
                    activity.getSystemService(Context.INPUT_METHOD_SERVICE);
            if (imm != null && address != null) {
                imm.hideSoftInputFromWindow(address.getWindowToken(), 0);
            }
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------------ ui helpers

    private ImageView barIcon(Context ctx, String name) {
        ImageView iv = new ImageView(ctx);
        try {
            int res = activity.getResources().getIdentifier(name, "drawable",
                    activity.getPackageName());
            if (res != 0) {
                iv.setImageResource(res);
            }
        } catch (Throwable ignored) {
        }
        try {
            iv.setColorFilter(textMain);
        } catch (Throwable ignored) {
        }
        iv.setScaleType(ImageView.ScaleType.CENTER);
        iv.setBackground(rippleCircle());
        iv.setClickable(true);
        iv.setFocusable(true);
        return iv;
    }

    private int resDrawable(String name) {
        try {
            return activity.getResources().getIdentifier(name, "drawable",
                    activity.getPackageName());
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private LinearLayout.LayoutParams barIconLp() {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(40), dp(40));
        lp.leftMargin = dp(1);
        lp.rightMargin = dp(1);
        return lp;
    }

    private RippleDrawable rippleCircle() {
        int rippleColor = withAlpha(textMain, 0x1A);
        GradientDrawable mask = new GradientDrawable();
        mask.setShape(GradientDrawable.OVAL);
        mask.setColor(0xFFFFFFFF);
        return new RippleDrawable(ColorStateList.valueOf(rippleColor), null, mask);
    }

    private GradientDrawable pillBg() {
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(pageBg);
        bg.setCornerRadius(dp(20));
        bg.setStroke(dp(1), stroke);
        return bg;
    }

    /**
     * Overflow menu as a self-drawn card instead of the platform PopupMenu: the stock one ignores
     * our palette on MIUI and looks nothing like the rest of the app.
     */
    private void showMoreMenu(View anchor) {
        try {
            final PopupWindow pw = new PopupWindow(activity);
            LinearLayout box = new LinearLayout(activity);
            box.setOrientation(LinearLayout.VERTICAL);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(UxTokens.SURFACE);
            bg.setCornerRadius(dp(14));
            bg.setStroke(Math.max(1, dp(1)), UxTokens.BORDER);
            box.setBackground(bg);
            box.setPadding(0, dp(6), 0, dp(6));

            final String bmLabel = isBookmarked(currentUrl()) ? "移除书签" : "添加书签";

            menuRow(box, pw, "主页", new Runnable() {
                public void run() {
                    if (session != null) {
                        session.loadUri(HOME_URL);
                    }
                }
            });
            menuRow(box, pw, bmLabel, new Runnable() {
                public void run() {
                    toggleBookmark();
                }
            });
            menuDivider(box);
            menuRow(box, pw, "书签", new Runnable() {
                public void run() {
                    showBookmarks();
                }
            });
            menuRow(box, pw, "下载管理", new Runnable() {
                public void run() {
                    showDownloads();
                }
            });
            menuRow(box, pw, "下载当前链接", new Runnable() {
                public void run() {
                    downloadCurrentLink();
                }
            });
            menuDivider(box);
            menuRow(box, pw, desktopUa ? "切到手机版" : "切到电脑版", new Runnable() {
                public void run() {
                    toggleUa();
                }
            });
            menuRow(box, pw, "用系统浏览器打开", new Runnable() {
                public void run() {
                    openInSystemBrowser(currentUrl());
                }
            });
            menuRow(box, pw, "复制当前网址", new Runnable() {
                public void run() {
                    copyCurrentUrl();
                }
            });
            menuRow(box, pw, "网页调试 (F12)", new Runnable() {
                public void run() {
                    showDevTools();
                }
            });

            int width = dp(198);
            pw.setContentView(box);
            pw.setWidth(width);
            pw.setHeight(ViewGroup.LayoutParams.WRAP_CONTENT);
            pw.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(0x00000000));
            pw.setOutsideTouchable(true);
            pw.setFocusable(true);
            pw.setElevation(dp(10));
            pw.setAnimationStyle(0);

            // 菜单挂在底栏按钮上，向下展开会出屏；showAsDropDown 的负偏移会被系统钳制，
            // 所以自己算屏幕坐标：底边贴按钮顶部 8dp，右侧留 12dp。
            box.measure(View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
                    View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
            int h = box.getMeasuredHeight();
            int[] loc = new int[2];
            anchor.getLocationOnScreen(loc);
            int screenW = activity.getResources().getDisplayMetrics().widthPixels;
            int x = Math.max(dp(12), screenW - width - dp(12));
            int y = Math.max(dp(8), loc[1] - h - dp(8));
            pw.showAtLocation(anchor.getRootView(), Gravity.NO_GRAVITY, x, y);
        } catch (Throwable ignored) {
        }
    }

    private void menuRow(LinearLayout parent, final PopupWindow pw, String label,
                         final Runnable action) {
        TextView t = new TextView(activity);
        t.setText(label);
        t.setTextSize(14f);
        t.setTextColor(UxTokens.INK);
        t.setPadding(dp(18), dp(11), dp(18), dp(11));
        t.setClickable(true);
        t.setBackground(selectableBg());
        t.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                try {
                    pw.dismiss();
                } catch (Throwable ignored) {
                }
                if (action != null) {
                    try {
                        action.run();
                    } catch (Throwable ignored) {
                    }
                }
            }
        });
        parent.addView(t, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }

    private void menuDivider(LinearLayout parent) {
        View v = new View(activity);
        v.setBackgroundColor(UxTokens.BORDER);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(1)));
        lp.topMargin = dp(5);
        lp.bottomMargin = dp(5);
        lp.leftMargin = dp(14);
        lp.rightMargin = dp(14);
        parent.addView(v, lp);
    }

    // ------------------------------------------------------------------ tabs

    private int tabCount() {
        return tabSessions.isEmpty() ? 1 : tabSessions.size();
    }

    // ---- in-page find (Ctrl+F) --------------------------------------------

    private LinearLayout buildFindBar(Context ctx) {
        LinearLayout bar = new LinearLayout(ctx);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(barBg);
        bar.setPadding(dp(10), dp(6), dp(6), dp(6));
        bar.setElevation(dp(6));
        bar.setVisibility(View.GONE);

        findInput = new EditText(ctx);
        findInput.setSingleLine(true);
        findInput.setHint("在页面中查找");
        findInput.setHintTextColor(textDim);
        findInput.setTextColor(textMain);
        findInput.setTextSize(13.5f);
        findInput.setImeOptions(EditorInfo.IME_ACTION_SEARCH);
        findInput.setInputType(InputType.TYPE_CLASS_TEXT);
        findInput.setBackground(pillBg());
        findInput.setPadding(dp(12), dp(7), dp(12), dp(7));
        bar.addView(findInput, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        findCount = new TextView(ctx);
        findCount.setTextSize(11.5f);
        findCount.setTextColor(textDim);
        findCount.setGravity(Gravity.CENTER);
        findCount.setMinWidth(dp(42));
        findCount.setPadding(dp(4), 0, dp(4), 0);
        bar.addView(findCount, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView prev = new TextView(ctx);
        prev.setText("\u2039");
        prev.setTextSize(22f);
        prev.setTextColor(textMain);
        prev.setGravity(Gravity.CENTER);
        prev.setClickable(true);
        prev.setContentDescription("上一个");
        prev.setPadding(dp(8), 0, dp(8), 0);
        prev.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                runFind(GeckoSession.FINDER_FIND_BACKWARDS);
            }
        });
        bar.addView(prev, new LinearLayout.LayoutParams(dp(36), dp(36)));

        TextView next = new TextView(ctx);
        next.setText("\u203A");
        next.setTextSize(22f);
        next.setTextColor(textMain);
        next.setGravity(Gravity.CENTER);
        next.setClickable(true);
        next.setContentDescription("下一个");
        next.setPadding(dp(8), 0, dp(8), 0);
        next.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                runFind(GeckoSession.FINDER_FIND_FORWARD);
            }
        });
        bar.addView(next, new LinearLayout.LayoutParams(dp(36), dp(36)));

        TextView close = new TextView(ctx);
        close.setText("\u00D7");
        close.setTextSize(20f);
        close.setTextColor(textDim);
        close.setGravity(Gravity.CENTER);
        close.setClickable(true);
        close.setContentDescription("关闭查找");
        close.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                closeFind();
            }
        });
        bar.addView(close, new LinearLayout.LayoutParams(dp(34), dp(36)));

        findInput.addTextChangedListener(new android.text.TextWatcher() {
            public void beforeTextChanged(CharSequence s, int a, int b, int c) {
            }

            public void onTextChanged(CharSequence s, int a, int b, int c) {
                runFind(GeckoSession.FINDER_FIND_FORWARD);
            }

            public void afterTextChanged(android.text.Editable e) {
            }
        });
        findInput.setOnEditorActionListener(new TextView.OnEditorActionListener() {
            public boolean onEditorAction(TextView v, int actionId, KeyEvent event) {
                if (actionId == EditorInfo.IME_ACTION_SEARCH
                        || (event != null && event.getKeyCode() == KeyEvent.KEYCODE_ENTER)) {
                    runFind(GeckoSession.FINDER_FIND_FORWARD);
                    return true;
                }
                return false;
            }
        });
        return bar;
    }

    private void startFind() {
        if (findBar == null || session == null) {
            Toast.makeText(activity, "页面尚未就绪", Toast.LENGTH_SHORT).show();
            return;
        }
        hideKeyboard();
        findBarShown = true;
        findBar.setVisibility(View.VISIBLE);
        findBar.setAlpha(0f);
        findBar.animate().alpha(1f).setDuration(160).start();
        findInput.requestFocus();
        findInput.postDelayed(new Runnable() {
            public void run() {
                try {
                    InputMethodManager imm = (InputMethodManager)
                            activity.getSystemService(Context.INPUT_METHOD_SERVICE);
                    if (imm != null) {
                        imm.showSoftInput(findInput, InputMethodManager.SHOW_IMPLICIT);
                    }
                } catch (Throwable ignored) {
                }
            }
        }, 120);
        String q = findInput.getText() == null ? "" : findInput.getText().toString();
        if (!q.isEmpty()) {
            runFind(GeckoSession.FINDER_FIND_FORWARD);
        }
    }

    private void closeFind() {
        if (findBar == null) {
            return;
        }
        boolean was = findBarShown;
        findBarShown = false;
        findSeq++;
        findBar.setVisibility(View.GONE);
        try {
            findInput.setText("");
            findCount.setText("");
            if (was && session != null) {
                session.getFinder().clear();
            }
        } catch (Throwable ignored) {
        }
        hideKeyboard();
    }

    private void runFind(int direction) {
        if (!findBarShown || session == null || findInput == null) {
            return;
        }
        final String q = findInput.getText() == null ? "" : findInput.getText().toString();
        if (q.isEmpty()) {
            findSeq++;
            findCount.setText("");
            try {
                session.getFinder().clear();
            } catch (Throwable ignored) {
            }
            return;
        }
        final int seq = ++findSeq;
        try {
            int flags = direction | GeckoSession.FINDER_DISPLAY_HIGHLIGHT_ALL;
            session.getFinder().setDisplayFlags(GeckoSession.FINDER_DISPLAY_HIGHLIGHT_ALL);
            GeckoResult<GeckoSession.FinderResult> res =
                    session.getFinder().find(q, flags);
            res.accept(new GeckoResult.Consumer<GeckoSession.FinderResult>() {
                @Override
                public void accept(final GeckoSession.FinderResult r) {
                    if (geckoView == null) {
                        return;
                    }
                    geckoView.post(new Runnable() {
                        public void run() {
                            if (seq != findSeq || !findBarShown || findCount == null) {
                                return;
                            }
                            if (r != null && r.found && r.total > 0) {
                                int cur = Math.max(0, Math.min(r.current, r.total - 1)) + 1;
                                findCount.setText(cur + "/" + r.total);
                                findCount.setTextColor(textDim);
                            } else {
                                findCount.setText("0/0");
                                findCount.setTextColor(0xFFD9534F);
                            }
                        }
                    });
                }
            });
        } catch (Throwable ignored) {
        }
    }

    // ---- long-press context menu (links / images) --------------------------

    private void showContextMenu(final GeckoSession.ContentDelegate.ContextElement el) {
        final String link = el.linkUri != null && !el.linkUri.isEmpty() ? el.linkUri : null;
        final String img = el.srcUri != null && !el.srcUri.isEmpty() ? el.srcUri : null;
        final boolean image = el.type == GeckoSession.ContentDelegate.ContextElement.TYPE_IMAGE
                && img != null;
        if (link == null && !image) {
            return;
        }
        final java.util.List<String> labels = new java.util.ArrayList<String>();
        final java.util.List<Integer> kinds = new java.util.ArrayList<Integer>();
        if (link != null) {
            labels.add("在新标签页打开");
            kinds.add(0);
            labels.add("在后台标签页打开");
            kinds.add(1);
            labels.add("复制链接");
            kinds.add(2);
            labels.add("分享链接");
            kinds.add(3);
        }
        if (image) {
            labels.add("下载图片");
            kinds.add(4);
            labels.add("复制图片地址");
            kinds.add(5);
            labels.add("在新标签页打开图片");
            kinds.add(6);
        }
        String title = link != null && image ? "链接与图片" : (image ? "图片" : "链接");
        String[] subs = new String[labels.size()];
        if (link != null && link.length() < 120) {
            subs[0] = link;
        }
        UxDialog.list(activity, title, labels.toArray(new String[0]), subs,
                new UxDialog.RowClick() {
                    public void onClick(Dialog dlg, int index) {
                        int kind = kinds.get(index);
                        switch (kind) {
                            case 0:
                                newTab(link);
                                break;
                            case 1:
                                openBackgroundTab(link);
                                break;
                            case 2:
                                copyToClipboard("链接", link);
                                break;
                            case 3:
                                shareText(link, el.linkText != null ? el.linkText : link);
                                break;
                            case 4:
                                downloadImage(img);
                                break;
                            case 5:
                                copyToClipboard("图片地址", img);
                                break;
                            case 6:
                                if (img.toLowerCase(Locale.US).startsWith("data:")) {
                                    Toast.makeText(activity, "此图片不支持单独打开",
                                            Toast.LENGTH_SHORT).show();
                                } else {
                                    newTab(img);
                                }
                                break;
                            default:
                                break;
                        }
                    }
                }, null, null, null);
    }

    private void copyToClipboard(String label, String text) {
        try {
            ClipboardManager cm = (ClipboardManager)
                    activity.getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null && text != null) {
                cm.setPrimaryClip(ClipData.newPlainText(label, text));
                Toast.makeText(activity, "已复制" + label, Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable t) {
            Toast.makeText(activity, "复制失败", Toast.LENGTH_SHORT).show();
        }
    }

    private void shareText(String url, String title) {
        try {
            Intent send = new Intent(Intent.ACTION_SEND);
            send.setType("text/plain");
            send.putExtra(Intent.EXTRA_SUBJECT, title == null ? url : title);
            send.putExtra(Intent.EXTRA_TEXT, url);
            activity.startActivity(Intent.createChooser(send, "分享链接"));
        } catch (Throwable t) {
            Toast.makeText(activity, "没有可用的分享应用", Toast.LENGTH_SHORT).show();
        }
    }

    private void downloadImage(String img) {
        if (img == null || img.isEmpty()
                || img.toLowerCase(Locale.US).startsWith("data:")) {
            Toast.makeText(activity, "此图片不支持下载", Toast.LENGTH_SHORT).show();
            return;
        }
        try {
            UxDownloader.enqueue(activity.getApplicationContext(), img,
                    UxDownloader.nameFromUrl(img), false);
            Toast.makeText(activity, "开始下载图片", Toast.LENGTH_SHORT).show();
        } catch (Throwable t) {
            Toast.makeText(activity, "下载图片失败", Toast.LENGTH_SHORT).show();
        }
    }

    /** Open a URL in a new tab WITHOUT switching to it (used by the long-press menu). */
    private void openBackgroundTab(String url) {
        if (url == null || url.isEmpty() || sRuntime == null) {
            return;
        }
        try {
            hideDevTools();
            GeckoSession prev = session;
            GeckoSession ns = new GeckoSession();
            ns.open(sRuntime);
            ns.setActive(true);
            tabSessions.add(ns);
            tabTitles.add(hostOf(url));
            tabUrls.add(url);
            // Bind delegates on the new session by temporarily pointing the field at it;
            // all delegate callbacks compare against the field at callback time, so once
            // restored they correctly treat this tab as background.
            session = ns;
            bindDelegates();
            session = prev;
            ns.loadUri(url);
            refreshTabCounter();
            saveTabState();
            Toast.makeText(activity, "已在后台打开标签", Toast.LENGTH_SHORT).show();
        } catch (Throwable t) {
            Toast.makeText(activity, "后台打开失败", Toast.LENGTH_SHORT).show();
        }
    }

    /** Opens a new tab and makes it active. */
    private void newTab(String url) {
        try {
            hideDevTools();
            GeckoSession s = new GeckoSession();
            s.open(sRuntime);
            s.setActive(true);
            tabSessions.add(s);
            tabTitles.add("新标签");
            tabUrls.add(url != null ? url : "");
            activeTab = tabSessions.size() - 1;
            session = s;
            lastUrl = url != null ? url : "";
            currentTitle = "";
            bindDelegates();
            geckoView.setSession(s);
            animateTabSwap();
            refreshAddressDisplay();
            if (url != null && !url.isEmpty()) {
                s.loadUri(url);
            } else {
                showNewTabPage();
            }
            refreshTabCounter();
            refreshNavButtons();
            saveTabState();
        } catch (Throwable t) {
            Toast.makeText(activity, "新建标签失败", Toast.LENGTH_SHORT).show();
        }
    }

    private void activateTab(int index) {
        if (index < 0 || index >= tabSessions.size() || index == activeTab) {
            return;
        }
        activeTab = index;
        session = tabSessions.get(index);
        lastUrl = index < tabUrls.size() ? tabUrls.get(index) : "";
        currentTitle = index < tabTitles.size() ? tabTitles.get(index) : "";
        hideDevTools();
        try {
            session.setActive(true);
            geckoView.setSession(session);
        } catch (Throwable ignored) {
        }
        animateTabSwap();
        bindDelegates();
        refreshAddressDisplay();
        updateNewTabVisibility();
        refreshNavButtons();
        refreshTabCounter();
        saveTabState();
    }

    private void closeTab(int index) {
        if (tabSessions.size() <= 1) {
            Toast.makeText(activity, "至少保留一个标签", Toast.LENGTH_SHORT).show();
            return;
        }
        try {
            hideDevTools();
            boolean closingActive = index == activeTab;
            GeckoSession s = tabSessions.remove(index);
            if (index < tabTitles.size()) {
                tabTitles.remove(index);
            }
            if (index < tabUrls.size()) {
                tabUrls.remove(index);
            }
            try {
                s.close();
            } catch (Throwable ignored) {
            }
            if (index < activeTab) {
                activeTab = activeTab - 1;
            } else if (activeTab >= tabSessions.size()) {
                activeTab = tabSessions.size() - 1;
            }
            if (closingActive) {
                session = tabSessions.get(activeTab);
                lastUrl = activeTab < tabUrls.size() ? tabUrls.get(activeTab) : "";
                currentTitle = activeTab < tabTitles.size() ? tabTitles.get(activeTab) : "";
                geckoView.setSession(session);
                animateTabSwap();
                bindDelegates();
                refreshAddressDisplay();
                updateNewTabVisibility();
                refreshNavButtons();
            }
            refreshTabCounter();
            saveTabState();
        } catch (Throwable ignored) {
        }
    }

    // ---- Via-style bottom tab sheet ----------------------------------------

    private FrameLayout buildTabSheet(Context ctx) {
        FrameLayout host = new FrameLayout(ctx);
        host.setVisibility(View.GONE);

        tabScrim = new View(ctx);
        tabScrim.setBackgroundColor(0x73000000);
        tabScrim.setClickable(true);
        tabScrim.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                hideTabSheet();
            }
        });
        host.addView(tabScrim, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        tabSheet = new LinearLayout(ctx);
        tabSheet.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable sbg = new GradientDrawable();
        sbg.setColor(barBg);
        float r = dp(20);
        sbg.setCornerRadii(new float[]{r, r, r, r, 0, 0, 0, 0});
        tabSheet.setBackground(sbg);
        tabSheet.setElevation(dp(14));

        tabScroll = new ScrollView(ctx);
        tabScroll.setVerticalScrollBarEnabled(true);
        tabRows = new LinearLayout(ctx);
        tabRows.setOrientation(LinearLayout.VERTICAL);
        tabScroll.addView(tabRows, new ScrollView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        tabSheet.addView(tabScroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView add = new TextView(ctx);
        add.setText("+");
        add.setTextSize(26f);
        add.setGravity(Gravity.CENTER);
        add.setTextColor(textDim);
        add.setClickable(true);
        add.setContentDescription("新建标签");
        add.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                hideTabSheet();
                newTab(null);
            }
        });
        tabSheet.addView(add, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(54)));

        FrameLayout.LayoutParams slp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.gravity = Gravity.BOTTOM;
        host.addView(tabSheet, slp);
        UxPageAnim.installClickFeedback(tabSheet);
        return host;
    }

    private void showTabSheet() {
        if (tabSheetHost == null) {
            return;
        }
        hideDevTools();
        hideKeyboard();
        refreshTabSheet();
        tabSheetShown = true;
        tabSheetHost.setVisibility(View.VISIBLE);
        tabScrim.animate().cancel();
        tabSheet.animate().cancel();
        tabScrim.setAlpha(0f);
        tabSheet.setAlpha(0f);
        tabSheet.setTranslationY(dp(26));
        tabScrim.animate().alpha(1f).setDuration(180).start();
        tabSheet.animate()
                .alpha(1f)
                .translationY(0f)
                .setDuration(220)
                .setInterpolator(new android.view.animation.DecelerateInterpolator(1.6f))
                .start();
    }

    private void hideTabSheet() {
        if (tabSheetHost == null || !tabSheetShown) {
            return;
        }
        tabSheetShown = false;
        tabScrim.animate().cancel();
        tabSheet.animate().cancel();
        tabScrim.animate().alpha(0f).setDuration(140).start();
        tabSheet.animate()
                .alpha(0f)
                .translationY(dp(26))
                .setDuration(160)
                .setInterpolator(new android.view.animation.AccelerateInterpolator(1.4f))
                .withEndAction(new Runnable() {
                    public void run() {
                        if (!tabSheetShown && tabSheetHost != null) {
                            tabSheetHost.setVisibility(View.GONE);
                        }
                    }
                }).start();
    }

    /** Close the sheet immediately (used when leaving the browser tab). */
    private void dismissTabSheetNow() {
        tabSheetShown = false;
        if (tabSheetHost != null) {
            tabScrim.animate().cancel();
            tabSheet.animate().cancel();
            tabSheetHost.setVisibility(View.GONE);
        }
    }

    /** Rebuild the tab rows inside the sheet from the current tab list. */
    private void refreshTabSheet() {
        if (tabRows == null) {
            return;
        }
        tabRows.removeAllViews();
        final int n = tabSessions.size();
        for (int i = 0; i < n; i++) {
            final int idx = i;
            final String url = i < tabUrls.size() ? tabUrls.get(i) : "";
            String title = i < tabTitles.size() ? tabTitles.get(i) : "";
            if (title == null || title.trim().isEmpty()) {
                title = "新标签";
            }
            final boolean active = i == activeTab;

            LinearLayout row = new LinearLayout(activity);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(18), 0, dp(6), 0);
            row.setClickable(true);
            row.setBackground(selectableBg());
            if (active) {
                // Subtle tint behind the current tab (works in both light & dark mono themes).
                GradientDrawable abg = new GradientDrawable();
                abg.setColor((textMain & 0x00FFFFFF) | 0x14000000);
                abg.setCornerRadius(dp(12));
                row.setBackground(abg);
            }
            row.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    hideTabSheet();
                    activateTab(idx);
                }
            });

            FrameLayout tile = new FrameLayout(activity);
            GradientDrawable tbg = new GradientDrawable();
            tbg.setColor(stroke);
            tbg.setCornerRadius(dp(8));
            tile.setBackground(tbg);

            final TextView letter = new TextView(activity);
            boolean http = url != null && (url.startsWith("http://") || url.startsWith("https://"));
            String host = hostOf(url == null ? "" : url);
            letter.setText(http && !host.isEmpty()
                    ? host.substring(0, 1).toUpperCase(Locale.US) : "新");
            letter.setTextSize(12f);
            letter.setGravity(Gravity.CENTER);
            letter.setTextColor(textMain);
            letter.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            tile.addView(letter, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            final ImageView icon = new ImageView(activity);
            icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
            int ip = dp(5);
            icon.setPadding(ip, ip, ip, ip);
            icon.setVisibility(View.INVISIBLE);
            tile.addView(icon, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            if (http) {
                UxSiteIcon.load(activity, url, new UxSiteIcon.Callback() {
                    public void onIcon(android.graphics.Bitmap bmp) {
                        if (bmp != null) {
                            icon.setImageBitmap(bmp);
                            icon.setVisibility(View.VISIBLE);
                            letter.setVisibility(View.INVISIBLE);
                        }
                    }
                });
            }

            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(dp(28), dp(28));
            tlp.rightMargin = dp(14);
            row.addView(tile, tlp);

            TextView titleView = new TextView(activity);
            titleView.setText(title);
            titleView.setSingleLine(true);
            titleView.setEllipsize(android.text.TextUtils.TruncateAt.END);
            titleView.setTextSize(15f);
            titleView.setTextColor(active ? accent : textMain);
            titleView.setTypeface(active
                    ? Typeface.create("sans-serif-medium", Typeface.NORMAL) : Typeface.DEFAULT);
            row.addView(titleView, new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            TextView close = new TextView(activity);
            close.setText("\u00D7");
            close.setTextSize(22f);
            close.setGravity(Gravity.CENTER);
            close.setTextColor(textDim);
            close.setClickable(true);
            close.setContentDescription("关闭标签");
            close.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    closeTabFromSheet(idx);
                }
            });
            row.addView(close, new LinearLayout.LayoutParams(dp(44), dp(48)));

            tabRows.addView(row, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(56)));
        }

        if (tabScroll != null) {
            ViewGroup.LayoutParams lp = tabScroll.getLayoutParams();
            lp.height = Math.max(dp(56), Math.min(n * dp(56), dp(336)));
            tabScroll.setLayoutParams(lp);
        }
        UxPageAnim.installClickFeedback(tabRows);
    }

    /** Close one tab from the sheet; closing the last tab replaces it with a fresh blank tab. */
    private void closeTabFromSheet(int idx) {
        if (idx < 0 || idx >= tabSessions.size()) {
            return;
        }
        if (tabSessions.size() <= 1) {
            hideTabSheet();
            resetToFreshTab();
            return;
        }
        closeTab(idx);
        refreshTabSheet();
    }

    /** Closes every session and starts over with one blank new-tab session. */
    private void resetToFreshTab() {
        hideDevTools();
        try {
            for (int i = 0; i < tabSessions.size(); i++) {
                try {
                    tabSessions.get(i).close();
                } catch (Throwable ignored) {
                }
            }
        } catch (Throwable ignored) {
        }
        tabSessions.clear();
        tabTitles.clear();
        tabUrls.clear();
        try {
            GeckoSession s = new GeckoSession();
            s.open(sRuntime);
            s.setActive(true);
            tabSessions.add(s);
            tabTitles.add("新标签");
            tabUrls.add("");
            activeTab = 0;
            session = s;
            lastUrl = "";
            currentTitle = "";
            bindDelegates();
            geckoView.setSession(s);
            animateTabSwap();
            showNewTabPage();
            refreshAddressDisplay();
            updateNewTabVisibility();
            refreshNavButtons();
            refreshTabCounter();
            saveTabState();
        } catch (Throwable ignored) {
        }
    }

    /** Resets the visible session to the blank start page (used when a tab is created empty). */
    private void showNewTabPage() {
        lastUrl = "";
        currentTitle = "";
        try {
            if (session != null) {
                session.loadUri("about:blank");
            }
        } catch (Throwable ignored) {
        }
        if (newTabView != null) {
            newTabView.animate().cancel();
            newTabView.setVisibility(View.VISIBLE);
            newTabView.setAlpha(1f);
        }
        if (address != null && !address.hasFocus()) {
            address.setText("");
        }
    }

    // ------------------------------------------------------------------ overflow panel

    /** Bottom sheet with the eight actions, laid out 4 x 2 like Via's menu. */
    private void showMorePanel() {
        try {
            final Dialog dlg = new Dialog(activity);
            dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);

            LinearLayout sheet = new LinearLayout(activity);
            sheet.setOrientation(LinearLayout.VERTICAL);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(UxTokens.SURFACE);
            float r = dp(20);
            // All four corners rounded — the sheet sits above the bottom edge, so square
            // bottom corners read as a clipped/oversized card on MIUI.
            bg.setCornerRadii(new float[]{r, r, r, r, r, r, r, r});
            sheet.setBackground(bg);
            sheet.setPadding(dp(8), dp(10), dp(8), dp(26));

            View handle = new View(activity);
            GradientDrawable hb = new GradientDrawable();
            hb.setColor(UxTokens.BORDER);
            hb.setCornerRadius(dp(2));
            handle.setBackground(hb);
            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(dp(36), Math.max(1, dp(4)));
            hlp.gravity = Gravity.CENTER_HORIZONTAL;
            sheet.addView(handle, hlp);

            LinearLayout row1 = panelRow();
            row1.addView(panelItem(dlg, "ux_ic_bm_bookmark", "书签", new Runnable() {
                public void run() { showBookmarks(); }
            }));
            row1.addView(panelItem(dlg, "ux_ic_bm_history", "历史", new Runnable() {
                public void run() { showHistory(); }
            }));
            row1.addView(panelItem(dlg, "ux_ic_bm_download", "下载", new Runnable() {
                public void run() { showDownloads(); }
            }));
            final boolean incOn = incognito;
            row1.addView(panelItem(dlg,
                    incOn ? "ux_ic_bm_incognito" : "ux_ic_bm_incognito_off",
                    incOn ? "无痕·开" : "无痕·关",
                    incOn ? textMain : textDim,
                    new Runnable() {
                        public void run() { toggleIncognito(); }
                    }));
            sheet.addView(row1, rowLp(14));

            LinearLayout row2 = panelRow();
            row2.addView(panelItem(dlg, "ux_ic_bm_share", "分享", new Runnable() {
                public void run() { shareCurrentUrl(); }
            }));
            row2.addView(panelItem(dlg, "ux_ic_bm_bookmark_add", "添加书签", new Runnable() {
                public void run() { toggleBookmark(); }
            }));
            row2.addView(panelItem(dlg, "ux_ic_bm_desktop", "电脑模式", new Runnable() {
                public void run() { toggleUa(); }
            }));
            row2.addView(panelItem(dlg, "ux_ic_bm_settings", "设置", new Runnable() {
                public void run() { showBrowserSettings(); }
            }));
            sheet.addView(row2, rowLp(6));

            // Row 3: dev tools (F12). Same 4-column grid so it lines up under 书签.
            LinearLayout row3 = panelRow();
            row3.addView(panelItem(dlg, "ux_ic_bm_debug", "网页调试", new Runnable() {
                public void run() { showDevTools(); }
            }));
            row3.addView(panelItem(dlg, "ux_ic_bm_find", "页内查找", new Runnable() {
                public void run() { startFind(); }
            }));
            for (int i = 0; i < 2; i++) {
                row3.addView(new View(activity), new LinearLayout.LayoutParams(0, 1, 1f));
            }
            sheet.addView(row3, rowLp(6));

            // Page dots (Via 风格)：居中原点；下方右侧是 Via 同款「电源 = 关闭浏览器」+ 收起箭头。
            LinearLayout dots = new LinearLayout(activity);
            dots.setOrientation(LinearLayout.HORIZONTAL);
            dots.setGravity(Gravity.CENTER_VERTICAL);
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            dlp.topMargin = dp(14);
            sheet.addView(dots, dlp);

            View spacer = new View(activity);
            dots.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));

            TextView dot = new TextView(activity);
            dot.setText("\u2022");
            dot.setTextSize(18f);
            dot.setTextColor(textMain);
            dot.setGravity(Gravity.CENTER);
            dots.addView(dot, new LinearLayout.LayoutParams(dp(24), dp(24)));

            View spacer2 = new View(activity);
            dots.addView(spacer2, new LinearLayout.LayoutParams(0, 1, 1f));

            LinearLayout foot = new LinearLayout(activity);
            foot.setOrientation(LinearLayout.HORIZONTAL);
            foot.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
            LinearLayout.LayoutParams flp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            sheet.addView(foot, flp);

            View stretch = new View(activity);
            foot.addView(stretch, new LinearLayout.LayoutParams(0, 1, 1f));

            ImageView exit = barIcon(activity, "ux_ic_power");
            exit.setContentDescription("关闭浏览器");
            exit.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    try {
                        dlg.dismiss();
                    } catch (Throwable ignored) {
                    }
                    closeBrowser();
                }
            });
            LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(dp(40), dp(40));
            elp.rightMargin = dp(2);
            foot.addView(exit, elp);

            TextView close = new TextView(activity);
            close.setText("\u25BE");
            close.setTextSize(16f);
            close.setTextColor(textDim);
            close.setGravity(Gravity.CENTER);
            close.setPadding(dp(14), 0, dp(10), 0);
            close.setClickable(true);
            close.setContentDescription("收起");
            close.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    try {
                        dlg.dismiss();
                    } catch (Throwable ignored) {
                    }
                }
            });
            foot.addView(close, new LinearLayout.LayoutParams(-2, dp(40)));

            dlg.setContentView(sheet);
            Window w = dlg.getWindow();
            if (w != null) {
                w.setGravity(Gravity.BOTTOM);
                w.setLayout(WindowManager.LayoutParams.MATCH_PARENT,
                        WindowManager.LayoutParams.WRAP_CONTENT);
                w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(0x00000000));
            }
            dlg.show();
            // Gentle slide-up + fade so the sheet doesn't pop in abruptly.
            try {
                sheet.setAlpha(0f);
                sheet.setTranslationY(dp(72));
                sheet.animate()
                        .alpha(1f)
                        .translationY(0f)
                        .setDuration(220)
                        .setInterpolator(new android.view.animation.DecelerateInterpolator(1.6f))
                        .start();
            } catch (Throwable ignored) {
            }
        } catch (Throwable ignored) {
        }
    }

    private LinearLayout panelRow() {
        LinearLayout row = new LinearLayout(activity);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.TOP);
        return row;
    }

    private LinearLayout.LayoutParams rowLp(int topMargin) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(topMargin);
        return lp;
    }

    private View panelItem(final Dialog dlg, String iconName, String label,
                           final Runnable action) {
        return panelItem(dlg, iconName, label, textMain, action);
    }

    private View panelItem(final Dialog dlg, String iconName, String label, int tint,
                           final Runnable action) {
        LinearLayout item = new LinearLayout(activity);
        item.setOrientation(LinearLayout.VERTICAL);
        item.setGravity(Gravity.CENTER_HORIZONTAL);
        item.setPadding(dp(2), dp(8), dp(2), dp(8));
        item.setClickable(true);
        item.setContentDescription(label);
        item.setBackground(selectableBg());
        item.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                try {
                    dlg.dismiss();
                } catch (Throwable ignored) {
                }
                try {
                    action.run();
                } catch (Throwable ignored) {
                }
            }
        });

        ImageView iv = new ImageView(activity);
        int res = resDrawable(iconName);
        if (res != 0) {
            iv.setImageResource(res);
        }
        iv.setColorFilter(tint);
        item.addView(iv, new LinearLayout.LayoutParams(dp(23), dp(23)));

        TextView tv = new TextView(activity);
        tv.setText(label);
        tv.setTextSize(11f);
        tv.setTextColor(textDim);
        tv.setGravity(Gravity.CENTER);
        tv.setSingleLine(true);
        LinearLayout.LayoutParams tvlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tvlp.topMargin = dp(6);
        item.addView(tv, tvlp);

        item.setLayoutParams(new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        return item;
    }

    // ------------------------------------------------------------------ history / incognito / share

    private android.content.SharedPreferences historyPrefs() {
        return activity.getSharedPreferences("ux_browser_history", Context.MODE_PRIVATE);
    }

    private void recordHistory(String url, String title) {
        if (incognito || url == null || url.isEmpty() || "about:blank".equals(url)
                || !url.startsWith("http")) {
            return;
        }
        try {
            String t = title == null ? "" : title.trim();
            String[] old = loadHistory();
            // 空标题（onLocationChange 先到）→ 复用已有的同 URL 标题，避免先记成 URL。
            if (t.isEmpty()) {
                for (String line : old) {
                    if (line == null) {
                        continue;
                    }
                    int tab = line.indexOf('\t');
                    if (tab >= 0 && url.equals(line.substring(tab + 1))) {
                        t = line.substring(0, tab).trim();
                        break;
                    }
                }
            }
            String entry = (t.isEmpty() ? url : t) + "\t" + url;
            StringBuilder sb = new StringBuilder(entry).append('\n');
            int kept = 0;
            for (String line : old) {
                if (line == null || line.trim().isEmpty()) {
                    continue;
                }
                int tab = line.indexOf('\t');
                String lineUrl = tab >= 0 ? line.substring(tab + 1) : line;
                if (lineUrl.equals(url)) {
                    continue; // 同 URL 只保留最上面一条（标题回填/重复访问都收敛）
                }
                if (kept >= 199) {
                    break;
                }
                sb.append(line).append('\n');
                kept++;
            }
            historyPrefs().edit().putString("items", sb.toString()).apply();
        } catch (Throwable ignored) {
        }
    }

    private String[] loadHistory() {
        try {
            String raw = historyPrefs().getString("items", "");
            if (raw == null || raw.trim().isEmpty()) {
                return new String[0];
            }
            java.util.ArrayList<String> out = new java.util.ArrayList<>();
            for (String line : raw.split("\n")) {
                if (!line.trim().isEmpty()) {
                    out.add(line);
                }
            }
            return out.toArray(new String[0]);
        } catch (Throwable t) {
            return new String[0];
        }
    }

    private void showHistory() {
        UxBrowserPages.showBookmarks(activity, this, 1);
    }

    private void toggleIncognito() {
        incognito = !incognito;
        browserSettings().edit().putBoolean("incognito", incognito).apply();
        Toast.makeText(activity, incognito ? "已开启无痕：不记录浏览历史" : "已关闭无痕",
                Toast.LENGTH_SHORT).show();
    }

    /** Shared with the browser settings page (无痕模式 toggle writes the same pref). */
    private android.content.SharedPreferences browserSettings() {
        return activity.getSharedPreferences("ux_browser_settings", Context.MODE_PRIVATE);
    }

    private void shareCurrentUrl() {
        String url = currentUrl();
        if (url == null || url.isEmpty() || "about:blank".equals(url)) {
            Toast.makeText(activity, "当前没有可分享的网页", Toast.LENGTH_SHORT).show();
            return;
        }
        try {
            Intent send = new Intent(Intent.ACTION_SEND);
            send.setType("text/plain");
            String title = currentTitle == null || currentTitle.isEmpty() ? url : currentTitle;
            send.putExtra(Intent.EXTRA_SUBJECT, title);
            send.putExtra(Intent.EXTRA_TEXT, title + "\n" + url);
            activity.startActivity(Intent.createChooser(send, "分享网页"));
        } catch (Throwable t) {
            Toast.makeText(activity, "没有可用的分享应用", Toast.LENGTH_SHORT).show();
        }
    }

    private void showBrowserSettings() {
        UxBrowserPages.showSettings(activity, this);
    }

    /** System selectable-item ripple so menu rows feel native in both palettes. */
    private Drawable selectableBg() {
        try {
            TypedValue tv = new TypedValue();
            if (activity.getTheme().resolveAttribute(
                    android.R.attr.selectableItemBackground, tv, true) && tv.resourceId != 0) {
                return activity.getResources().getDrawable(tv.resourceId, activity.getTheme());
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    // ------------------------------------------------------------------ JS prompts / downloads / debug

    private static void completePrompt(GeckoResult<GeckoSession.PromptDelegate.PromptResponse> res,
                                       GeckoSession.PromptDelegate.PromptResponse resp) {
        if (res == null) {
            return;
        }
        try {
            res.complete(resp);
        } catch (Throwable ignored) {
        }
    }

    /** Dialog title for JS prompts: prompt.title → page title → host → fallback. */
    private String promptTitle(String title) {
        if (title != null && !title.trim().isEmpty()) {
            return title.trim();
        }
        if (currentTitle != null && !currentTitle.trim().isEmpty()) {
            return currentTitle.trim();
        }
        String h = hostOf(currentUrl());
        return h == null || h.isEmpty() ? "网页提示" : h;
    }

    /**
     * GeckoSession.PromptDelegate: real JS dialogs + navigation/auth/file prompts.
     * Without a delegate GeckoView answers every prompt with "cancel" (confirm() === false),
     * so destructive forms such as "delete" simply never proceed.
     */
    private void bindPromptDelegate() {
        if (session == null) {
            return;
        }
        session.setPromptDelegate(new GeckoSession.PromptDelegate() {

            @Override
            public GeckoResult<PromptResponse> onAlertPrompt(
                    final GeckoSession s, final AlertPrompt prompt) {
                final GeckoResult<PromptResponse> res = new GeckoResult<PromptResponse>();
                activity.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            UxDialog.Opts o = new UxDialog.Opts();
                            o.positive = "确定";
                            o.negative = null;
                            o.onPositive = new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface d, int which) {
                                    completePrompt(res, prompt.dismiss());
                                }
                            };
                            Dialog dlg = UxDialog.message(activity,
                                    promptTitle(prompt.title), prompt.message, o);
                            dlg.setOnCancelListener(new DialogInterface.OnCancelListener() {
                                public void onCancel(DialogInterface d) {
                                    completePrompt(res, prompt.dismiss());
                                }
                            });
                        } catch (Throwable t) {
                            completePrompt(res, prompt.dismiss());
                        }
                    }
                });
                return res;
            }

            @Override
            public GeckoResult<PromptResponse> onButtonPrompt(
                    final GeckoSession s, final ButtonPrompt prompt) {
                final GeckoResult<PromptResponse> res = new GeckoResult<PromptResponse>();
                activity.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            UxDialog.Opts o = new UxDialog.Opts();
                            o.positive = "确定";
                            o.negative = "取消";
                            o.onPositive = new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface d, int which) {
                                    completePrompt(res, prompt.confirm(ButtonPrompt.Type.POSITIVE));
                                }
                            };
                            o.onNegative = new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface d, int which) {
                                    completePrompt(res, prompt.confirm(ButtonPrompt.Type.NEGATIVE));
                                }
                            };
                            Dialog dlg = UxDialog.message(activity,
                                    promptTitle(prompt.title), prompt.message, o);
                            dlg.setOnCancelListener(new DialogInterface.OnCancelListener() {
                                public void onCancel(DialogInterface d) {
                                    completePrompt(res, prompt.dismiss());
                                }
                            });
                        } catch (Throwable t) {
                            completePrompt(res, prompt.dismiss());
                        }
                    }
                });
                return res;
            }

            @Override
            public GeckoResult<PromptResponse> onTextPrompt(
                    final GeckoSession s, final TextPrompt prompt) {
                final GeckoResult<PromptResponse> res = new GeckoResult<PromptResponse>();
                activity.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            String def = prompt.defaultValue == null ? "" : prompt.defaultValue;
                            UxDialog.inputs(activity, promptTitle(prompt.title), prompt.message,
                                    new String[]{""}, new String[]{def}, new boolean[]{false},
                                    "确定", "取消",
                                    new UxDialog.InputsClick() {
                                        public void onOk(String[] v) {
                                            completePrompt(res, prompt.confirm(
                                                    v != null && v.length > 0 && v[0] != null
                                                            ? v[0] : ""));
                                        }
                                    },
                                    new DialogInterface.OnClickListener() {
                                        public void onClick(DialogInterface d, int which) {
                                            completePrompt(res, prompt.dismiss());
                                        }
                                    });
                        } catch (Throwable t) {
                            completePrompt(res, prompt.dismiss());
                        }
                    }
                });
                return res;
            }

            @Override
            public GeckoResult<PromptResponse> onChoicePrompt(
                    final GeckoSession s, final ChoicePrompt prompt) {
                final GeckoResult<PromptResponse> res = new GeckoResult<PromptResponse>();
                activity.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            final java.util.List<ChoicePrompt.Choice> choices =
                                    new java.util.ArrayList<ChoicePrompt.Choice>();
                            if (prompt.choices != null) {
                                for (ChoicePrompt.Choice c : prompt.choices) {
                                    if (c != null && !c.separator && !c.disabled) {
                                        choices.add(c);
                                    }
                                }
                            }
                            if (choices.isEmpty()) {
                                completePrompt(res, prompt.dismiss());
                                return;
                            }
                            String title = promptTitle(prompt.title);
                            if (prompt.type == ChoicePrompt.Type.MULTIPLE) {
                                String[] labels = new String[choices.size()];
                                boolean[] sel = new boolean[choices.size()];
                                for (int i = 0; i < choices.size(); i++) {
                                    labels[i] = choices.get(i).label;
                                    sel[i] = choices.get(i).selected;
                                }
                                UxDialog.multiChoice(activity, title, labels, sel,
                                        "确定", "取消",
                                        new UxDialog.MultiClick() {
                                            public void onOk(int[] idx) {
                                                ChoicePrompt.Choice[] picked =
                                                        new ChoicePrompt.Choice[idx.length];
                                                for (int i = 0; i < idx.length; i++) {
                                                    picked[i] = choices.get(idx[i]);
                                                }
                                                completePrompt(res, prompt.confirm(picked));
                                            }
                                        },
                                        new DialogInterface.OnClickListener() {
                                            public void onClick(DialogInterface d, int which) {
                                                completePrompt(res, prompt.dismiss());
                                            }
                                        });
                            } else {
                                String[] labels = new String[choices.size()];
                                for (int i = 0; i < choices.size(); i++) {
                                    labels[i] = choices.get(i).label;
                                }
                                Dialog dlg = UxDialog.list(activity, title, labels, null,
                                        new UxDialog.RowClick() {
                                            public void onClick(Dialog d, int index) {
                                                completePrompt(res,
                                                        prompt.confirm(choices.get(index)));
                                            }
                                        }, null, null, null);
                                dlg.setOnCancelListener(new DialogInterface.OnCancelListener() {
                                    public void onCancel(DialogInterface d) {
                                        completePrompt(res, prompt.dismiss());
                                    }
                                });
                            }
                        } catch (Throwable t) {
                            completePrompt(res, prompt.dismiss());
                        }
                    }
                });
                return res;
            }

            @Override
            public GeckoResult<PromptResponse> onBeforeUnloadPrompt(
                    final GeckoSession s, final BeforeUnloadPrompt prompt) {
                final GeckoResult<PromptResponse> res = new GeckoResult<PromptResponse>();
                activity.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            UxDialog.Opts o = new UxDialog.Opts();
                            o.positive = "离开";
                            o.negative = "留在本页";
                            o.onPositive = new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface d, int which) {
                                    completePrompt(res, prompt.confirm(AllowOrDeny.ALLOW));
                                }
                            };
                            o.onNegative = new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface d, int which) {
                                    completePrompt(res, prompt.confirm(AllowOrDeny.DENY));
                                }
                            };
                            Dialog dlg = UxDialog.message(activity, "离开此网站？",
                                    "当前页面可能有未保存的内容，确定要离开吗？", o);
                            dlg.setOnCancelListener(new DialogInterface.OnCancelListener() {
                                public void onCancel(DialogInterface d) {
                                    completePrompt(res, prompt.confirm(AllowOrDeny.DENY));
                                }
                            });
                        } catch (Throwable t) {
                            completePrompt(res, prompt.confirm(AllowOrDeny.DENY));
                        }
                    }
                });
                return res;
            }

            @Override
            public GeckoResult<PromptResponse> onRepostConfirmPrompt(
                    final GeckoSession s, final RepostConfirmPrompt prompt) {
                final GeckoResult<PromptResponse> res = new GeckoResult<PromptResponse>();
                activity.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            UxDialog.Opts o = new UxDialog.Opts();
                            o.positive = "继续";
                            o.negative = "取消";
                            o.onPositive = new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface d, int which) {
                                    completePrompt(res, prompt.confirm(AllowOrDeny.ALLOW));
                                }
                            };
                            o.onNegative = new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface d, int which) {
                                    completePrompt(res, prompt.confirm(AllowOrDeny.DENY));
                                }
                            };
                            Dialog dlg = UxDialog.message(activity, "重新提交表单？",
                                    "刷新页面会再次提交之前填写的数据，是否继续？", o);
                            dlg.setOnCancelListener(new DialogInterface.OnCancelListener() {
                                public void onCancel(DialogInterface d) {
                                    completePrompt(res, prompt.confirm(AllowOrDeny.DENY));
                                }
                            });
                        } catch (Throwable t) {
                            completePrompt(res, prompt.confirm(AllowOrDeny.DENY));
                        }
                    }
                });
                return res;
            }

            @Override
            public GeckoResult<PromptResponse> onPopupPrompt(
                    final GeckoSession s, final PopupPrompt prompt) {
                final GeckoResult<PromptResponse> res = new GeckoResult<PromptResponse>();
                activity.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            UxDialog.Opts o = new UxDialog.Opts();
                            o.positive = "允许";
                            o.negative = "禁止";
                            o.onPositive = new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface d, int which) {
                                    completePrompt(res, prompt.confirm(AllowOrDeny.ALLOW));
                                }
                            };
                            o.onNegative = new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface d, int which) {
                                    completePrompt(res, prompt.confirm(AllowOrDeny.DENY));
                                }
                            };
                            Dialog dlg = UxDialog.message(activity, "允许打开弹窗？",
                                    prompt.targetUri == null ? "" : prompt.targetUri, o);
                            dlg.setOnCancelListener(new DialogInterface.OnCancelListener() {
                                public void onCancel(DialogInterface d) {
                                    completePrompt(res, prompt.confirm(AllowOrDeny.DENY));
                                }
                            });
                        } catch (Throwable t) {
                            completePrompt(res, prompt.confirm(AllowOrDeny.DENY));
                        }
                    }
                });
                return res;
            }

            @Override
            public GeckoResult<PromptResponse> onAuthPrompt(
                    final GeckoSession s, final AuthPrompt prompt) {
                final GeckoResult<PromptResponse> res = new GeckoResult<PromptResponse>();
                activity.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            String user = prompt.authOptions != null
                                    && prompt.authOptions.username != null
                                    ? prompt.authOptions.username : "";
                            UxDialog.inputs(activity, promptTitle(prompt.title), prompt.message,
                                    new String[]{"用户名", "密码"}, new String[]{user, ""},
                                    new boolean[]{false, true}, "登录", "取消",
                                    new UxDialog.InputsClick() {
                                        public void onOk(String[] v) {
                                            String u = v != null && v.length > 0 && v[0] != null ? v[0] : "";
                                            String pw = v != null && v.length > 1 && v[1] != null ? v[1] : "";
                                            completePrompt(res, prompt.confirm(u, pw));
                                        }
                                    },
                                    new DialogInterface.OnClickListener() {
                                        public void onClick(DialogInterface d, int which) {
                                            completePrompt(res, prompt.dismiss());
                                        }
                                    });
                        } catch (Throwable t) {
                            completePrompt(res, prompt.dismiss());
                        }
                    }
                });
                return res;
            }

            @Override
            public GeckoResult<PromptResponse> onFilePrompt(
                    final GeckoSession s, final FilePrompt prompt) {
                final GeckoResult<PromptResponse> res = new GeckoResult<PromptResponse>();
                if (prompt.type == FilePrompt.Type.FOLDER) {
                    completePrompt(res, prompt.dismiss());
                    return res;
                }
                final Intent pick = new Intent(Intent.ACTION_OPEN_DOCUMENT);
                pick.addCategory(Intent.CATEGORY_OPENABLE);
                pick.setType("*/*");
                if (prompt.type == FilePrompt.Type.MULTIPLE) {
                    pick.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true);
                }
                if (prompt.mimeTypes != null && prompt.mimeTypes.length > 0) {
                    if (prompt.mimeTypes.length == 1 && prompt.mimeTypes[0] != null
                            && !"*/*".equals(prompt.mimeTypes[0])) {
                        pick.setType(prompt.mimeTypes[0]);
                    }
                    pick.putExtra(Intent.EXTRA_MIME_TYPES, prompt.mimeTypes);
                }
                GeckoResult<PromptResponse> prevRes;
                FilePrompt prevPrompt;
                synchronized (UxBrowserPage.class) {
                    prevRes = sFilePromptResult;
                    prevPrompt = sFilePrompt;
                    sFilePromptResult = res;
                    sFilePrompt = prompt;
                }
                if (prevRes != null && prevPrompt != null) {
                    completePrompt(prevRes, prevPrompt.dismiss());
                }
                try {
                    activity.startActivityForResult(pick, UxVpnPage.REQ_FILE);
                } catch (Throwable t) {
                    synchronized (UxBrowserPage.class) {
                        if (sFilePromptResult == res) {
                            sFilePromptResult = null;
                            sFilePrompt = null;
                        }
                    }
                    Toast.makeText(activity, "无法打开文件选择器", Toast.LENGTH_SHORT).show();
                    completePrompt(res, prompt.dismiss());
                }
                return res;
            }
        });
    }

    /**
     * Static entry called by {@link UxVpnPage#handleFileResult} before its VPN-config handling.
     * Returns true when the activity result belonged to the browser's file picker prompt.
     */
    public static boolean handlePickerResult(Context ctx, Intent data) {
        GeckoResult<GeckoSession.PromptDelegate.PromptResponse> res;
        GeckoSession.PromptDelegate.FilePrompt prompt;
        synchronized (UxBrowserPage.class) {
            res = sFilePromptResult;
            prompt = sFilePrompt;
            sFilePromptResult = null;
            sFilePrompt = null;
        }
        if (res == null || prompt == null) {
            return false;
        }
        try {
            Context app = ctx == null ? null : ctx.getApplicationContext();
            if (data == null || app == null) {
                completePrompt(res, prompt.dismiss());
                return true;
            }
            android.content.ClipData clip = data.getClipData();
            Uri one = data.getData();
            if (clip != null && clip.getItemCount() > 1) {
                java.util.ArrayList<Uri> uris = new java.util.ArrayList<Uri>();
                for (int i = 0; i < clip.getItemCount(); i++) {
                    Uri u = clip.getItemAt(i).getUri();
                    if (u != null) {
                        uris.add(u);
                    }
                }
                if (uris.isEmpty()) {
                    completePrompt(res, prompt.dismiss());
                } else {
                    completePrompt(res, prompt.confirm(app, uris.toArray(new Uri[0])));
                }
            } else if (one != null) {
                completePrompt(res, prompt.confirm(app, one));
            } else if (clip != null && clip.getItemCount() == 1
                    && clip.getItemAt(0).getUri() != null) {
                completePrompt(res, prompt.confirm(app, clip.getItemAt(0).getUri()));
            } else {
                completePrompt(res, prompt.dismiss());
            }
        } catch (Throwable t) {
            completePrompt(res, prompt.dismiss());
        }
        return true;
    }

    /** Download confirmation: file name + link, 复制链接 / 直接下载 (tap outside cancels). */
    private void showDownloadConfirm(final String url, final String name) {
        try {
            UxDialog.Opts o = new UxDialog.Opts();
            o.positive = "直接下载";
            o.negative = "复制链接";
            o.onPositive = new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface d, int which) {
                    UxDownloader.enqueue(activity.getApplicationContext(), url, name, false);
                    showNotice("已开始下载：" + name);
                }
            };
            o.onNegative = new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface d, int which) {
                    try {
                        android.content.ClipboardManager cm = (android.content.ClipboardManager)
                                activity.getSystemService(Context.CLIPBOARD_SERVICE);
                        if (cm != null) {
                            cm.setPrimaryClip(android.content.ClipData.newPlainText("download", url));
                        }
                        Toast.makeText(activity, "已复制下载链接", Toast.LENGTH_SHORT).show();
                    } catch (Throwable ignored) {
                    }
                }
            };
            UxDialog.message(activity, "下载文件",
                    "文件名：" + name + "\n链接：" + url, o);
        } catch (Throwable ignored) {
        }
    }

    /** Web debugging (F12): floating on-device DevTools window (元素/控制台/源代码/网络/应用). */
    private void showDevTools() {
        if (floatHost == null || session == null) {
            return;
        }
        if (devPanel != null) {
            // already open — bring it to front by re-adding
            try {
                View existing = devPanel;
                floatHost.removeView(existing);
                floatHost.addView(existing);
                existing.setAlpha(1f);
                existing.setScaleX(1f);
                existing.setScaleY(1f);
            } catch (Throwable ignored) {
            }
            return;
        }
        try {
            final GeckoSession s = session;
            final View panel = UxWebDebug.buildPanel(activity, new UxWebDebug.Host() {
                public GeckoSession session() {
                    return s;
                }

                public void closePanel() {
                    hideDevTools();
                }
            }, pageBg, barBg, stroke, textMain, textDim, accent);
            devPanel = panel;
            floatHost.addView(panel, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            panel.setAlpha(0f);
            panel.setScaleX(0.96f);
            panel.setScaleY(0.96f);
            panel.animate()
                    .alpha(1f)
                    .scaleX(1f)
                    .scaleY(1f)
                    .setDuration(190)
                    .setInterpolator(new android.view.animation.DecelerateInterpolator(1.6f))
                    .start();
        } catch (Throwable t) {
            devPanel = null;
            Toast.makeText(activity, "调试窗口打开失败", Toast.LENGTH_SHORT).show();
        }
    }

    /** Close the floating debug window (if open). */
    private void hideDevTools() {
        if (devPanel == null) {
            return;
        }
        final View p = devPanel;
        devPanel = null;
        try {
            p.animate().cancel();
            p.animate()
                    .alpha(0f)
                    .scaleX(0.96f)
                    .scaleY(0.96f)
                    .setDuration(150)
                    .setInterpolator(new android.view.animation.AccelerateInterpolator(1.4f))
                    .withEndAction(new Runnable() {
                        public void run() {
                            try {
                                if (floatHost != null) {
                                    floatHost.removeView(p);
                                }
                            } catch (Throwable ignored) {
                            }
                        }
                    })
                    .start();
        } catch (Throwable ignored) {
            try {
                if (floatHost != null) {
                    floatHost.removeView(p);
                }
            } catch (Throwable ignored2) {
            }
        }
    }

    // ------------------------------------------------------------------ user agent

    private android.content.SharedPreferences uaPrefs() {
        return activity.getSharedPreferences("ux_browser_settings", Context.MODE_PRIVATE);
    }

    /** Apply desktop/mobile UA + viewport to the live session. */
    private void applyUaMode() {
        try {
            if (session == null) {
                return;
            }
            org.mozilla.geckoview.GeckoSessionSettings s = session.getSettings();
            if (desktopUa) {
                s.setUserAgentMode(org.mozilla.geckoview.GeckoSessionSettings.USER_AGENT_MODE_DESKTOP);
                s.setViewportMode(org.mozilla.geckoview.GeckoSessionSettings.VIEWPORT_MODE_DESKTOP);
            } else {
                s.setUserAgentMode(org.mozilla.geckoview.GeckoSessionSettings.USER_AGENT_MODE_MOBILE);
                s.setViewportMode(org.mozilla.geckoview.GeckoSessionSettings.VIEWPORT_MODE_MOBILE);
            }
        } catch (Throwable ignored) {
        }
    }

    /** Flip UA mode, persist it, and reload the current page so it takes effect. */
    private void toggleUa() {
        desktopUa = !desktopUa;
        try {
            uaPrefs().edit().putBoolean("desktop", desktopUa).apply();
        } catch (Throwable ignored) {
        }
        applyUaMode();
        try {
            if (session != null) {
                session.reload();
            }
        } catch (Throwable ignored) {
        }
        Toast.makeText(activity, desktopUa ? "已切换为电脑版" : "已切换为手机版", Toast.LENGTH_SHORT).show();
    }

    // ------------------------------------------------------------------ bookmarks

    private android.content.SharedPreferences bmPrefs() {
        return activity.getSharedPreferences("ux_browser_bookmarks", Context.MODE_PRIVATE);
    }

    /** Bookmarks are stored as a single newline-joined "title\thttps://..." list. */
    private String[] loadBookmarks() {
        try {
            String raw = bmPrefs().getString("items", "");
            if (raw == null || raw.isEmpty()) {
                return new String[0];
            }
            return raw.split("\n");
        } catch (Throwable ignored) {
            return new String[0];
        }
    }

    private void saveBookmarks(String[] items) {
        try {
            StringBuilder sb = new StringBuilder();
            for (String it : items) {
                if (it != null && !it.trim().isEmpty()) {
                    if (sb.length() > 0) {
                        sb.append('\n');
                    }
                    sb.append(it);
                }
            }
            bmPrefs().edit().putString("items", sb.toString()).apply();
        } catch (Throwable ignored) {
        }
    }

    private boolean isBookmarked(String url) {
        if (url == null) {
            return false;
        }
        for (String it : loadBookmarks()) {
            int tab = it.indexOf('\t');
            String u = tab >= 0 ? it.substring(tab + 1) : it;
            if (url.equals(u)) {
                return true;
            }
        }
        return false;
    }

    private void toggleBookmark() {
        String url = currentUrl();
        if (url == null || (!url.startsWith("http://") && !url.startsWith("https://"))) {
            Toast.makeText(activity, "当前页面无法收藏", Toast.LENGTH_SHORT).show();
            return;
        }
        String[] all = loadBookmarks();
        java.util.ArrayList<String> list = new java.util.ArrayList<>();
        for (String it : all) {
            int tab = it.indexOf('\t');
            String u = tab >= 0 ? it.substring(tab + 1) : it;
            if (!url.equals(u)) {
                list.add(it);
            }
        }
        if (list.size() == all.length) {
            // was not present → add
            String title = (currentTitle == null || currentTitle.isEmpty()) ? url : currentTitle;
            list.add(title + "\t" + url);
            saveBookmarks(list.toArray(new String[0]));
            Toast.makeText(activity, "已添加书签", Toast.LENGTH_SHORT).show();
        } else {
            saveBookmarks(list.toArray(new String[0]));
            Toast.makeText(activity, "已移除书签", Toast.LENGTH_SHORT).show();
        }
    }

    private void showBookmarks() {
        UxBrowserPages.showBookmarks(activity, this);
    }

    // ------------------------------------------------------------------ downloads

    private void downloadCurrentLink() {
        String url = currentUrl();
        if (url == null || (!url.startsWith("http://") && !url.startsWith("https://"))) {
            Toast.makeText(activity, "当前页面无法下载", Toast.LENGTH_SHORT).show();
            return;
        }
        String name = UxDownloader.nameFromUrl(url);
        UxDownloader.Task t = UxDownloader.enqueue(activity.getApplicationContext(), url, name, false);
        showNotice("已开始下载：" + t.name);
    }

    /** Download manager: live task list with progress; tap a finished item to install/open. */
    private void showDownloads() {
        UxBrowserPages.showDownloads(activity, this);
        return;
    }
    // kept for reference only; superseded by UxBrowserPages.showDownloads
    private static String describeTaskState(UxDownloader.Task t) {
        switch (t.state) {
            case UxDownloader.DONE:
                return "完成";
            case UxDownloader.FAILED:
                return "失败" + (t.error == null ? "" : "(" + t.error + ")");
            case UxDownloader.CANCELLED:
                return "已取消";
            case UxDownloader.RUNNING:
                return t.percent() >= 0 ? t.percent() + "%" : humanSize(t.received);
            default:
                return "排队中";
        }
    }

    private static String humanSize(long bytes) {
        if (bytes < 1024L) {
            return bytes + " B";
        }
        if (bytes < 1024L * 1024L) {
            return (bytes / 1024L) + " KB";
        }
        return String.format(Locale.US, "%.1f MB", bytes / (1024.0 * 1024.0));
    }

    private void copyCurrentUrl() {
        try {
            android.content.ClipboardManager cm = (android.content.ClipboardManager)
                    activity.getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) {
                cm.setPrimaryClip(android.content.ClipData.newPlainText("url", currentUrl()));
                Toast.makeText(activity, "已复制网址", Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable ignored) {
        }
    }

    private int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | ((alpha & 0xFF) << 24);
    }

    private void resolveTheme() {
        pageBg = themeColor("uxBg", UxTokens.BG);
        barBg = themeColor("uxSurface", UxTokens.SURFACE);
        stroke = themeColor("uxDivider", UxTokens.BORDER);
        textMain = themeColor("uxText", UxTokens.INK);
        textDim = themeColor("uxTextSecondary", UxTokens.MUTED);
        accent = themeColor("colorPrimary", UxTokens.INK);
    }

    private int themeColor(String attrName, int fallback) {
        try {
            int attrId = activity.getResources().getIdentifier(attrName, "attr",
                    activity.getPackageName());
            if (attrId == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (activity.getTheme().resolveAttribute(attrId, tv, true)) {
                if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
                if (tv.resourceId != 0) {
                    return activity.getResources().getColor(tv.resourceId);
                }
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private int dp(float v) {
        return (int) (v * activity.getResources().getDisplayMetrics().density + 0.5f);
    }
}
