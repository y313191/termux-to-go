package com.termux.app.ux;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.StatFs;
import android.text.Editable;
import android.text.InputType;
import android.text.TextWatcher;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.Switch;
import android.widget.TextView;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.text.Collator;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/**
 * Files tab: modern local file browser on top of the Termux home directory and
 * the shared internal storage.
 *
 * <p>Differences to the previous implementation:
 * <ul>
 *   <li>directory scan + child counting run off the UI thread, stale results are
 *       discarded with a sequence guard;</li>
 *   <li>two roots (internal storage / Termux home) with a breadcrumb that can be
 *       tapped at any level, plus query filter, sorting and hidden-file toggle,
 *       all persisted across sessions;</li>
 *   <li>row / empty state / header built from theme attributes so light and dark
 *       palettes both look right.</li>
 * </ul>
 */
public class UxFilesView extends UxBasePage {

    // ---------------------------------------------------------------- palette
    private static final int F_PAGE_DARK = UxTokens.BG;
    private static final int F_PAGE_LIGHT = UxTokens.BG;
    private static final int F_CARD_DARK = UxTokens.SURFACE;
    private static final int F_CARD_LIGHT = UxTokens.SURFACE;
    private static final int F_STROKE_DARK = UxTokens.BORDER;
    private static final int F_STROKE_LIGHT = UxTokens.BORDER;
    private static final int F_TEXT_DARK = UxTokens.INK;
    private static final int F_TEXT_LIGHT = UxTokens.INK;
    private static final int F_DIM_DARK = UxTokens.MUTED;
    private static final int F_DIM_LIGHT = UxTokens.MUTED;
    private static final int F_INPUT_DARK = UxTokens.SURFACE_2;
    private static final int F_INPUT_LIGHT = UxTokens.SURFACE_2;
    private static final int F_ACCENT = UxTokens.INK;

    private static final String PREFS = "uxfiles";
    private static final String K_SORT = "sort_key";
    private static final String K_ASC = "sort_asc";
    private static final String K_HIDDEN = "show_hidden";
    private static final String K_PATH = "last_path";
    private static final String K_ROOT = "root_mode";

    private static final int SORT_NAME = 0;
    private static final int SORT_SIZE = 1;
    private static final int SORT_TIME = 2;

    private static final int ROOT_STORAGE = 0;
    private static final int ROOT_HOME = 1;

    private static final int ST_NO_PERM = 0;
    private static final int ST_EMPTY = 1;
    private static final int ST_NO_MATCH = 2;
    private static final int ST_ERROR = 3;

    // ------------------------------------------------------------------ state
    private final Activity act;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final List<Entry> all = new ArrayList<Entry>();
    private final List<Entry> shown = new ArrayList<Entry>();
    private final Adapter adapter = new Adapter();
    private final Collator collator = Collator.getInstance(Locale.CHINA);

    private SharedPreferences prefs;
    private File currentDir;
    private File rootDir;
    private int rootMode = ROOT_STORAGE;
    private int sortKey = SORT_NAME;
    private boolean sortAsc = true;
    private boolean showHidden = false;
    private String query = "";
    private int loadSeq = 0;
    private boolean loaded = true;
    private long freeBytes = -1;
    private int hiddenCount = 0;

    /** Copy/move clipboard. Kept in memory: a paste may cross the two roots. */
    private final List<File> clipSources = new ArrayList<File>();
    private boolean clipMove;

    /** Multi-select: paths (not Entry objects) survive filtering and reloads. */
    private boolean multiMode;
    private final Set<String> selectedPaths = new LinkedHashSet<String>();

    private boolean dark;
    private int pageBg;
    private int cardBg;
    private int stroke;
    private int textMain;
    private int textDim;
    private int inputBg;
    private int accent;

    // ------------------------------------------------------------------ views
    private LinearLayout shell;
    private TextView subtitle;
    private LinearLayout tabBar;
    private final TextView[] tabs = new TextView[3];
    private HorizontalScrollView crumbScroll;
    private LinearLayout crumbRow;
    private LinearLayout crumbBar;
    private Glyph upBtn;
    private TextView pasteBtn;
    private LinearLayout selBar;
    private TextView selCount;
    private EditText searchBox;
    private Glyph clearBtn;
    private TextView statLine;
    private ListView list;
    private FrameLayout listWrap;
    private ProgressBar thinBar;
    private LinearLayout stateBox;
    private Glyph stateIcon;
    private TextView stateTitle;
    private TextView stateHint;
    private TextView stateBtn;

    private UxTextEditor editor;
    private UxFtpBrowser ftp;

