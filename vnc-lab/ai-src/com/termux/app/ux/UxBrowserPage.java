package com.termux.app.ux;

import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Typeface;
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
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import java.util.Locale;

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
public class UxBrowserPage extends UxBasePage {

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
    /** Desktop (true) vs mobile (false) user-agent mode. */
    private boolean desktopUa;

    public UxBrowserPage(UxShellActivity a) {
        super(a);
    }

    /** Ask the browser tab to load a URL the next time it is shown. */
    public static void requestOpenUrl(String url) {
        sPendingUrl = url;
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
        forward = barIcon(ctx, "ux_ic_forward");
        reload = barIcon(ctx, "ux_ic_refresh");
        more = barIcon(ctx, "ux_ic_more");

        topBar.addView(back, barIconLp());
        topBar.addView(forward, barIconLp());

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
        topBar.addView(more, barIconLp());
        rootLayout.addView(topBar);

        // Address field: first tap selects all; later taps edit at the caret.
        address.setSelectAllOnFocus(true);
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
                    address.setText("");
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
        back.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (session != null && canGoBack) {
                    session.goBack();
                }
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

        geckoView = new GeckoView(ctx);
        geckoView.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        // Keep MIUI's autofill framework away from the engine. Its "miui.autofill" service returns
        // code -1 on this ROM and Gecko then dereferences the null session and SIGSEGVs on any
        // page with a form. Excluding the whole subtree from autofill stops the system from ever
        // being consulted for the web view.
        try {
            geckoView.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS);
        } catch (Throwable ignored) {
        }
        rootLayout.addView(geckoView);

        initGecko(ctx);