    public UxFilesView(UxShellActivity a) {
        super(a);
        act = a;
        try {
            prefs = a.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            sortKey = prefs.getInt(K_SORT, SORT_NAME);
            sortAsc = prefs.getBoolean(K_ASC, true);
            showHidden = prefs.getBoolean(K_HIDDEN, false);
            rootMode = prefs.getInt(K_ROOT, a.hasStorageAccess() ? ROOT_STORAGE : ROOT_HOME);
        } catch (Throwable ignored) {
        }
        if (rootMode != ROOT_HOME) {
            rootMode = ROOT_STORAGE;
        }
        rootDir = rootDirFor(rootMode);
        currentDir = rootDir;
        // restore the last visited directory when it still exists inside the root
        try {
            String last = prefs == null ? null : prefs.getString(K_PATH, null);
            if (last != null) {
                File f = new File(last);
                if (f.isDirectory() && underRoot(f)) {
                    currentDir = f;
                }
            }
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------- page hooks

    @Override
    public void onCreate(Context ctx, ViewGroup container) {
        buildUi();
        container.addView(shell, new ViewGroup.LayoutParams(-1, -1));
        root = shell;
        load();
    }

    @Override
    public void onShow() {
        boolean wasDark = dark;
        resolveTheme();
        if (wasDark != dark) {
            rebuild();
            return;
        }
        load();
    }

    @Override
    public void onHide() {
    }

    @Override
    public boolean onBackPressed() {
        if (ftp != null && ftp.isOpen()) {
            ftp.onBackPressed();
            return true;
        }
        if (editor != null && editor.isOpen()) {
            editor.attemptClose();
            return true;
        }
        if (query.length() > 0) {
            searchBox.setText("");
            return true;
        }
        if (canGoUp()) {
            navigateTo(currentDir.getParentFile());
            return true;
        }
        return false;
    }

    /** Called by the shell after the storage permission dialog flow. */
    public void openStorageNow() {
        rootMode = ROOT_STORAGE;
        rootDir = rootDirFor(ROOT_STORAGE);
        currentDir = rootDir;
        savePrefs();
        renderTabs();
        renderCrumbs();
        load();
    }

    /** Called by the shell when the tab is re-selected or a file changed. */
    public void refresh() {
        load();
    }

    // ---------------------------------------------------------------- palettes

    private boolean systemDark() {
        // Light-only palette: the monochrome system has no dark variant.
        return false;
    }

    private int themeColor(String attrName, int fallback) {
        try {
            int attrId = act.getResources().getIdentifier(attrName, "attr", act.getPackageName());
            if (attrId == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (act.getTheme().resolveAttribute(attrId, tv, true)) {
                if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
                if (tv.resourceId != 0) {
                    return act.getResources().getColor(tv.resourceId);
                }
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private void resolveTheme() {
        dark = systemDark();
        pageBg = themeColor("uxBg", dark ? F_PAGE_DARK : F_PAGE_LIGHT);
        cardBg = themeColor("uxSurface", dark ? F_CARD_DARK : F_CARD_LIGHT);
        stroke = themeColor("uxDivider", dark ? F_STROKE_DARK : F_STROKE_LIGHT);
        textMain = themeColor("uxText", dark ? F_TEXT_DARK : F_TEXT_LIGHT);
        textDim = themeColor("uxTextSecondary", dark ? F_DIM_DARK : F_DIM_LIGHT);
        inputBg = themeColor("uxInputBg", dark ? F_INPUT_DARK : F_INPUT_LIGHT);
        accent = themeColor("colorPrimary", F_ACCENT);
        if (accent == F_ACCENT) {
            try {
                int cid = act.getResources().getIdentifier("ux_accent", "color", act.getPackageName());
                if (cid != 0) {
                    accent = act.getResources().getColor(cid);
                }
            } catch (Throwable ignored) {
            }
        }
    }

    private int dp(float v) {
        return (int) (v * act.getResources().getDisplayMetrics().density + 0.5f);
    }

    private void rebuild() {
        buildUi();
        load();
    }

    // -------------------------------------------------------------- root files

    private File storageRoot() {
        try {
            File f = Environment.getExternalStorageDirectory();
            if (f != null) {
                return f.getAbsoluteFile();
            }
        } catch (Throwable ignored) {
        }
        return new File("/sdcard");
    }

    private File homeRoot() {
        try {
            String p = activity.getTermuxHomePath();
            if (p != null && p.length() > 0) {
                return new File(p).getAbsoluteFile();
            }
        } catch (Throwable ignored) {
        }
        return new File("/");
    }

    private File rootDirFor(int mode) {
        return mode == ROOT_HOME ? homeRoot() : storageRoot();
    }

    private boolean underRoot(File f) {
        try {
            String path = f.getCanonicalPath();
            String rootPath = rootDirFor(rootMode).getCanonicalPath();
            return path.equals(rootPath) || path.startsWith(rootPath + File.separator);
        } catch (Throwable t) {
            return false;
        }
    }

    private boolean canGoUp() {
        return currentDir != null && currentDir.getParentFile() != null
                && !currentDir.equals(rootDir) && underRoot(currentDir.getParentFile());
    }

    private boolean hasAccess() {
        try {
            return activity.hasStorageAccess() || rootMode == ROOT_HOME;
        } catch (Throwable t) {
            return rootMode == ROOT_HOME;
        }
    }

    private String rootLabel() {
        return rootMode == ROOT_HOME ? "Termux 主目录" : "内部存储";
    }

    // -------------------------------------------------------------------- build

    private void buildUi() {
        if (shell != null) {
            shell.removeAllViews();
            shell.setBackgroundColor(pageBg);
            addHeader();
            addTabs();
            addCrumbs();
            addSearch();
            addStat();
            addList();
            searchBox.setText(query);
            renderCrumbs();
            return;
        }
        resolveTheme();
        shell = new LinearLayout(act);
        shell.setOrientation(LinearLayout.VERTICAL);
        shell.setBackgroundColor(pageBg);
        shell.setTag("ux_files_view");
        addHeader();
        addTabs();
        addCrumbs();
        addSearch();
        addStat();
        addList();
        renderCrumbs();
    }

    private LinearLayout.LayoutParams lp(int w, int h, int l, int t, int r, int b) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(w, h);
        p.setMargins(dp(l), dp(t), dp(r), dp(b));
        return p;
    }

    private GradientDrawable round(int color, int radius, int strokeWidth, int strokeColor) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(dp(radius));
        if (strokeWidth > 0) {
            g.setStroke(dp(strokeWidth), strokeColor);
        }
        return g;
    }

    private void addHeader() {
        LinearLayout head = new LinearLayout(act);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        head.setPadding(dp(20), dp(20), dp(14), 0);

        LinearLayout col = new LinearLayout(act);
        col.setOrientation(LinearLayout.VERTICAL);
        TextView title = new TextView(act);
        title.setText("文件");
        title.setTextSize(UxTokens.FS_H1);
        title.setTypeface(UxTokens.titleFace());
        title.setLetterSpacing(-0.01f);
        title.setTextColor(UxTokens.INK);
        title.setIncludeFontPadding(false);
        col.addView(title);

        subtitle = new TextView(act);
        subtitle.setTextSize(12f);
        subtitle.setTextColor(textDim);
        subtitle.setSingleLine(true);
        subtitle.setEllipsize(android.text.TextUtils.TruncateAt.END);
        col.addView(subtitle, lp(-1, -2, 0, 3, 0, 0));
        head.addView(col, new LinearLayout.LayoutParams(0, -2, 1f));

        LinearLayout btns = new LinearLayout(act);
        btns.setOrientation(LinearLayout.HORIZONTAL);
        btns.setGravity(Gravity.CENTER_VERTICAL);
        btns.addView(roundIcon(glyphView(Glyph.SORT, textDim), new View.OnClickListener() {
            public void onClick(View v) {
                sortDialog();
            }
        }), lp(dp(40), dp(40), 0, 0, dp(6), 0));
        btns.addView(roundIcon(glyphView(Glyph.REFRESH, textDim), new View.OnClickListener() {
            public void onClick(View v) {
                load();
            }
        }), lp(dp(40), dp(40), 0, 0, dp(6), 0));
        btns.addView(roundIcon(glyphView(Glyph.MORE, textDim), new View.OnClickListener() {
            public void onClick(View v) {
                overflowMenu();
            }
        }), lp(dp(40), dp(40), 0, 0, 0, 0));
        head.addView(btns, new LinearLayout.LayoutParams(-2, -2));

        shell.addView(head, new LinearLayout.LayoutParams(-1, -2));
    }

    /** Glyph inset to look like the 44dp header buttons (icon body ~24dp). */
    private Glyph glyphView(int kind, int tint) {
        Glyph g = new Glyph(act, kind, tint);
        g.setInset(dp(8));
        return g;
    }

    private View roundIcon(View content, View.OnClickListener click) {
        FrameLayout box = new FrameLayout(act);
        GradientDrawable bg = round(UxTokens.SURFACE, UxTokens.RADIUS_CTL, 1, UxTokens.BORDER);
        int rippleColor = 0x14000000;
        box.setBackground(new RippleDrawable(ColorStateList.valueOf(rippleColor), bg, null));
        box.setElevation(dp(1));
        box.addView(content, new FrameLayout.LayoutParams(-1, -1));
        box.setOnClickListener(click);
        box.setClickable(true);
        return box;
    }

    // ------------------------------------------------------------------- tabs

    /**
     * Three-way root switch at the top of the page: Termux home, shared internal
     * storage, and the remote FTP browser. The two local roots swap the whole
     * browsing tree; the FTP entry opens the overlay browser instead of changing
     * rootMode, so backing out returns to the folder that was open before.
     */
    private void addTabs() {
        tabBar = new LinearLayout(act);
        tabBar.setOrientation(LinearLayout.HORIZONTAL);
        tabBar.setPadding(dp(4), dp(4), dp(4), dp(4));
        tabBar.setBackground(round(UxTokens.SURFACE_2, UxTokens.RADIUS_PILL, 0, 0));
        tabBar.setTag("ux_files_tabs");

        String[] names = {"主目录", "内部存储", "FTP 连接"};
        for (int i = 0; i < names.length; i++) {
            final int idx = i;
            TextView t = new TextView(act);
            t.setText(names[i]);
            t.setTextSize(13f);
            t.setGravity(Gravity.CENTER);
            t.setSingleLine(true);
            t.setIncludeFontPadding(false);
            t.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    onTab(idx);
                }
            });
            tabs[i] = t;
            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(0, dp(36), 1f);
            p.setMargins(dp(2), 0, dp(2), 0);
            tabBar.addView(t, p);
        }
        shell.addView(tabBar, lp(-1, -2, 16, 14, 16, 0));
        renderTabs();
    }

    private void renderTabs() {
        int selected = rootMode == ROOT_HOME ? 0 : 1;
        for (int i = 0; i < tabs.length; i++) {
            TextView t = tabs[i];
            if (t == null) {
                continue;
            }
            boolean on = i == selected;
            t.setTextColor(on ? UxTokens.ON_INK : UxTokens.MUTED);
            t.setTypeface(on ? UxTokens.titleFace() : UxTokens.bodyFace());
            GradientDrawable bg;
            if (on) {
                bg = UxTokens.solid(act, UxTokens.INK, UxTokens.RADIUS_PILL);
            } else {
                bg = new GradientDrawable();
                bg.setColor(Color.TRANSPARENT);
                bg.setCornerRadius(dp(999));
            }
            int ripple = on ? 0x22FFFFFF : 0x14000000;
            t.setBackground(new RippleDrawable(ColorStateList.valueOf(ripple), bg, null));
        }
    }

    private void onTab(int idx) {
        if (idx == 2) {
            openFtp();
            return;
        }
        switchRoot(idx == 0 ? ROOT_HOME : ROOT_STORAGE);
    }

    /** Jump to the top of another root, resetting the query but keeping prefs. */
    private void switchRoot(int mode) {
        if (mode == rootMode) {
            File top = rootDirFor(mode);
            if (currentDir == null || !currentDir.equals(top)) {
                navigateTo(top);
            } else {
                if (list != null) {
                    list.setSelection(0);
                }
                toast("已经在" + rootLabel() + "了");
            }
            renderTabs();
            return;
        }
        rootMode = mode;
        rootDir = rootDirFor(mode);
        currentDir = rootDir;
        query = "";
        if (searchBox != null) {
            searchBox.setText("");
        }
        savePrefs();
        renderTabs();
        renderCrumbs();
        load();
    }

    private void addCrumbs() {
        LinearLayout row = new LinearLayout(act);
        crumbBar = row;
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(16), dp(12), dp(16), 0);

        upBtn = new Glyph(act, Glyph.UP, accent);
        upBtn.setInset(dp(8));
        upBtn.setBackground(new RippleDrawable(ColorStateList.valueOf((accent & 0x00FFFFFF) | 0x33000000),
                round(cardBg, 10, 1, stroke), null));
        upBtn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (canGoUp()) {
                    navigateTo(currentDir.getParentFile());
                } else {
                    toast("已经在最上层了");
                }
            }
        });
        row.addView(upBtn, lp(dp(34), dp(34), 0, 0, dp(8), 0));

        crumbScroll = new HorizontalScrollView(act);
        crumbScroll.setHorizontalScrollBarEnabled(false);
        crumbScroll.setFillViewport(false);
        crumbRow = new LinearLayout(act);
        crumbRow.setOrientation(LinearLayout.HORIZONTAL);
        crumbRow.setGravity(Gravity.CENTER_VERTICAL);
        crumbScroll.addView(crumbRow, new FrameLayout.LayoutParams(-2, -2));
        row.addView(crumbScroll, new LinearLayout.LayoutParams(0, -2, 1f));

        // Paste target is always "the folder you are currently looking at", so copying
        // between 主目录 and 内部存储 is just: copy → switch tab → navigate → paste.
        pasteBtn = new TextView(act);
        pasteBtn.setText("粘贴");
        pasteBtn.setTextSize(12f);
        pasteBtn.setTypeface(UxTokens.titleFace());
        pasteBtn.setTextColor(UxTokens.ON_INK);
        pasteBtn.setGravity(Gravity.CENTER);
        pasteBtn.setSingleLine(true);
        pasteBtn.setIncludeFontPadding(false);
        pasteBtn.setPadding(dp(14), dp(9), dp(14), dp(9));
        pasteBtn.setBackground(new RippleDrawable(ColorStateList.valueOf(0x22FFFFFF),
                UxTokens.solid(act, UxTokens.INK, UxTokens.RADIUS_PILL), null));
        pasteBtn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                confirmPaste();
            }
        });
        row.addView(pasteBtn, lp(-2, dp(34), dp(8), 0, 0, 0));
        renderClipboard();

        shell.addView(row, new LinearLayout.LayoutParams(-1, -2));
        addSelectionBar();
    }

    /** The action bar that replaces the breadcrumb while multi-select is on. */
    private void addSelectionBar() {
        selBar = new LinearLayout(act);
        selBar.setOrientation(LinearLayout.HORIZONTAL);
        selBar.setGravity(Gravity.CENTER_VERTICAL);
        selBar.setPadding(dp(16), dp(10), dp(16), dp(2));
        selBar.setVisibility(View.GONE);

        selCount = new TextView(act);
        selCount.setTextSize(12f);
        selCount.setTextColor(UxTokens.INK);
        selCount.setTypeface(UxTokens.titleFace());
        selCount.setSingleLine(true);
        selBar.addView(selCount, new LinearLayout.LayoutParams(0, -2, 1f));

        selBar.addView(selAction("全选", new View.OnClickListener() {
            public void onClick(View v) {
                selectAll();
            }
        }));
        selBar.addView(selAction("复制", new View.OnClickListener() {
            public void onClick(View v) {
                copySelected(false);
            }
        }));
        selBar.addView(selAction("移动", new View.OnClickListener() {
            public void onClick(View v) {
                copySelected(true);
            }
        }));
        selBar.addView(selAction("删除", new View.OnClickListener() {
            public void onClick(View v) {
                confirmDeleteSelected();
            }
        }));
        selBar.addView(selAction("退出", new View.OnClickListener() {
            public void onClick(View v) {
                setMultiMode(false);
            }
        }));
        shell.addView(selBar, new LinearLayout.LayoutParams(-1, -2));
    }

    private TextView selAction(String label, View.OnClickListener click) {
        TextView t = new TextView(act);
        t.setText(label);
        t.setTextSize(11.5f);
        t.setTypeface(UxTokens.titleFace());
        t.setTextColor(UxTokens.INK);
        t.setGravity(Gravity.CENTER);
        t.setSingleLine(true);
        t.setIncludeFontPadding(false);
        t.setPadding(dp(11), dp(8), dp(11), dp(8));
        t.setBackground(new RippleDrawable(ColorStateList.valueOf(0x14000000),
                UxTokens.outline(act, UxTokens.RADIUS_PILL), null));
        t.setOnClickListener(click);
        return t;
    }

    private void addSearch() {
        LinearLayout pill = new LinearLayout(act);
        pill.setOrientation(LinearLayout.HORIZONTAL);
        pill.setGravity(Gravity.CENTER_VERTICAL);
        pill.setPadding(dp(12), 0, dp(6), 0);
        pill.setBackground(round(UxTokens.SURFACE, UxTokens.RADIUS_PILL, 1, UxTokens.BORDER));
        pill.setElevation(dp(1));

        View lens = new Glyph(act, Glyph.SEARCH, textDim);
        pill.addView(lens, lp(dp(16), dp(16), 0, 0, dp(8), 0));

        searchBox = new EditText(act);
        searchBox.setBackground(null);
        searchBox.setHint("搜索当前文件夹");
        searchBox.setHintTextColor(withAlpha(textDim, 0xCC));
        searchBox.setTextColor(textMain);
        searchBox.setTextSize(13.5f);
        searchBox.setSingleLine(true);
        searchBox.setInputType(InputType.TYPE_CLASS_TEXT);
        searchBox.setPadding(0, 0, 0, 0);
        searchBox.setMinHeight(0);
        searchBox.setMinimumHeight(0);
        searchBox.setIncludeFontPadding(false);
        searchBox.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence s, int a, int b, int c) {
            }

            public void onTextChanged(CharSequence s, int a, int b, int c) {
            }

            public void afterTextChanged(Editable s) {
                query = s.toString().trim();
                clearBtn.setVisibility(query.length() > 0 ? View.VISIBLE : View.GONE);
                applyFilter(true);
            }
        });
        pill.addView(searchBox, new LinearLayout.LayoutParams(0, dp(42), 1f));

        clearBtn = new Glyph(act, Glyph.CLOSE, textDim);
        clearBtn.setInset(dp(6));
        clearBtn.setVisibility(View.GONE);
        clearBtn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                searchBox.setText("");
            }
        });
        pill.addView(clearBtn, lp(dp(28), dp(28), dp(2), 0, 0, 0));

        shell.addView(pill, lp(-1, -2, 16, 12, 16, 0));
    }

    private void addStat() {
        statLine = new TextView(act);
        statLine.setTextSize(11.5f);
        statLine.setTextColor(withAlpha(textDim, 0xDD));
        statLine.setSingleLine(true);
        statLine.setPadding(dp(20), dp(10), dp(20), dp(6));
        shell.addView(statLine, new LinearLayout.LayoutParams(-1, -2));
    }

    private void addList() {
        listWrap = new FrameLayout(act);
        list = new ListView(act);
        list.setAdapter(adapter);
        list.setDivider(new ColorDrawable(Color.TRANSPARENT));
        list.setDividerHeight(dp(6));
        list.setVerticalScrollBarEnabled(false);
        list.setClipToPadding(false);
        list.setPadding(dp(10), dp(2), dp(10), dp(26));
        list.setOnItemClickListener(new android.widget.AdapterView.OnItemClickListener() {
            public void onItemClick(android.widget.AdapterView<?> parent, View view, int pos, long id) {
                Entry e = (Entry) shown.get(pos);
                if (multiMode) {
                    toggleSelected(e);
                } else {
                    openEntry(e);
                }
            }
        });
        list.setOnItemLongClickListener(new android.widget.AdapterView.OnItemLongClickListener() {
            public boolean onItemLongClick(android.widget.AdapterView<?> parent, View view, int pos, long id) {
                Entry e = (Entry) shown.get(pos);
                if (multiMode) {
                    toggleSelected(e);
                } else {
                    EntryMenu(e);
                }
                return true;
            }
        });
        listWrap.addView(list, new FrameLayout.LayoutParams(-1, -1));

        thinBar = new ProgressBar(act, null, android.R.attr.progressBarStyleHorizontal);
        thinBar.setIndeterminate(true);
        thinBar.setVisibility(View.GONE);
        listWrap.addView(thinBar, new FrameLayout.LayoutParams(-1, dp(2), Gravity.TOP));

        buildStateBox();
        listWrap.addView(stateBox, new FrameLayout.LayoutParams(-1, -1));

        shell.addView(listWrap, new LinearLayout.LayoutParams(-1, 0, 1f));
    }

    private void buildStateBox() {
        stateBox = new LinearLayout(act);
        stateBox.setOrientation(LinearLayout.VERTICAL);
        stateBox.setGravity(Gravity.CENTER);
        stateBox.setPadding(dp(32), dp(20), dp(32), dp(40));
        stateBox.setVisibility(View.GONE);

        stateIcon = new Glyph(act, Glyph.FOLDER, withAlpha(textDim, 0x66));
        stateBox.addView(stateIcon, new LinearLayout.LayoutParams(dp(52), dp(52)));

        stateTitle = new TextView(act);
        stateTitle.setTextSize(14.5f);
        stateTitle.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        stateTitle.setTextColor(textMain);
        stateTitle.setGravity(Gravity.CENTER);
        stateBox.addView(stateTitle, lp(-1, -2, 0, 14, 0, 0));

        stateHint = new TextView(act);
        stateHint.setTextSize(12.5f);
        stateHint.setTextColor(textDim);
        stateHint.setGravity(Gravity.CENTER);
        stateHint.setLineSpacing(dp(2), 1f);
        stateBox.addView(stateHint, lp(-1, -2, 0, 6, 0, 0));

        stateBtn = new TextView(act);
        stateBtn.setTextSize(13f);
        stateBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        stateBtn.setTextColor(Color.WHITE);
        stateBtn.setGravity(Gravity.CENTER);
        stateBtn.setPadding(dp(22), dp(11), dp(22), dp(11));
        GradientDrawable b = UxTokens.solid(act, UxTokens.INK, UxTokens.RADIUS_PILL);
        stateBtn.setBackground(new RippleDrawable(ColorStateList.valueOf(0x22FFFFFF), b, null));
        stateBtn.setElevation(dp(2));
        stateBtn.setVisibility(View.GONE);
        stateBox.addView(stateBtn, lp(-2, -2, 0, 16, 0, 0));
    }

    // ------------------------------------------------------------------- crumb

    private void renderCrumbs() {
        if (crumbRow == null || upBtn == null) {
            return;
        }
        crumbRow.removeAllViews();
        if (currentDir == null) {
            return;
        }
        List<File> chain = new ArrayList<File>();
        File f = currentDir;
        while (f != null) {
            chain.add(0, f);
            if (f.equals(rootDir)) {
                break;
            }
            File parent = f.getParentFile();
            if (parent == null || !underRoot(parent)) {
                break;
            }
            f = parent;
        }
        for (int i = 0; i < chain.size(); i++) {
            final File target = chain.get(i);
            boolean last = i == chain.size() - 1;
            if (i > 0) {
                TextView sep = new TextView(act);
                sep.setText("›");
                sep.setTextSize(13f);
                sep.setTextColor(withAlpha(textDim, 0x99));
                sep.setPadding(dp(2), 0, dp(2), 0);
                crumbRow.addView(sep);
            }
            TextView seg = new TextView(act);
            String label = i == 0 ? rootLabel() : target.getName();
            if (label.length() == 0) {
                label = target.getAbsolutePath();
            }
            seg.setText(label);
            seg.setTextSize(12.5f);
            seg.setSingleLine(true);
            seg.setEllipsize(android.text.TextUtils.TruncateAt.END);
            seg.setMaxWidth(dp(150));
            seg.setPadding(dp(8), dp(6), dp(8), dp(6));
            seg.setTextColor(last ? UxTokens.INK : UxTokens.MUTED);
            seg.setTypeface(last ? UxTokens.titleFace() : UxTokens.bodyFace());
            if (!last) {
                seg.setBackground(new RippleDrawable(ColorStateList.valueOf((accent & 0x00FFFFFF) | 0x22000000),
                        round(cardBg, 8, 0, 0), null));
                seg.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        navigateTo(target);
                    }
                });
            }
            crumbRow.addView(seg);
        }
        upBtn.setAlpha(canGoUp() ? 1f : 0.4f);
        main.post(new Runnable() {
            public void run() {
                crumbScroll.fullScroll(View.FOCUS_RIGHT);
            }
        });
    }

    // -------------------------------------------------------------------- data

    private void navigateTo(File dir) {
        if (dir == null || !dir.isDirectory()) {
            toast("无法进入该目录");
            return;
        }
        currentDir = dir;
        query = "";
        if (searchBox != null) {
            searchBox.setText("");
        }
        savePrefs();
        renderCrumbs();
        load();
    }

    private void load() {
        if (currentDir == null) {
            currentDir = rootDir;
        }
        final File dir = currentDir;
        final int seq = ++loadSeq;
        loaded = false;
        if (thinBar != null) {
            thinBar.setVisibility(View.VISIBLE);
        }
        new Thread(new Runnable() {
            public void run() {
                final List<Entry> scanned = new ArrayList<Entry>();
                boolean ok = true;
                try {
                    if (!dir.isDirectory() || !dir.canRead()) {
                        ok = false;
                    } else {
                        File[] files = dir.listFiles();
                        if (files == null) {
                            ok = false;
                        } else {
                            for (File f : files) {
                                scanned.add(Entry.of(f));
                            }
                            for (Entry e : scanned) {
                                if (e.dir) {
                                    e.childCount = countChildren(e.file);
                                }
                            }
                        }
                    }
                } catch (Throwable t) {
                    ok = false;
                }
                final boolean success = ok;
                main.post(new Runnable() {
                    public void run() {
                        if (seq != loadSeq) {
                            return;
                        }
                        loaded = success;
                        all.clear();
                        all.addAll(scanned);
                        if (thinBar != null) {
                            thinBar.setVisibility(View.GONE);
                        }
                        freeBytes = dirFreeSpace(dir);
                        applyFilter(true);
                    }
                });
            }
        }).start();
    }

    private static int countChildren(File dir) {
        try {
            String[] names = dir.list();
            return names == null ? -1 : names.length;
        } catch (Throwable t) {
            return -1;
        }
    }

    private long dirFreeSpace(File dir) {
        try {
            StatFs sf = new StatFs(dir.getAbsolutePath());
            return sf.getAvailableBytes();
        } catch (Throwable t) {
            return -1;
        }
    }

    private void applyFilter(boolean resetScroll) {
        List<Entry> out = new ArrayList<Entry>();
        String q = query.toLowerCase(Locale.US);
        int hidden = 0;
        for (Entry e : all) {
            if (e.name.startsWith(".")) {
                hidden++;
                if (!showHidden) {
                    continue;
                }
            }
            if (q.length() > 0 && e.name.toLowerCase(Locale.US).indexOf(q) < 0) {
                continue;
            }
            out.add(e);
        }
        final int key = sortKey;
        final boolean asc = sortAsc;
        Collections.sort(out, new Comparator<Entry>() {
            public int compare(Entry a, Entry b) {
                if (a.dir != b.dir) {
                    return a.dir ? -1 : 1;
                }
                int r;
                if (key == SORT_SIZE) {
                    r = Long.compare(a.size, b.size);
                } else if (key == SORT_TIME) {
                    r = Long.compare(a.mtime, b.mtime);
                } else {
                    r = collator.compare(a.name, b.name);
                    if (r == 0) {
                        r = a.name.compareToIgnoreCase(b.name);
                    }
                }
                return asc ? r : -r;
            }
        });
        hiddenCount = hidden;
        shown.clear();
        shown.addAll(out);
        adapter.notifyDataSetChanged();
        if (resetScroll && list != null) {
            list.setSelection(0);
        }
        updateHeaderStats();
        updateState();
    }

    private void updateHeaderStats() {
        int dirs = 0;
        int files = 0;
        long bytes = 0;
        for (Entry e : shown) {
            if (e.dir) {
                dirs++;
            } else {
                files++;
                bytes += e.size;
            }
        }
        if (subtitle != null) {
            subtitle.setText(dirs + " 个文件夹 · " + files + " 个文件");
        }
        if (statLine != null) {
            StringBuilder b = new StringBuilder();
            if (query.length() > 0) {
                b.append("匹配 ").append(shown.size()).append(" 项");
            } else {
                b.append("共 ").append(shown.size()).append(" 项");
            }
            if (files > 0) {
                b.append(" · ").append(readableSize(bytes));
            }
            if (rootMode == ROOT_STORAGE && freeBytes > 0) {
                b.append(" · 可用 ").append(readableSize(freeBytes));
            }
            statLine.setText(b.toString());
        }
    }

    private void updateState() {
        boolean needPerm = rootMode == ROOT_STORAGE && !hasAccess();
        if (needPerm) {
            showState(ST_NO_PERM, "需要文件访问权限",
                    "授权「所有文件访问权限」后才能浏览内部存储。", "去授权", null);
            return;
        }
        if (!loaded) {
            showState(ST_ERROR, "无法读取这个文件夹", "可能已被删除或没有读取权限。", "重试", null);
            return;
        }
        if (shown.isEmpty()) {
            if (query.length() > 0) {
                showState(ST_NO_MATCH, "没有匹配的文件",
                        "换个关键词试试，只在当前文件夹内搜索。", null, null);
            } else if (!showHidden && hiddenCount > 0) {
                showState(ST_EMPTY, "只有隐藏文件",
                        "这里有 " + hiddenCount + " 个点号开头的隐藏项，显示后可见。",
                        "显示隐藏文件", new Runnable() {
                            public void run() {
                                showHidden = true;
                                savePrefs();
                                applyFilter(true);
                            }
                        });
            } else {
                showState(ST_EMPTY, "这个文件夹是空的",
                        "通过 Web 文件服务器或 FTP 传点东西进来。", null, null);
            }
            return;
        }
        stateBox.setVisibility(View.GONE);
        list.setVisibility(View.VISIBLE);
    }

    private void showState(int kind, String title, String hint, String action,
                           final Runnable onAction) {
        list.setVisibility(View.INVISIBLE);
        stateBox.setVisibility(View.VISIBLE);
        stateTitle.setText(title);
        stateHint.setText(hint);
        stateIcon.setKind(Glyph.FOLDER);
        stateIcon.setGlyphColor(withAlpha(textDim, 0x66));
        if (action == null) {
            stateBtn.setVisibility(View.GONE);
            stateBtn.setOnClickListener(null);
        } else {
            stateBtn.setVisibility(View.VISIBLE);
            stateBtn.setText(action);
            stateBtn.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    if (onAction != null) {
                        onAction.run();
                    } else if (rootMode == ROOT_STORAGE && !hasAccess()) {
                        requestStorage();
                    } else {
                        load();
                    }
                }
            });
        }
    }

    private void requestStorage() {
        try {
            activity.requestStorageAccess();
        } catch (Throwable t) {
            toast("请到系统设置里开启文件访问权限");
        }
    }

    private void savePrefs() {
        try {
            if (prefs == null) {
                return;
            }
            prefs.edit()
                    .putInt(K_SORT, sortKey)
                    .putBoolean(K_ASC, sortAsc)
                    .putBoolean(K_HIDDEN, showHidden)
                    .putInt(K_ROOT, rootMode)
                    .putString(K_PATH, currentDir == null ? null : currentDir.getAbsolutePath())
                    .apply();
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------------ actions

    private void openEntry(Entry e) {
        if (e == null) {
            return;
        }
        if (e.dir) {
            navigateTo(e.file);
            return;
        }
        String kind = kindOf(e.name);
        if ("text".equals(kind) || "code".equals(kind)) {
            openEditor(e.file);
            return;
        }
        if ("image".equals(kind) || "video".equals(kind) || "music".equals(kind)) {
            if (openWithSystem(e.file, mimeOf(kind))) {
                return;
            }
        }
        EntryMenu(e);
    }

    private void openEditor(File f) {
        try {
            if (editor == null) {
                editor = new UxTextEditor(activity, activity.getPageContainer());
            }
            editor.open(f);
        } catch (Throwable t) {
            toast("打不开这个文件：" + t.getMessage());
        }
    }

    private void openFtp() {
        try {
            if (ftp == null) {
                ftp = new UxFtpBrowser(activity, activity.getPageContainer(), currentDir);
            }
            ftp.open();
        } catch (Throwable t) {
            toast("FTP 浏览器不可用");
        }
    }

    private boolean openWithSystem(File f, String mime) {
        try {
            android.net.Uri uri = UxFileProvider.uriFor(act, f);
            if (uri == null) {
                return false;
            }
            Intent i = new Intent(Intent.ACTION_VIEW);
            i.setDataAndType(uri, mime);
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            act.startActivity(i);
            return true;
        } catch (Throwable t) {
            toast("没有可打开该类型文件的应用");
            return false;
        }
    }

    private void EntryMenu(final Entry e) {
        final boolean isText = !e.dir
                && ("text".equals(kindOf(e.name)) || "code".equals(kindOf(e.name)));
        final List<String> items = new ArrayList<String>();
        items.add("打开");
        if (!e.dir) {
            items.add("用其他应用打开");
        }
        if (isText) {
            items.add("编辑文本");
        }
        items.add("复制");
        items.add("移动");
        items.add("重命名");
        items.add("复制路径");
        items.add("权限");
        items.add("详情");
        items.add("多选");
        if (!e.dir) {
            items.add("在终端打开");
        }
        items.add("删除");

        new AlertDialog.Builder(act)
                .setTitle(e.name)
                .setItems(items.toArray(new String[0]), new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int which) {
                        handleMenu(e, items.get(which), isText);
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    /**
     * Dispatch by the label itself, not by index: the menu is conditional
     * (文件 / 文本 / 文件夹各少几项), and an index-based mapping silently drifts
     * every time an item is inserted.
     */
    private void handleMenu(Entry e, String action, boolean isText) {
        if ("打开".equals(action)) {
            openEntry(e);
        } else if ("用其他应用打开".equals(action)) {
            openWithSystem(e.file, "*/*");
        } else if ("编辑文本".equals(action)) {
            openEditor(e.file);
        } else if ("复制".equals(action)) {
            setClipboard(e, false);
        } else if ("移动".equals(action)) {
            setClipboard(e, true);
        } else if ("重命名".equals(action)) {
            rename(e);
        } else if ("复制路径".equals(action)) {
            try {
                activity.copyToClipboard(e.file.getAbsolutePath());
                toast("已复制路径");
            } catch (Throwable t) {
                toast(e.file.getAbsolutePath());
            }
        } else if ("权限".equals(action)) {
            permissions(e.file);
        } else if ("详情".equals(action)) {
            details(e.file);
        } else if ("多选".equals(action)) {
            setMultiMode(true);
            toggleSelected(e);
        } else if ("在终端打开".equals(action)) {
            try {
                activity.openTerminalAt(e.file.getParentFile());
            } catch (Throwable t) {
                toast("无法打开终端");
            }
        } else if ("删除".equals(action)) {
            confirmDelete(e);
        }
    }

    // ------------------------------------------------------------ copy / move

    // ------------------------------------------------------------ multi-select

    private void setMultiMode(boolean on) {
        multiMode = on;
        if (!on) {
            selectedPaths.clear();
        }
        if (crumbBar != null) {
            crumbBar.setVisibility(on ? View.GONE : View.VISIBLE);
        }
        if (selBar != null) {
            selBar.setVisibility(on ? View.VISIBLE : View.GONE);
        }
        if (searchBox != null) {
            searchBox.setEnabled(!on);
        }
        updateSelCount();
        adapter.notifyDataSetChanged();
    }

    private void updateSelCount() {
        if (selCount != null) {
            selCount.setText("已选 " + selectedPaths.size() + " 项");
        }
    }

    private static String pathOf(File f) {
        try {
            return f.getCanonicalPath();
        } catch (Throwable t) {
            return f.getAbsolutePath();
        }
    }

    private boolean isSelected(Entry e) {
        return selectedPaths.contains(pathOf(e.file));
    }

    private void toggleSelected(Entry e) {
        String p = pathOf(e.file);
        if (!selectedPaths.remove(p)) {
            selectedPaths.add(p);
        }
        updateSelCount();
        adapter.notifyDataSetChanged();
    }

    private void selectAll() {
        for (Entry e : shown) {
            selectedPaths.add(pathOf(e.file));
        }
        updateSelCount();
        adapter.notifyDataSetChanged();
    }

    private List<File> selectedFiles() {
        List<File> out = new ArrayList<File>();
        for (String p : selectedPaths) {
            out.add(new File(p));
        }
        return out;
    }

    private void copySelected(boolean move) {
        List<File> picked = selectedFiles();
        if (picked.isEmpty()) {
            toast("还没有选中任何项目");
            return;
        }
        clipSources.clear();
        clipSources.addAll(picked);
        clipMove = move;
        renderClipboard();
        setMultiMode(false);
        toast((move ? "已选择移动 " : "已选择复制 ") + picked.size()
                + " 项，到目标文件夹点「粘贴」");
    }

    private void confirmDeleteSelected() {
        final List<File> picked = selectedFiles();
        if (picked.isEmpty()) {
            toast("还没有选中任何项目");
            return;
        }
        new AlertDialog.Builder(act)
                .setTitle("删除 " + picked.size() + " 项？")
                .setMessage("选中的文件和文件夹会被永久删除，无法恢复。")
                .setPositiveButton("删除", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        deleteSelected(picked);
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void deleteSelected(final List<File> picked) {
        final ProgressDialog pd = new ProgressDialog(act);
        pd.setMessage("正在删除…");
        pd.setCancelable(false);
        pd.show();
        new Thread(new Runnable() {
            public void run() {
                final int[] done = {0};
                for (File f : picked) {
                    try {
                        if (f.isDirectory() ? deleteRecursive(f) : f.delete()) {
                            done[0]++;
                        }
                    } catch (Throwable ignored) {
                    }
                }
                main.post(new Runnable() {
                    public void run() {
                        try {
                            pd.dismiss();
                        } catch (Throwable ignored) {
                        }
                        toast("已删除 " + done[0] + " / " + picked.size() + " 项");
                        setMultiMode(false);
                        load();
                    }
                });
            }
        }).start();
    }

    // ------------------------------------------------------------ copy / move

    private void setClipboard(Entry e, boolean move) {
        clipSources.clear();
        clipSources.add(e.file);
        clipMove = move;
        renderClipboard();
        toast((move ? "已选择移动「" : "已选择复制「") + e.name + "」，到目标文件夹点「粘贴」");
    }

    private void clearClipboard() {
        clipSources.clear();
        clipMove = false;
        renderClipboard();
    }

    private void renderClipboard() {
        if (pasteBtn == null) {
            return;
        }
        pasteBtn.setVisibility(clipSources.isEmpty() ? View.GONE : View.VISIBLE);
    }

    private void confirmPaste() {
        final List<File> sources = topLevelSources(clipSources);
        if (sources.isEmpty()) {
            toast("没有待粘贴的内容");
            return;
        }
        for (File src : sources) {
            if (!src.exists()) {
                toast("源文件已不存在");
                clearClipboard();
                return;
            }
        }
        final File dir = currentDir;
        if (dir == null || !dir.isDirectory()) {
            toast("目标文件夹不可用");
            return;
        }
        if (clipMove) {
            for (File src : sources) {
                if (isUnder(dir, src)) {
                    toast("不能把文件夹移动进它自己");
                    return;
                }
            }
        }

        String body;
        if (sources.size() == 1) {
            File src = sources.get(0);
            body = "「" + src.getName() + "」" + (clipMove ? " 移动至 " : " 复制至 ") + dir.getAbsolutePath();
            String name = uniqueName(dir, src.getName());
            if (!name.equals(src.getName())) {
                body += "\n同名，将改名为「" + name + "」";
            }
        } else {
            body = sources.size() + " 项" + (clipMove ? " 移动至 " : " 复制至 ") + dir.getAbsolutePath();
            int clash = 0;
            for (File src : sources) {
                if (!uniqueName(dir, src.getName()).equals(src.getName())) {
                    clash++;
                }
            }
            if (clash > 0) {
                body += "\n其中 " + clash + " 项同名，将自动改名";
            }
        }
        final boolean move = clipMove;
        new AlertDialog.Builder(act)
                .setTitle(move ? "移动到此" : "复制到此")
                .setMessage(body)
                .setPositiveButton("确定", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        performPaste(sources, dir, move);
                    }
                })
                .setNeutralButton("清空剪贴板", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        clearClipboard();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    /** A selected folder plus one of its children would paste the child twice. */
    private static List<File> topLevelSources(List<File> files) {
        List<File> out = new ArrayList<File>();
        for (File f : files) {
            boolean nested = false;
            for (File other : files) {
                if (other != f && isUnder(f, other)) {
                    nested = true;
                    break;
                }
            }
            if (!nested) {
                out.add(f);
            }
        }
        return out;
    }

    /** True when {@code child} is {@code parent} or sits somewhere under it. */
    private static boolean isUnder(File child, File parent) {
        try {
            String c = child.getCanonicalPath();
            String p = parent.getCanonicalPath();
            return c.equals(p) || c.startsWith(p + File.separator);
        } catch (Throwable t) {
            return false;
        }
    }

    /** Never overwrite: append " (2)", " (3)" before the extension when needed. */
    private static String uniqueName(File dir, String name) {
        if (!new File(dir, name).exists()) {
            return name;
        }
        int dot = name.lastIndexOf('.');
        String base = dot > 0 ? name.substring(0, dot) : name;
        String ext = dot > 0 ? name.substring(dot) : "";
        for (int i = 2; i < 1000; i++) {
            String candidate = base + " (" + i + ")" + ext;
            if (!new File(dir, candidate).exists()) {
                return candidate;
            }
        }
        return name + " (" + System.currentTimeMillis() + ")";
    }

    private void performPaste(final List<File> sources, final File dir, final boolean move) {
        final ProgressDialog pd = new ProgressDialog(act);
        pd.setMessage("正在" + (move ? "移动" : "复制") + " 1/" + sources.size() + "…");
        pd.setCancelable(false);
        pd.show();
        new Thread(new Runnable() {
            public void run() {
                final int[] done = {0, 0, 0}; // ok · failed · copied-but-source-left
                for (final File src : sources) {
                    final File dest = new File(dir, uniqueName(dir, src.getName()));
                    int r = 0;
                    try {
                        if (move) {
                            r = src.renameTo(dest) ? 1 : 0;
                            if (r == 0 && copyRecursive(src, dest)) {
                                r = deleteRecursive(src) ? 1 : 3;
                            }
                        } else {
                            r = copyRecursive(src, dest) ? 1 : 0;
                        }
                    } catch (Throwable t) {
                        r = 0;
                    }
                    if (r == 1) {
                        done[0]++;
                    } else if (r == 3) {
                        done[2]++;
                    } else {
                        done[1]++;
                    }
                    final int n = done[0] + done[1] + done[2];
                    main.post(new Runnable() {
                        public void run() {
                            pd.setMessage("正在" + (move ? "移动" : "复制")
                                    + " " + (n + 1) + "/" + sources.size() + "…");
                        }
                    });
                }
                main.post(new Runnable() {
                    public void run() {
                        try {
                            pd.dismiss();
                        } catch (Throwable ignored) {
                        }
                        String verb = move ? "已移动 " : "已复制 ";
                        if (done[1] > 0 || done[2] > 0) {
                            toast(verb + done[0] + " 项，失败 " + done[1] + " 项"
                                    + (done[2] > 0 ? "，另有 " + done[2] + " 项原文件未能删除" : ""));
                        } else {
                            toast(verb + done[0] + " 项");
                        }
                        if (move) {
                            clearClipboard();
                        }
                        load();
                    }
                });
            }
        }).start();
    }

    private static boolean copyRecursive(File src, File dest) {
        if (src.isDirectory()) {
            if (!dest.exists() && !dest.mkdirs()) {
                return false;
            }
            File[] kids = src.listFiles();
            if (kids == null) {
                return false;
            }
            for (File kid : kids) {
                if (!copyRecursive(kid, new File(dest, kid.getName()))) {
                    return false;
                }
            }
            return true;
        }
        // fifo / socket / device nodes have no useful byte stream to copy
        if (!src.isFile()) {
            return true;
        }
        FileInputStream in = null;
        FileOutputStream out = null;
        try {
            in = new FileInputStream(src);
            out = new FileOutputStream(dest);
            byte[] buf = new byte[65536];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            out.flush();
            return true;
        } catch (Throwable t) {
            return false;
        } finally {
            try {
                if (out != null) out.close();
            } catch (Throwable ignored) {
            }
            try {
                if (in != null) in.close();
            } catch (Throwable ignored) {
            }
        }
    }

    private void rename(final Entry e) {
        final EditText input = new EditText(act);
        input.setText(e.name);
        input.setSingleLine(true);
        input.setSelectAllOnFocus(true);
        input.setPadding(dp(20), dp(12), dp(20), dp(12));
        new AlertDialog.Builder(act)
                .setTitle("重命名")
                .setView(input)
                .setPositiveButton("确定", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        String name = input.getText().toString().trim();
                        if (name.length() == 0 || name.contains("/")) {
                            toast("名称不合法");
                            return;
                        }
                        File dest = new File(e.file.getParentFile(), name);
                        if (dest.exists() && !dest.equals(e.file)) {
                            toast("同名文件已存在");
                            return;
                        }
                        if (e.file.renameTo(dest)) {
                            toast("已重命名");
                            load();
                        } else {
                            toast("重命名失败");
                        }
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void confirmDelete(final Entry e) {
        String msg = e.dir
                ? "文件夹内的所有内容都会被删除，且无法恢复。"
                : "文件将被永久删除，无法恢复。";
        new AlertDialog.Builder(act)
                .setTitle("删除「" + e.name + "」？")
                .setMessage(msg)
                .setPositiveButton("删除", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        final boolean ok = deleteRecursive(e.file);
                        toast(ok ? "已删除" : "删除失败");
                        load();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private static boolean deleteRecursive(File f) {
        try {
            if (f.isDirectory()) {
                File[] kids = f.listFiles();
                if (kids != null) {
                    for (File k : kids) {
                        deleteRecursive(k);
                    }
                }
            }
            return f.delete();
        } catch (Throwable t) {
            return false;
        }
    }

    private void details(File f) {
        StringBuilder b = new StringBuilder();
        b.append("路径\n").append(f.getAbsolutePath()).append("\n\n");
        if (f.isDirectory()) {
            b.append("类型\n文件夹\n\n");
            int kids = countChildren(f);
            b.append("包含\n").append(kids < 0 ? "无法读取" : kids + " 项").append("\n\n");
        } else {
            b.append("类型\n").append(extOf(f.getName()).toUpperCase(Locale.US)).append(" 文件\n\n");
            b.append("大小\n").append(readableSize(f.length())).append("（").append(f.length()).append(" 字节）\n\n");
        }
        b.append("修改时间\n").append(formatTime(f.lastModified())).append("\n\n");
        b.append("权限\n").append(safeSymbolic(f)).append("  ").append(safeOctal(f));
        new AlertDialog.Builder(act)
                .setTitle(f.getName())
                .setMessage(b.toString())
                .setPositiveButton("关闭", null)
                .setNeutralButton("复制路径", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        try {
                            activity.copyToClipboard(f.getAbsolutePath());
                            toast("已复制路径");
                        } catch (Throwable ignored) {
                        }
                    }
                })
                .show();
    }

    private void permissions(final File f) {
        final EditText input = new EditText(act);
        input.setInputType(InputType.TYPE_CLASS_NUMBER);
        input.setText(safeOctal(f).replace("0", ""));
        input.setHint("例如 644");
        input.setSingleLine(true);
        input.setPadding(dp(20), dp(12), dp(20), dp(12));
        new AlertDialog.Builder(act)
                .setTitle("权限")
                .setMessage("当前：" + safeSymbolic(f) + "  " + safeOctal(f) + "\n输入八进制权限，例如 644 / 755")
                .setView(input)
                .setPositiveButton("应用", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        try {
                            int mode = Integer.parseInt(input.getText().toString().trim(), 8);
                            boolean ok = UxPermissions.apply(f, mode);
                            toast(ok ? "已应用 " + UxPermissions.octal(mode) : "应用失败（可能没有权限）");
                            load();
                        } catch (Throwable t) {
                            toast("请输入合法的八进制数字");
                        }
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void sortDialog() {
        final int[] key = {sortKey};
        final boolean[] asc = {sortAsc};
        final boolean[] hidden = {showHidden};

        LinearLayout col = new LinearLayout(act);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(20), dp(16), dp(20), dp(6));

        TextView l1 = label("排序依据");
        col.addView(l1, new LinearLayout.LayoutParams(-1, -2));

        LinearLayout row1 = new LinearLayout(act);
        row1.setOrientation(LinearLayout.HORIZONTAL);
        final TextView[] kChips = new TextView[3];
        String[] names = {"名称", "大小", "时间"};
        for (int i = 0; i < names.length; i++) {
            final int idx = i;
            kChips[i] = chip(names[i]);
            kChips[i].setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    key[0] = idx;
                    paintChips(kChips, key[0]);
                }
            });
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, dp(36), 1f);
            clp.rightMargin = dp(8);
            row1.addView(kChips[i], clp);
        }
        col.addView(row1, lp(-1, -2, 0, 8, 0, 0));

        TextView l2 = label("顺序");
        col.addView(l2, lp(-1, -2, 0, 14, 0, 0));

        LinearLayout row2 = new LinearLayout(act);
        row2.setOrientation(LinearLayout.HORIZONTAL);
        final TextView[] aChips = new TextView[2];
        String[] an = {"升序", "降序"};
        for (int i = 0; i < an.length; i++) {
            final boolean value = i == 0;
            aChips[i] = chip(an[i]);
            aChips[i].setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    asc[0] = value;
                    paintChips(aChips, value ? 0 : 1);
                }
            });
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, dp(36), 1f);
            clp.rightMargin = dp(8);
            row2.addView(aChips[i], clp);
        }
        col.addView(row2, lp(-1, -2, 0, 8, 0, 0));

        LinearLayout swRow = new LinearLayout(act);
        swRow.setOrientation(LinearLayout.HORIZONTAL);
        swRow.setGravity(Gravity.CENTER_VERTICAL);
        TextView swLabel = new TextView(act);
        swLabel.setText("显示隐藏文件");
        swLabel.setTextSize(13.5f);
        swLabel.setTextColor(textMain);
        swRow.addView(swLabel, new LinearLayout.LayoutParams(0, -2, 1f));
        final Switch sw = new Switch(act);
        sw.setChecked(hidden[0]);
        sw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(CompoundButton b, boolean checked) {
                hidden[0] = checked;
            }
        });
        swRow.addView(sw, new LinearLayout.LayoutParams(-2, -2));
        col.addView(swRow, lp(-1, -2, 0, 18, 0, 0));

        paintChips(kChips, key[0]);
        paintChips(aChips, asc[0] ? 0 : 1);

        new AlertDialog.Builder(act)
                .setView(col)
                .setPositiveButton("完成", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        sortKey = key[0];
                        sortAsc = asc[0];
                        showHidden = hidden[0];
                        savePrefs();
                        applyFilter(true);
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private TextView label(String text) {
        TextView t = new TextView(act);
        t.setText(text);
        t.setTextSize(12f);
        t.setTextColor(textDim);
        return t;
    }

    private TextView chip(String text) {
        TextView t = new TextView(act);
        t.setText(text);
        t.setTextSize(13f);
        t.setGravity(Gravity.CENTER);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        return t;
    }

    private void paintChips(TextView[] chips, int selected) {
        for (int i = 0; i < chips.length; i++) {
            boolean on = i == selected;
            chips[i].setTextColor(on ? UxTokens.ON_INK : UxTokens.INK);
            chips[i].setTypeface(on ? UxTokens.titleFace() : UxTokens.bodyFace());
            GradientDrawable bg = on
                    ? UxTokens.solid(act, UxTokens.INK, UxTokens.RADIUS_PILL)
                    : UxTokens.solid(act, UxTokens.SURFACE_2, UxTokens.RADIUS_PILL);
            chips[i].setBackground(new RippleDrawable(
                    ColorStateList.valueOf(on ? 0x22FFFFFF : 0x14000000), bg, null));
        }
    }

    private void overflowMenu() {
        final List<String> items = new ArrayList<String>();
        items.add("多选");
        items.add("排序方式");
        items.add(showHidden ? "隐藏隐藏文件" : "显示隐藏文件");
        items.add("复制当前路径");
        items.add("文件访问权限");
        new AlertDialog.Builder(act)
                .setItems(items.toArray(new String[0]), new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int which) {
                        String action = items.get(which);
                        if ("多选".equals(action)) {
                            setMultiMode(true);
                        } else if ("排序方式".equals(action)) {
                            sortDialog();
                        } else if ("隐藏隐藏文件".equals(action) || "显示隐藏文件".equals(action)) {
                            showHidden = !showHidden;
                            savePrefs();
                            applyFilter(true);
                        } else if ("复制当前路径".equals(action)) {
                            if (currentDir == null) {
                                toast("当前没有打开的目录");
                            } else {
                                try {
                                    activity.copyToClipboard(currentDir.getAbsolutePath());
                                    toast("已复制路径");
                                } catch (Throwable t) {
                                    toast(currentDir.getAbsolutePath());
                                }
                            }
                        } else {
                            requestStorage();
                        }
                    }
                })
                .show();
    }

    // ------------------------------------------------------------- row helpers

    /** One directory entry, snapshot of the filesystem at scan time. */
    static final class Entry {
        File file;
        String name;
        boolean dir;
        long size;
        long mtime;
        int childCount = -1;
        String kind;

        static Entry of(File f) {
            Entry e = new Entry();
            e.file = f;
            String n = f.getName();
            e.name = n.length() == 0 ? f.getAbsolutePath() : n;
            e.dir = f.isDirectory();
            e.size = e.dir ? 0 : f.length();
            e.mtime = f.lastModified();
            e.kind = e.dir ? "dir" : UxFilesView.kindOf(e.name);
            return e;
        }
    }

    private final class Adapter extends BaseAdapter {
        public int getCount() {
            return shown.size();
        }

        public Object getItem(int pos) {
            return shown.get(pos);
        }

        public long getItemId(int pos) {
            return pos;
        }

        public View getView(int pos, View convertView, ViewGroup parent) {
            LinearLayout row;
            Holder h;
            if (convertView instanceof LinearLayout && convertView.getTag() instanceof Holder) {
                row = (LinearLayout) convertView;
                h = (Holder) row.getTag();
            } else {
                row = new LinearLayout(act);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(dp(12), dp(12), dp(10), dp(12));
                h = new Holder();

                h.check = new TextView(act);
                h.check.setTextSize(18f);
                h.check.setGravity(Gravity.CENTER);
                h.check.setIncludeFontPadding(false);
                h.check.setVisibility(View.GONE);
                row.addView(h.check, new LinearLayout.LayoutParams(dp(24), dp(24)));

                h.badge = new FrameLayout(act);
                Glyph icon = new Glyph(act, Glyph.FILE, accent);
                icon.setPadding(dp(10), dp(10), dp(10), dp(10));
                h.icon = icon;
                h.badge.addView(icon, new FrameLayout.LayoutParams(-1, -1));
                row.addView(h.badge, new LinearLayout.LayoutParams(dp(42), dp(42)));

                LinearLayout col = new LinearLayout(act);
                col.setOrientation(LinearLayout.VERTICAL);
                h.name = new TextView(act);
                h.name.setTextSize(15f);
                h.name.setTextColor(UxTokens.INK);
                h.name.setSingleLine(true);
                h.name.setEllipsize(android.text.TextUtils.TruncateAt.MIDDLE);
                h.name.setIncludeFontPadding(false);
                col.addView(h.name, new LinearLayout.LayoutParams(-1, -2));

                h.meta = new TextView(act);
                h.meta.setTextSize(11.5f);
                h.meta.setTextColor(textDim);
                h.meta.setSingleLine(true);
                col.addView(h.meta, lp(-1, -2, 0, 3, 0, 0));
                LinearLayout.LayoutParams colLp = new LinearLayout.LayoutParams(0, -2, 1f);
                colLp.setMargins(dp(12), 0, dp(4), 0);
                row.addView(col, colLp);

                h.chevron = new Glyph(act, Glyph.CHEVRON, withAlpha(textDim, 0xCC));
                row.addView(h.chevron, new LinearLayout.LayoutParams(dp(16), dp(16)));

                h.more = new Glyph(act, Glyph.MORE, withAlpha(textDim, 0xCC));
                h.more.setPadding(dp(7), dp(7), dp(7), dp(7));
                h.more.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        Object tag = v.getTag();
                        if (tag instanceof Entry) {
                            EntryMenu((Entry) tag);
                        }
                    }
                });
                row.addView(h.more, new LinearLayout.LayoutParams(dp(30), dp(30)));
                row.setTag(h);
            }

            final Entry e = shown.get(pos);
            final boolean picked = multiMode && isSelected(e);
            int color = kindColor(e.kind);
            h.check.setVisibility(multiMode ? View.VISIBLE : View.GONE);
            h.check.setText(picked ? "●" : "○");
            h.check.setTextColor(picked ? UxTokens.INK : UxTokens.MUTED);
            h.badge.setBackground(round(UxTokens.SURFACE_2, UxTokens.RADIUS_CTL, 0, 0));
            h.icon.setKind("dir".equals(e.kind) ? Glyph.FOLDER : Glyph.FILE);
            h.icon.setGlyphColor(color);
            h.name.setText(e.name);
            h.meta.setText(metaOf(e));
            h.chevron.setVisibility(e.dir && !multiMode ? View.VISIBLE : View.GONE);
            h.more.setVisibility(!e.dir && !multiMode ? View.VISIBLE : View.GONE);
            h.more.setTag(e);
            h.name.setTextColor(textMain);
            row.setBackground(new RippleDrawable(
                    ColorStateList.valueOf((accent & 0x00FFFFFF) | (dark ? 0x2A000000 : 0x1A000000)),
                    round(picked ? UxTokens.SURFACE_2 : cardBg, 13, 1,
                            picked ? UxTokens.MUTED : stroke), null));
            return row;
        }
    }

    static final class Holder {
        TextView check;
        FrameLayout badge;
        Glyph icon;
        TextView name;
        TextView meta;
        Glyph chevron;
        Glyph more;
    }

    private String metaOf(Entry e) {
        if (e.dir) {
            if (e.childCount < 0) {
                return "文件夹";
            }
            return e.childCount == 0 ? "空文件夹" : e.childCount + " 项";
        }
        return readableSize(e.size) + "  ·  " + formatTime(e.mtime);
    }

    // ------------------------------------------------------------------ glyphs

    /** Tiny canvas glyph so the page needs no extra drawable resources. */
    static final class Glyph extends View {
        static final int SEARCH = 0;
        static final int CHEVRON = 1;
        static final int SORT = 2;
        static final int REFRESH = 3;
        static final int MORE = 4;
        static final int UP = 5;
        static final int CLOSE = 6;
        static final int FOLDER = 7;
        static final int FILE = 8;

        private final Paint strokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private int kind;
        private int color;
        private int inset;
        /** Vector drawable used by REFRESH (the user supplied circular arrow). */
        private Drawable vector;

        Glyph(Context c, int kind, int color) {
            super(c);
            this.kind = kind;
            this.color = color;
            strokePaint.setStyle(Paint.Style.STROKE);
            strokePaint.setStrokeCap(Paint.Cap.ROUND);
            strokePaint.setStrokeJoin(Paint.Join.ROUND);
            strokePaint.setColor(color);
            fillPaint.setStyle(Paint.Style.FILL);
            fillPaint.setColor(color);
        }

        void setKind(int k) {
            kind = k;
            invalidate();
        }

        /** Shrinks the drawn icon inside its view bounds so it never fills the button. */
        void setInset(int px) {
            inset = px;
            invalidate();
        }

        void setGlyphColor(int c) {
            color = c;
            strokePaint.setColor(c);
            fillPaint.setColor(c);
            invalidate();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth() - inset * 2;
            int h = getHeight() - inset * 2;
            if (w <= 0 || h <= 0) {
                return;
            }
            float s = Math.min(w, h);
            float ox = (getWidth() - s) / 2f;
            float oy = (getHeight() - s) / 2f;
            canvas.save();
            canvas.translate(ox, oy);
            drawGlyph(canvas, s);
            canvas.restore();
        }

        /**
         * Draws a vector drawable resource inside the glyph box, tinted with the current colour.
         *
         * @return false when the resource is missing, so the caller can fall back to a hand drawn
         *         glyph instead of leaving the button empty.
         */
        private boolean drawVector(Canvas canvas, float s, String name) {
            Drawable d = vector;
            if (d == null) {
                try {
                    int id = getResources().getIdentifier(name, "drawable",
                            getContext().getPackageName());
                    if (id == 0) {
                        return false;
                    }
                    d = getContext().getResources().getDrawable(id, getContext().getTheme());
                    if (d == null) {
                        return false;
                    }
                    d = d.mutate();
                    vector = d;
                } catch (Throwable t) {
                    return false;
                }
            }
            try {
                d.setTint(color);
            } catch (Throwable ignored) {
            }
            // The supplied artwork fills its whole viewBox, so leave a hair of breathing room
            // to match the stroke icons next to it.
            int box = Math.max(1, Math.round(s * 0.94f));
            int off = Math.round((s - box) / 2f);
            d.setBounds(off, off, off + box, off + box);
            d.draw(canvas);
            return true;
        }

        private void drawGlyph(Canvas canvas, float s) {
            float dens = getResources().getDisplayMetrics().density;
            strokePaint.setStrokeWidth(Math.max(1.4f * dens, s * 0.062f));
            switch (kind) {
                case SEARCH:
                    canvas.drawCircle(s * 0.44f, s * 0.44f, s * 0.27f, strokePaint);
                    canvas.drawLine(s * 0.64f, s * 0.64f, s * 0.86f, s * 0.86f, strokePaint);
                    break;
                case CHEVRON:
                    path.reset();
                    path.moveTo(s * 0.40f, s * 0.24f);
                    path.lineTo(s * 0.66f, s * 0.5f);
                    path.lineTo(s * 0.40f, s * 0.76f);
                    canvas.drawPath(path, strokePaint);
                    break;
                case UP:
                    path.reset();
                    path.moveTo(s * 0.24f, s * 0.60f);
                    path.lineTo(s * 0.5f, s * 0.34f);
                    path.lineTo(s * 0.76f, s * 0.60f);
                    canvas.drawPath(path, strokePaint);
                    canvas.drawLine(s * 0.5f, s * 0.40f, s * 0.5f, s * 0.82f, strokePaint);
                    break;
                case SORT:
                    float dens2 = getResources().getDisplayMetrics().density;
                    strokePaint.setStrokeWidth(Math.max(1.4f * dens2, s * 0.062f));
                    canvas.drawLine(s * 0.18f, s * 0.30f, s * 0.86f, s * 0.30f, strokePaint);
                    canvas.drawLine(s * 0.18f, s * 0.52f, s * 0.64f, s * 0.52f, strokePaint);
                    canvas.drawLine(s * 0.18f, s * 0.74f, s * 0.44f, s * 0.74f, strokePaint);
                    break;
                case REFRESH:
                    if (drawVector(canvas, s, "ux_ic_reload")) {
                        break;
                    }
                    path.reset();
                    float r = s * 0.28f;
                    android.graphics.RectF arc = new android.graphics.RectF(
                            s * 0.5f - r, s * 0.5f - r, s * 0.5f + r, s * 0.5f + r);
                    path.addArc(arc, -60f, 280f);
                    canvas.drawPath(path, strokePaint);
                    // arrow head at the arc start
                    path.reset();
                    path.moveTo(s * 0.5f + r * 0.86f, s * 0.5f - r * 0.86f);
                    path.lineTo(s * 0.5f + r * 1.34f, s * 0.5f - r * 0.60f);
                    path.lineTo(s * 0.5f + r * 1.36f, s * 0.5f - r * 1.10f);
                    canvas.drawPath(path, strokePaint);
                    break;
                case MORE:
                    fillPaint.setStyle(Paint.Style.FILL);
                    canvas.drawCircle(s * 0.26f, s * 0.5f, s * 0.085f, fillPaint);
                    canvas.drawCircle(s * 0.5f, s * 0.5f, s * 0.085f, fillPaint);
                    canvas.drawCircle(s * 0.74f, s * 0.5f, s * 0.085f, fillPaint);
                    break;
                case CLOSE:
                    canvas.drawLine(s * 0.28f, s * 0.28f, s * 0.72f, s * 0.72f, strokePaint);
                    canvas.drawLine(s * 0.72f, s * 0.28f, s * 0.28f, s * 0.72f, strokePaint);
                    break;
                case FOLDER:
                    path.reset();
                    path.moveTo(s * 0.12f, s * 0.78f);
                    path.lineTo(s * 0.12f, s * 0.26f);
                    path.lineTo(s * 0.40f, s * 0.26f);
                    path.lineTo(s * 0.50f, s * 0.38f);
                    path.lineTo(s * 0.86f, s * 0.38f);
                    path.lineTo(s * 0.86f, s * 0.78f);
                    path.close();
                    canvas.drawPath(path, strokePaint);
                    break;
                default: // FILE
                    path.reset();
                    path.moveTo(s * 0.30f, s * 0.14f);
                    path.lineTo(s * 0.60f, s * 0.14f);
                    path.lineTo(s * 0.76f, s * 0.31f);
                    path.lineTo(s * 0.76f, s * 0.86f);
                    path.lineTo(s * 0.30f, s * 0.86f);
                    path.close();
                    canvas.drawPath(path, strokePaint);
                    path.reset();
                    path.moveTo(s * 0.60f, s * 0.14f);
                    path.lineTo(s * 0.60f, s * 0.31f);
                    path.lineTo(s * 0.76f, s * 0.31f);
                    canvas.drawPath(path, strokePaint);
                    break;
            }
        }
    }

    // ------------------------------------------------------------------ format

    /** Human readable byte count, also used by the text editor overlay. */
    public static String readableSize(long bytes) {
        if (bytes < 0) {
            return "-";
        }
        if (bytes < 1024) {
            return bytes + " B";
        }
        double v = bytes;
        String[] units = {"KB", "MB", "GB", "TB", "PB"};
        int i = -1;
        while (v >= 1024 && i < units.length - 1) {
            v /= 1024;
            i++;
        }
        String num;
        if (v >= 100) {
            num = String.format(Locale.US, "%.0f", v);
        } else if (v >= 10) {
            num = String.format(Locale.US, "%.1f", v);
        } else {
            num = String.format(Locale.US, "%.2f", v);
        }
        return num + " " + units[i];
    }

    private static String formatTime(long millis) {
        if (millis <= 0) {
            return "-";
        }
        java.util.Calendar now = java.util.Calendar.getInstance();
        java.util.Calendar then = java.util.Calendar.getInstance();
        then.setTimeInMillis(millis);
        String pattern = now.get(java.util.Calendar.YEAR) == then.get(java.util.Calendar.YEAR)
                ? "MM-dd HH:mm" : "yyyy-MM-dd";
        return new SimpleDateFormat(pattern, Locale.US).format(new Date(millis));
    }

    private static String extOf(String name) {
        int dot = name.lastIndexOf('.');
        return dot > 0 && dot < name.length() - 1 ? name.substring(dot + 1) : "";
    }

    /** Coarse type key used for colours and default open behaviour. */
    static String kindOf(String name) {
        String ext = extOf(name).toLowerCase(Locale.US);
        if (ext.length() == 0) {
            return "other";
        }
        if (eq(ext, "jpg", "jpeg", "png", "gif", "bmp", "webp", "svg", "heic", "heif", "tif", "tiff", "ico")) {
            return "image";
        }
        if (eq(ext, "mp4", "mkv", "webm", "mov", "avi", "3gp", "flv", "ts", "m4v", "wmv")) {
            return "video";
        }
        if (eq(ext, "mp3", "flac", "wav", "ogg", "m4a", "aac", "opus", "amr", "wma", "mid")) {
            return "music";
        }
        if (eq(ext, "zip", "rar", "7z", "tar", "gz", "tgz", "bz2", "xz", "zst", "jar", "apk", "deb", "iso")) {
            return "archive";
        }
        if (eq(ext, "java", "kt", "js", "ts", "py", "c", "h", "cpp", "hpp", "cs", "go", "rs", "rb",
                "php", "sh", "bash", "zsh", "lua", "css", "scss", "html", "htm", "xml", "json",
                "yml", "yaml", "toml", "ini", "conf", "sql", "gradle", "mk")) {
            return "code";
        }
        if (eq(ext, "txt", "md", "log", "csv", "properties", "rst", "srt", "nfo", "readme")) {
            return "text";
        }
        return "other";
    }

    private static boolean eq(String v, String... set) {
        for (String s : set) {
            if (s.equals(v)) {
                return true;
            }
        }
        return false;
    }

    private static String mimeOf(String kind) {
        if ("image".equals(kind)) {
            return "image/*";
        }
        if ("video".equals(kind)) {
            return "video/*";
        }
        if ("music".equals(kind)) {
            return "audio/*";
        }
        return "*/*";
    }

    /** File kind tint: ink for folders, muted grey for everything else. */
    private int kindColor(String kind) {
        return "dir".equals(kind) ? UxTokens.INK : UxTokens.MUTED;
    }

    private String safeSymbolic(File f) {
        try {
            return UxPermissions.symbolic(UxPermissions.modeOf(f));
        } catch (Throwable t) {
            return "-";
        }
    }

    private String safeOctal(File f) {
        try {
            return UxPermissions.octal(UxPermissions.modeOf(f));
        } catch (Throwable t) {
            return "-";
        }
    }

    private static int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | ((alpha & 0xFF) << 24);
    }

    private void toast(String text) {
        try {
            activity.toast(text);
        } catch (Throwable t) {
            android.widget.Toast.makeText(act, text, android.widget.Toast.LENGTH_SHORT).show();
        }
    }
}