        root = rootLayout;
        if (container != null) {
            container.addView(rootLayout);
        }
    }

    // ------------------------------------------------------------------ gecko setup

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
                GeckoRuntimeSettings settings = builder
                        .arguments(new String[] {
                            "-setPref", "dom.forms.autocomplete.formautofill=false",
                            "-setPref", "extensions.formautofill.available=false"
                        })
                        .build();
                sRuntime = GeckoRuntime.create(activity.getApplicationContext(), settings);

                // Point the engine at the loopback proxy. 1 = manual; both http and ssl (https) go
                // to 127.0.0.1:PORT. no_proxies_on="" so every hostname is decided by our table.
                if (proxyUp) {
                    applyProxyPrefs();
                }
            }
            session = new GeckoSession();
            session.open(sRuntime);
            session.setActive(true);

            // Apply persisted UA mode (desktop/mobile) before the first load.
            desktopUa = uaPrefs().getBoolean("desktop", false);
            applyUaMode();

            session.setProgressDelegate(new GeckoSession.ProgressDelegate() {
                @Override
                public void onPageStart(GeckoSession s, String url) {
                    setLoading(true);
                }

                @Override
                public void onPageStop(GeckoSession s, boolean success) {
                    setLoading(false);
                }

                @Override
                public void onProgressChange(GeckoSession s, int p) {
                    updateProgress(p);
                }
            });

            session.setNavigationDelegate(new GeckoSession.NavigationDelegate() {
                @Override
                public void onLocationChange(GeckoSession s, String url,
                                             java.util.List<GeckoSession.PermissionDelegate.ContentPermission> perms,
                                             Boolean isSameDocument) {
                    if (address != null && !address.hasFocus() && url != null) {
                        address.setText(url);
                    }
                }

                @Override
                public void onCanGoBack(GeckoSession s, boolean value) {
                    canGoBack = value;
                    refreshNavButtons();
                }

                @Override
                public void onCanGoForward(GeckoSession s, boolean value) {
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
                            String name = UxDownloader.nameFromUrl(req.uri);
                            UxDownloader.enqueue(activity.getApplicationContext(), req.uri, name, false);
                            showNotice("已开始下载：" + name);
                            return org.mozilla.geckoview.GeckoResult.fromValue(
                                    org.mozilla.geckoview.AllowOrDeny.DENY);
                        }
                    } catch (Throwable ignored) {
                    }
                    return org.mozilla.geckoview.GeckoResult.fromValue(
                            org.mozilla.geckoview.AllowOrDeny.ALLOW);
                }
            });

            session.setContentDelegate(new GeckoSession.ContentDelegate() {
                @Override
                public void onTitleChange(GeckoSession s, String title) {
                    if (title != null && !title.isEmpty()) {
                        currentTitle = title;
                    }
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

            geckoView.setSession(session);
            sessionReady = true;

            // Make sure the proxy's domain→IP table reflects the current hosts file on every fresh
            // session (covers app restarts / a hosts edit done outside the browser panel).
            UxLocalProxy.get().reload(ctx);

            if (!loadRequested) {
                loadRequested = true;
                session.loadUri(HOME_URL);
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
     */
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
        setReloadIcon();
        try {
            if (session != null) {
                session.setActive(true);
            }
        } catch (Throwable ignored) {
        }
        // Consume a URL handed over from another page (update card etc.).
        String pending = sPendingUrl;
        sPendingUrl = null;
        if (pending != null && !pending.isEmpty() && session != null) {
            try {
                session.loadUri(pending);
            } catch (Throwable ignored) {
            }
        }
    }

    @Override
    public void onHide() {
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
        if (session != null && canGoBack) {
            session.goBack();
            return true;
        }
        return false;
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
            return "https://www.bing.com/search?q=" + Uri.encode(raw);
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

    private String currentUrl() {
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

    private void showMoreMenu(View anchor) {
        try {
            PopupMenu pm = new PopupMenu(activity, anchor);
            pm.getMenu().add(0, 1, 0, "主页");
            // 4 = toggle bookmark (label switches between 添加书签 / 移除书签)
            String bmLabel = isBookmarked(currentUrl()) ? "移除书签" : "添加书签";
            pm.getMenu().add(0, 4, 1, bmLabel);
            pm.getMenu().add(0, 5, 2, "书签");
            pm.getMenu().add(0, 6, 3, "下载管理");
            pm.getMenu().add(0, 7, 4, "下载当前链接");
            pm.getMenu().add(0, 8, 5, desktopUa ? "切到手机版 (UA)" : "切到电脑版 (UA)");
            pm.getMenu().add(0, 2, 6, "用系统浏览器打开");
            pm.getMenu().add(0, 3, 7, "复制当前网址");
            pm.setOnMenuItemClickListener(new PopupMenu.OnMenuItemClickListener() {
                public boolean onMenuItemClick(MenuItem item) {
                    switch (item.getItemId()) {
                        case 1:
                            if (session != null) {
                                session.loadUri(HOME_URL);
                            }
                            return true;
                        case 2:
                            openInSystemBrowser(currentUrl());
                            return true;
                        case 3:
                            copyCurrentUrl();
                            return true;
                        case 4:
                            toggleBookmark();
                            return true;
                        case 5:
                            showBookmarks();
                            return true;
                        case 6:
                            showDownloads();
                            return true;
                        case 7:
                            downloadCurrentLink();
                            return true;
                        case 8:
                            toggleUa();
                            return true;
                        default:
                            return false;
                    }
                }
            });
            pm.show();
        } catch (Throwable ignored) {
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
        final String[] items = loadBookmarks();
        if (items.length == 0) {
            UxDialog.message(activity, "书签", "还没有书签。打开一个网页后，在 ⋮ 菜单里点「添加书签」。", null);
            return;
        }
        String[] titles = new String[items.length];
        String[] urls = new String[items.length];
        for (int i = 0; i < items.length; i++) {
            String it = items[i];
            int tab = it.indexOf('\t');
            titles[i] = tab >= 0 ? it.substring(0, tab) : it;
            urls[i] = tab >= 0 ? it.substring(tab + 1) : it;
            if (titles[i].isEmpty()) {
                titles[i] = urls[i];
            }
        }
        UxDialog.list(activity, "书签", titles, urls,
                new UxDialog.RowClick() {
                    @Override
                    public void onClick(android.app.Dialog dlg, int index) {
                        try {
                            if (session != null) {
                                session.loadUri(urls[index]);
                            }
                        } catch (Throwable ignored) {
                        }
                    }
                },
                "关闭", "清空", new android.content.DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(android.content.DialogInterface d, int which) {
                        saveBookmarks(new String[0]);
                        Toast.makeText(activity, "已清空书签", Toast.LENGTH_SHORT).show();
                    }
                });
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
        final java.util.List<UxDownloader.Task> snapshot =
                new java.util.ArrayList<UxDownloader.Task>(UxDownloader.tasks());
        if (snapshot.isEmpty()) {
            UxDialog.message(activity, "下载管理",
                    "还没有下载任务。点网页里的文件链接，或用「下载当前链接」开始。", null);
            return;
        }
        String[] names = new String[snapshot.size()];
        String[] states = new String[snapshot.size()];
        for (int i = 0; i < snapshot.size(); i++) {
            names[i] = snapshot.get(i).name;
            states[i] = describeTaskState(snapshot.get(i));
        }
        UxDialog.list(activity, "下载管理", names, states,
                new UxDialog.RowClick() {
                    @Override
                    public void onClick(android.app.Dialog dlg, int index) {
                        UxDownloader.Task t = snapshot.get(index);
                        if (t.state == UxDownloader.DONE) {
                            if (t.name.toLowerCase(Locale.US).endsWith(".apk")) {
                                UxDownloader.installApk(activity, t.dest);
                            } else {
                                try {
                                    android.content.Intent i = new android.content.Intent(
                                            android.content.Intent.ACTION_VIEW);
                                    i.setDataAndType(UxFileProvider.uriFor(activity, t.dest), "*/*");
                                    i.addFlags(android.content.Intent.FLAG_GRANT_READ_URI_PERMISSION);
                                    i.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
                                    activity.startActivity(i);
                                } catch (Throwable ignored) {
                                }
                            }
                        } else if (t.state == UxDownloader.RUNNING || t.state == UxDownloader.QUEUED) {
                            UxDownloader.cancel(t);
                            Toast.makeText(activity, "已取消下载", Toast.LENGTH_SHORT).show();
                        } else {
                            showDownloads(); // 失败/已取消：重开面板
                        }
                    }
                },
                "关闭", "清空已完成", new android.content.DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(android.content.DialogInterface d, int which) {
                        UxDownloader.clearFinished();
                        Toast.makeText(activity, "已清空", Toast.LENGTH_SHORT).show();
                    }
                });
    }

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
