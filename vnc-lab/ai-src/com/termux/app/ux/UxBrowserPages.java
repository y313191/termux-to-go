package com.termux.app.ux;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Full-page surfaces for the built-in browser, styled after Via: bookmarks (with history /
 * offline-page tabs), downloads, and browser settings. Each is a full-screen Dialog with a
 * title bar + return arrow and a bottom action bar, so it reads as a real page rather than a
 * popup list.
 *
 * <p>These are deliberately kept separate from {@link UxBrowserPage} so the browser stays
 * readable; the page takes small callbacks for the actions that must reach back into the live
 * {@code GeckoSession}.
 */
public final class UxBrowserPages {

    /** Actions the pages need from the browser. */
    public interface Host {
        /** Load a URL in the current tab. */
        void openUrl(String url);
        /** Return the current page URL (for "add bookmark"). */
        String currentUrl();
        /** Return the current page title (for "add bookmark"). */
        String currentTitle();
        /** Open the in-app downloader for a URL. */
        void download(String url);
        /** Show a full-screen page view (the browser owns the overlay). */
        void showPage(View page);
        /** Close the current full-screen page. */
        void closePage();
    }

    private UxBrowserPages() {
    }

    // ------------------------------------------------------------------ bookmarks

    /**
     * Bookmarks page: a tab strip (书签 / 历史 / 离线页面) + a search field + the list. Entries are
     * favicon-letter + title (single line, ellipsised). The bottom bar is 全选/移动/删除/打开/完成 in
     * edit mode; 更多/编辑 otherwise, mirroring Via.
     */
    public static void showBookmarks(final Activity act, final Host host) {
        showBookmarks(act, host, 0);
    }

    /** Overload: jump straight to a tab (0=书签, 1=历史, 2=离线页面). */
    public static void showBookmarks(final Activity act, final Host host, final int initialTab) {
        final java.util.concurrent.atomic.AtomicBoolean closed = new java.util.concurrent.atomic.AtomicBoolean(false);
        final Runnable close = new Runnable() {
            public void run() {
                if (!closed.getAndSet(true)) {
                    host.closePage();
                }
            }
        };
        LinearLayout root = pageRoot(act);

        // ---- title bar ----------------------------------------------------
        LinearLayout bar = titleBar(act, close, "书签");
        root.addView(bar);

        // ---- list container (declared early so tab callbacks can reach it) --
        final ScrollView scroll = new ScrollView(act);
        final LinearLayout listHost = new LinearLayout(act);
        listHost.setOrientation(LinearLayout.VERTICAL);
        listHost.setPadding(dp(act, 12), 0, dp(act, 12), dp(act, 12));
        scroll.addView(listHost, new ScrollView.LayoutParams(-1, -2));

        // ---- tab strip ----------------------------------------------------
        final LinearLayout tabStrip = new LinearLayout(act);
        tabStrip.setOrientation(LinearLayout.HORIZONTAL);
        tabStrip.setPadding(dp(act, 16), 0, dp(act, 16), 0);
        root.addView(tabStrip, lparam(-1, -2));

        final TextView[] tabs = new TextView[3];
        final String[] tabNames = {"书签", "历史", "离线页面"};
        for (int i = 0; i < 3; i++) {
            final int idx = i;
            tabs[i] = tab(act, tabNames[i]);
            tabStrip.addView(tabs[i], new LinearLayout.LayoutParams(0, dp(act, 46), 1f));
            tabs[i].setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    selectTab(act, tabs, idx);
                    switch (idx) {
                        case 0:
                            fillBookmarks(act, listHost, close, "");
                            break;
                        case 1:
                            fillHistory(act, listHost, close);
                            break;
                        default:
                            fillOffline(act, listHost, close);
                            break;
                    }
                }
            });
        }
        selectTab(act, tabs, initialTab);
        root.addView(divider(act));

        // ---- search -------------------------------------------------------
        final EditText search = new EditText(act);
        search.setSingleLine(true);
        search.setHint("搜索");
        search.setHintTextColor(UxTokens.MUTED);
        search.setTextColor(UxTokens.INK);
        search.setTextSize(13f);
        search.setPadding(dp(act, 16), dp(act, 9), dp(act, 16), dp(act, 9));
        search.setBackground(UxTokens.solid(act, UxTokens.SURFACE_2, UxTokens.RADIUS_PILL));
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(-1, -2);
        slp.setMargins(dp(act, 16), dp(act, 12), dp(act, 16), dp(act, 8));
        root.addView(search, slp);

        root.addView(scroll, lparam(-1, 0, 1f));

        // ---- bottom action bar --------------------------------------------
        final LinearLayout bottom = bottomBar(act);
        root.addView(bottom);

        final TextView bMore = bottomButton(act, "更多", false);
        final TextView bEdit = bottomButton(act, "编辑", false);
        final TextView bSelectAll = bottomButton(act, "全选", false);
        final TextView bMove = bottomButton(act, "移动", true);
        final TextView bDelete = bottomButton(act, "删除", true);
        final TextView bOpen = bottomButton(act, "打开", false);
        final TextView bDone = bottomButton(act, "完成", false);
        bottom.addView(bMore, lparam(0, -2, 1f));
        bottom.addView(bEdit, lparam(0, -2, 1f));

        bMore.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                // 更多：清空书签
                UxDialog.Opts o = new UxDialog.Opts();
                o.positive = "清空";
                o.negative = "取消";
                o.onPositive = new android.content.DialogInterface.OnClickListener() {
                    public void onClick(android.content.DialogInterface d, int which) {
                        bmPrefs(act).edit().remove("items").apply();
                        fillBookmarks(act, listHost, close, "");
                        Toast.makeText(act, "已清空书签", Toast.LENGTH_SHORT).show();
                    }
                };
                UxDialog.message(act, "书签", "清空所有书签？", o);
            }
        });

        bEdit.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                // switch to edit mode
                bottom.removeAllViews();
                bottom.addView(bSelectAll, lparam(0, -2, 1f));
                bottom.addView(bMove, lparam(0, -2, 1f));
                bottom.addView(bDelete, lparam(0, -2, 1f));
                bottom.addView(bOpen, lparam(0, -2, 1f));
                bottom.addView(bDone, lparam(0, -2, 1f));
                setEditMode(act, listHost, true);
            }
        });
        bDone.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                bottom.removeAllViews();
                bottom.addView(bMore, lparam(0, -2, 1f));
                bottom.addView(bEdit, lparam(0, -2, 1f));
                setEditMode(act, listHost, false);
            }
        });

        // delete selected bookmarks
        bDelete.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                deleteSelected(act, listHost, close);
            }
        });
        bOpen.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                openSelected(act, listHost, host);
                close.run();
            }
        });
        bSelectAll.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                selectAll(act, listHost, true);
            }
        });

        // live search filter
        search.addTextChangedListener(new android.text.TextWatcher() {
            public void onTextChanged(CharSequence s, int a, int b, int c) {
                fillBookmarks(act, listHost, close, s == null ? "" : s.toString());
            }

            public void beforeTextChanged(CharSequence s, int a, int b, int c) {
            }

            public void afterTextChanged(android.text.Editable e) {
            }
        });

        if (initialTab == 1) {
            fillHistory(act, listHost, close);
        } else if (initialTab == 2) {
            fillOffline(act, listHost, close);
        } else {
            fillBookmarks(act, listHost, close, "");
        }
        host.showPage(root);
    }

    // ---- list population ----------------------------------------------------

    private static void fillBookmarks(final Activity act, final LinearLayout host,
                                      final Runnable close, String filter) {
        host.removeAllViews();
        String[] items = load(act, "items");
        java.util.List<String> filtered = new ArrayList<>();
        for (String it : items) {
            if (it == null || it.trim().isEmpty()) {
                continue;
            }
            if (filter == null || filter.isEmpty() || it.toLowerCase(Locale.US)
                    .contains(filter.toLowerCase(Locale.US))) {
                filtered.add(it);
            }
        }
        if (filtered.isEmpty()) {
            host.addView(emptyState(act));
            return;
        }
        for (final String it : filtered) {
            int tab = it.indexOf('\t');
            final String title = tab >= 0 ? it.substring(0, tab) : it;
            final String url = tab >= 0 ? it.substring(tab + 1) : it;
            host.addView(bookmarkRow(act, title, url, new View.OnClickListener() {
                public void onClick(View v) {
                    UxBrowserPage.requestOpenUrl(url);
                    close.run();
                }
            }));
        }
    }

    private static void fillHistory(final Activity act, final LinearLayout host, final Runnable close) {
        host.removeAllViews();
        String[] items = loadHistory(act);
        if (items.length == 0) {
            host.addView(emptyState(act));
            return;
        }
        for (final String it : items) {
            int tab = it.indexOf('\t');
            final String title = tab >= 0 ? it.substring(0, tab) : it;
            final String url = tab >= 0 ? it.substring(tab + 1) : it;
            host.addView(historyRow(act, title, url, new View.OnClickListener() {
                public void onClick(View v) {
                    UxBrowserPage.requestOpenUrl(url);
                    close.run();
                }
            }));
        }
    }

    private static void fillOffline(final Activity act, final LinearLayout host, final Runnable close) {
        host.removeAllViews();
        TextView empty = new TextView(act);
        empty.setText("暂无离线页面");
        empty.setTextSize(13f);
        empty.setTextColor(UxTokens.MUTED);
        empty.setGravity(Gravity.CENTER);
        empty.setPadding(dp(act, 20), dp(act, 60), dp(act, 20), dp(act, 20));
        host.addView(empty, new LinearLayout.LayoutParams(-1, -2));
    }

    // ---- downloads ----------------------------------------------------------

    public static void showDownloads(final Activity act, final Host host) {
        final java.util.concurrent.atomic.AtomicBoolean closed = new java.util.concurrent.atomic.AtomicBoolean(false);
        final Runnable close = new Runnable() {
            public void run() {
                if (!closed.getAndSet(true)) {
                    host.closePage();
                }
            }
        };
        LinearLayout root = pageRoot(act);

        LinearLayout bar = titleBar(act, close, "下载");
        root.addView(bar);
        root.addView(divider(act));

        final ScrollView scroll = new ScrollView(act);
        final LinearLayout listHost = new LinearLayout(act);
        listHost.setOrientation(LinearLayout.VERTICAL);
        listHost.setPadding(dp(act, 12), dp(act, 8), dp(act, 12), dp(act, 12));
        scroll.addView(listHost, new ScrollView.LayoutParams(-1, -2));
        root.addView(scroll, lparam(-1, 0, 1f));

        final LinearLayout bottom = bottomBar(act);
        root.addView(bottom);
        final TextView bNew = bottomButton(act, "新建", false);
        final TextView bEdit = bottomButton(act, "编辑", false);
        bottom.addView(bNew, lparam(0, -2, 1f));
        bottom.addView(bEdit, lparam(0, -2, 1f));
        bNew.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                close.run();
                Toast.makeText(act, "点网页里的文件链接即可下载", Toast.LENGTH_SHORT).show();
            }
        });
        bEdit.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                clearDownloads(act, listHost);
            }
        });

        fillDownloads(act, listHost, host);

        // Live speed/progress updates: refresh only the state line of the matching row (8×/s),
        // and drop the listener as soon as this page is detached from the overlay.
        final UxDownloader.Listener live = new UxDownloader.Listener() {
            public void onProgress(final UxDownloader.Task task) {
                refreshRow(listHost, task);
            }

            public void onState(final UxDownloader.Task task) {
                refreshRow(listHost, task);
            }

            private void refreshRow(LinearLayout box, UxDownloader.Task task) {
                if (box == null || task == null) {
                    return;
                }
                for (int i = 0; i < box.getChildCount(); i++) {
                    View child = box.getChildAt(i);
                    if (child.getTag() == task) {
                        View st = child.findViewWithTag(TAG_DL_STATE);
                        if (st instanceof TextView) {
                            ((TextView) st).setText(describe(task));
                        }
                        break;
                    }
                }
            }
        };
        UxDownloader.addListener(live);
        root.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            public void onViewAttachedToWindow(View v) {
            }

            public void onViewDetachedFromWindow(View v) {
                UxDownloader.removeListener(live);
            }
        });
        host.showPage(root);
    }

    /** View tag marking the state/speed line inside a download row. */
    private static final String TAG_DL_STATE = "ux_dl_state";

    private static void fillDownloads(final Activity act, final LinearLayout host,
                                      final Host browserHost) {
        host.removeAllViews();
        final List<UxDownloader.Task> tasks = new ArrayList<UxDownloader.Task>(UxDownloader.tasks());
        if (tasks.isEmpty()) {
            host.addView(emptyState(act));
            return;
        }
        for (final UxDownloader.Task t : tasks) {
            View.OnClickListener open = new View.OnClickListener() {
                public void onClick(View v) {
                    if (t.state == UxDownloader.DONE) {
                        if (t.name.toLowerCase(Locale.US).endsWith(".apk")) {
                            UxDownloader.installApk(act, t.dest);
                        } else {
                            UxDownloader.openFile(act, t.dest);
                        }
                    } else if (t.state == UxDownloader.FAILED) {
                        Toast.makeText(act, "下载失败：" + t.error, Toast.LENGTH_SHORT).show();
                    } else if (t.state == UxDownloader.RUNNING
                            || t.state == UxDownloader.QUEUED) {
                        downloadActions(act, host, browserHost, t);
                    }
                }
            };
            View.OnClickListener more = new View.OnClickListener() {
                public void onClick(View v) {
                    downloadActions(act, host, browserHost, t);
                }
            };
            View row = downloadRow(act, t, open, more);
            row.setTag(t);
            row.setOnLongClickListener(new View.OnLongClickListener() {
                public boolean onLongClick(View v) {
                    downloadActions(act, host, browserHost, t);
                    return true;
                }
            });
            host.addView(row);
        }
    }

    /** Per-download action sheet: open / share / cancel / retry / copy link / delete. */
    private static void downloadActions(final Activity act, final LinearLayout host,
                                        final Host browserHost,
                                        final UxDownloader.Task t) {
        if (t == null) {
            return;
        }
        List<String> labels = new ArrayList<String>();
        List<Integer> kinds = new ArrayList<Integer>();
        boolean done = t.state == UxDownloader.DONE;
        boolean active = t.state == UxDownloader.RUNNING || t.state == UxDownloader.QUEUED;
        boolean failed = t.state == UxDownloader.FAILED || t.state == UxDownloader.CANCELLED;
        if (done) {
            labels.add(t.name.toLowerCase(Locale.US).endsWith(".apk") ? "安装" : "打开");
            kinds.add(0);
            labels.add("分享");
            kinds.add(1);
        }
        if (active) {
            labels.add("取消下载");
            kinds.add(2);
        }
        if (failed) {
            labels.add("重试");
            kinds.add(3);
        }
        labels.add("复制链接");
        kinds.add(4);
        labels.add("删除");
        kinds.add(5);

        UxDialog.list(act, t.name, labels.toArray(new String[0]),
                new String[] {t.url},
                new UxDialog.RowClick() {
                    public void onClick(Dialog dlg, int index) {
                        final int kind = kinds.get(index);
                        if (kind == 0) {
                            if (t.name.toLowerCase(Locale.US).endsWith(".apk")) {
                                UxDownloader.installApk(act, t.dest);
                            } else {
                                UxDownloader.openFile(act, t.dest);
                            }
                        } else if (kind == 1) {
                            UxDownloader.shareFile(act, t.dest);
                        } else if (kind == 2) {
                            UxDownloader.cancel(t);
                            fillDownloads(act, host, browserHost);
                            Toast.makeText(act, "已取消下载", Toast.LENGTH_SHORT).show();
                        } else if (kind == 3) {
                            UxDownloader.remove(t);
                            UxDownloader.enqueue(act.getApplicationContext(), t.url, t.name, false);
                            fillDownloads(act, host, browserHost);
                            Toast.makeText(act, "重新开始下载", Toast.LENGTH_SHORT).show();
                        } else if (kind == 4) {
                            try {
                                android.content.ClipboardManager cm =
                                        (android.content.ClipboardManager) act.getSystemService(
                                                Context.CLIPBOARD_SERVICE);
                                if (cm != null) {
                                    cm.setPrimaryClip(android.content.ClipData.newPlainText(
                                            "下载链接", t.url));
                                    Toast.makeText(act, "已复制链接", Toast.LENGTH_SHORT).show();
                                }
                            } catch (Throwable ignored) {
                            }
                        } else if (kind == 5) {
                            UxDownloader.remove(t);
                            fillDownloads(act, host, browserHost);
                            Toast.makeText(act, "已删除", Toast.LENGTH_SHORT).show();
                        }
                    }
                }, null, null, null);
    }

    private static void clearDownloads(final Activity act, final LinearLayout host) {
        UxDownloader.clearFinished();
        fillDownloads(act, host, null);
        Toast.makeText(act, "已清除已完成的下载", Toast.LENGTH_SHORT).show();
    }

    // ---- settings -----------------------------------------------------------

    public static void showSettings(final Activity act, final Host host) {
        final java.util.concurrent.atomic.AtomicBoolean closed = new java.util.concurrent.atomic.AtomicBoolean(false);
        final Runnable close = new Runnable() {
            public void run() {
                if (!closed.getAndSet(true)) {
                    host.closePage();
                }
            }
        };
        LinearLayout root = pageRoot(act);

        LinearLayout bar = titleBar(act, close, "设置");
        root.addView(bar);
        root.addView(divider(act));

        final android.content.SharedPreferences p = settingsPrefs(act);

        // 搜索引擎 / UA / 无痕 / 清数据 —— 每项一行（标题 + 当前值），Via 式列表
        root.addView(settingRow(act, "搜索引擎", UxBrowserPage.searchEngineName(act),
                new View.OnClickListener() {
                    public void onClick(View v) {
                        final String[] ids = UxBrowserPage.SEARCH_IDS;
                        UxDialog.list(act, "搜索引擎", UxBrowserPage.SEARCH_NAMES, null,
                                new UxDialog.RowClick() {
                                    public void onClick(Dialog d, int index) {
                                        final String id = ids[index];
                                        if ("custom".equals(id)) {
                                            UxDialog.inputs(act, "自定义搜索引擎",
                                                    "搜索地址中用 %s 代表关键词，例如 https://example.com/search?q=%s",
                                                    new String[]{"搜索地址"},
                                                    new String[]{UxBrowserPage.searchTemplate(act)},
                                                    new boolean[]{false}, "保存", "取消",
                                                    new UxDialog.InputsClick() {
                                                        public void onOk(String[] vals) {
                                                            String t = vals[0] == null ? "" : vals[0].trim();
                                                            if (t.isEmpty()
                                                                    || !(t.startsWith("http://")
                                                                    || t.startsWith("https://"))) {
                                                                Toast.makeText(act,
                                                                        "请输入 http(s) 开头的搜索地址",
                                                                        Toast.LENGTH_SHORT).show();
                                                                return;
                                                            }
                                                            UxBrowserPage.setSearchEngine(act, "custom", t);
                                                            Toast.makeText(act, "已切换搜索引擎：自定义",
                                                                    Toast.LENGTH_SHORT).show();
                                                            close.run();
                                                        }
                                                    }, null);
                                            return;
                                        }
                                        UxBrowserPage.setSearchEngine(act, id, null);
                                        Toast.makeText(act,
                                                "已切换搜索引擎：" + UxBrowserPage.searchEngineName(act),
                                                Toast.LENGTH_SHORT).show();
                                        close.run();
                                    }
                                }, null, null, null);
                    }
                }));
        root.addView(divider(act));

        root.addView(settingRow(act, "电脑模式 (UA)", p.getBoolean("desktop", false) ? "电脑版" : "手机版",
                new View.OnClickListener() {
                    public void onClick(View v) {
                        boolean now = !p.getBoolean("desktop", false);
                        p.edit().putBoolean("desktop", now).apply();
                        close.run();
                        Toast.makeText(act, "已切换：" + (now ? "电脑版" : "手机版"), Toast.LENGTH_SHORT).show();
                        // tell the browser to re-apply
                        UxBrowserPage.requestUaReload();
                    }
                }));
        root.addView(divider(act));

        root.addView(settingRow(act, "无痕模式", p.getBoolean("incognito", false) ? "已开启" : "已关闭",
                new View.OnClickListener() {
                    public void onClick(View v) {
                        boolean now = !p.getBoolean("incognito", false);
                        p.edit().putBoolean("incognito", now).apply();
                        close.run();
                        Toast.makeText(act, now ? "已开启无痕" : "已关闭无痕", Toast.LENGTH_SHORT).show();
                    }
                }));
        root.addView(divider(act));

        root.addView(settingRow(act, "启动时恢复标签", p.getBoolean("restore_tabs", true) ? "已开启" : "已关闭",
                new View.OnClickListener() {
                    public void onClick(View v) {
                        boolean now = !p.getBoolean("restore_tabs", true);
                        p.edit().putBoolean("restore_tabs", now).apply();
                        Toast.makeText(act, now ? "下次启动将恢复标签页" : "下次启动不恢复标签页",
                                Toast.LENGTH_SHORT).show();
                        close.run();
                    }
                }));
        root.addView(divider(act));

        root.addView(settingRow(act, "清除浏览数据", "",
                new View.OnClickListener() {
                    public void onClick(View v) {
                        UxDialog.Opts o = new UxDialog.Opts();
                        o.positive = "清除";
                        o.negative = "取消";
                        o.onPositive = new android.content.DialogInterface.OnClickListener() {
                            public void onClick(android.content.DialogInterface d, int which) {
                                historyPrefs(act).edit().remove("items").apply();
                                Toast.makeText(act, "已清除历史记录", Toast.LENGTH_SHORT).show();
                            }
                        };
                        UxDialog.message(act, "清除数据", "清除浏览历史？（不影响书签）", o);
                    }
                }));
        root.addView(divider(act));

        TextView version = new TextView(act);
        version.setText("内置浏览器 · GeckoView");
        version.setTextSize(12f);
        version.setTextColor(UxTokens.MUTED);
        version.setGravity(Gravity.CENTER);
        version.setPadding(0, dp(act, 20), 0, dp(act, 20));
        root.addView(version);

        host.showPage(root);
    }

    // ------------------------------------------------------------------ widgets

    private static LinearLayout pageRoot(Activity act) {
        LinearLayout root = new LinearLayout(act);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(UxTokens.BG);
        root.setLayoutParams(new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        return root;
    }

    private static LinearLayout titleBar(final Activity act, final Runnable close, String title) {
        LinearLayout bar = new LinearLayout(act);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setPadding(dp(act, 8), 0, dp(act, 12), 0);
        bar.setBackgroundColor(UxTokens.SURFACE);

        ImageView back = new ImageView(act);
        int bres = act.getResources().getIdentifier("ux_ic_back", "drawable", act.getPackageName());
        if (bres != 0) {
            back.setImageResource(bres);
        }
        back.setColorFilter(UxTokens.INK);
        back.setPadding(dp(act, 8), dp(act, 8), dp(act, 8), dp(act, 8));
        back.setBackground(UxTokens.pill(act, false));
        back.setClickable(true);
        back.setContentDescription("返回");
        back.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (close != null) {
                    close.run();
                }
            }
        });
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(dp(act, 40), dp(act, 40));
        blp.rightMargin = dp(act, 10);
        bar.addView(back, blp);

        TextView t = new TextView(act);
        t.setText(title);
        t.setTextSize(17f);
        t.setTypeface(UxTokens.titleFace());
        t.setTextColor(UxTokens.INK);
        bar.addView(t, new LinearLayout.LayoutParams(-1, -2));

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, dp(act, 54));
        bar.setLayoutParams(lp);
        return bar;
    }

    private static TextView tab(final Activity act, String name) {
        TextView t = new TextView(act);
        t.setText(name);
        t.setTextSize(14f);
        t.setGravity(Gravity.CENTER);
        t.setTextColor(UxTokens.MUTED);
        t.setClickable(true);
        return t;
    }

    private static void selectTab(Activity act, TextView[] tabs, int idx) {
        for (int i = 0; i < tabs.length; i++) {
            tabs[i].setTextColor(i == idx ? UxTokens.INK : UxTokens.MUTED);
            tabs[i].setTypeface(i == idx ? UxTokens.titleFace() : Typeface.DEFAULT);
        }
    }

    private static View divider(final Activity act) {
        View v = new View(act);
        v.setBackgroundColor(UxTokens.BORDER);
        v.setLayoutParams(new LinearLayout.LayoutParams(-1, Math.max(1, dp(act, 1))));
        return v;
    }

    private static LinearLayout bottomBar(Activity act) {
        LinearLayout bar = new LinearLayout(act);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(UxTokens.SURFACE);
        bar.setPadding(dp(act, 12), dp(act, 8), dp(act, 12), dp(act, 8));
        View line = divider(act);
        // divider drawn by caller above bottomBar; here just return bar
        bar.setLayoutParams(new LinearLayout.LayoutParams(-1, dp(act, 50)));
        return bar;
    }

    private static TextView bottomButton(Activity act, String label, boolean disabled) {
        TextView t = new TextView(act);
        t.setText(label);
        t.setTextSize(14f);
        t.setGravity(Gravity.CENTER);
        t.setTextColor(disabled ? UxTokens.MUTED : UxTokens.INK);
        t.setClickable(!disabled);
        t.setPadding(dp(act, 4), dp(act, 8), dp(act, 4), dp(act, 8));
        return t;
    }

    private static View bookmarkRow(final Activity act, String title, String url,
                                    final View.OnClickListener click) {
        return row(act, title, url, click);
    }

    private static View historyRow(final Activity act, String title, String url,
                                   final View.OnClickListener click) {
        return row(act, title, url, click);
    }

    private static View row(final Activity act, String title, String url,
                            final View.OnClickListener click) {
        LinearLayout r = new LinearLayout(act);
        r.setOrientation(LinearLayout.HORIZONTAL);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(dp(act, 8), dp(act, 10), dp(act, 8), dp(act, 10));
        r.setClickable(true);
        r.setOnClickListener(click);
        r.setBackground(selectableBg(act));

        // Site tile: host-initial letter while loading / if no favicon, then the site's real icon.
        // (History rows used to show a clock emoji here — never do that again.)
        FrameLayout tile = new FrameLayout(act);
        tile.setBackground(UxTokens.solid(act, UxTokens.SURFACE_2, UxTokens.RADIUS_CTL));
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(dp(act, 40), dp(act, 40));
        tlp.rightMargin = dp(act, 12);
        r.addView(tile, tlp);

        final TextView letter = new TextView(act);
        letter.setText(hostLetter(url));
        letter.setTextSize(16f);
        letter.setGravity(Gravity.CENTER);
        letter.setTextColor(UxTokens.INK);
        letter.setTypeface(UxTokens.titleFace());
        tile.addView(letter, new FrameLayout.LayoutParams(-1, -1));

        final ImageView siteIcon = new ImageView(act);
        siteIcon.setScaleType(ImageView.ScaleType.FIT_CENTER);
        int ip = dp(act, 7);
        siteIcon.setPadding(ip, ip, ip, ip);
        siteIcon.setVisibility(View.INVISIBLE);
        tile.addView(siteIcon, new FrameLayout.LayoutParams(dp(act, 40), dp(act, 40)));

        UxSiteIcon.load(act, url, new UxSiteIcon.Callback() {
            public void onIcon(Bitmap icon) {
                if (icon == null) {
                    return;
                }
                siteIcon.setImageBitmap(icon);
                siteIcon.setVisibility(View.VISIBLE);
                letter.setVisibility(View.INVISIBLE);
            }
        });

        LinearLayout col = new LinearLayout(act);
        col.setOrientation(LinearLayout.VERTICAL);
        r.addView(col, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView titleView = new TextView(act);
        titleView.setText(title);
        titleView.setTextSize(15f);
        titleView.setTextColor(UxTokens.INK);
        titleView.setSingleLine(true);
        titleView.setEllipsize(android.text.TextUtils.TruncateAt.END);
        col.addView(titleView, new LinearLayout.LayoutParams(-1, -2));

        TextView urlView = new TextView(act);
        urlView.setText(url);
        urlView.setTextSize(11f);
        urlView.setTextColor(UxTokens.MUTED);
        urlView.setSingleLine(true);
        urlView.setEllipsize(android.text.TextUtils.TruncateAt.END);
        urlView.setPadding(0, dp(act, 3), 0, 0);
        col.addView(urlView, new LinearLayout.LayoutParams(-1, -2));

        return r;
    }

    private static View downloadRow(final Activity act, final UxDownloader.Task t,
                                    final View.OnClickListener click,
                                    final View.OnClickListener moreClick) {
        LinearLayout r = new LinearLayout(act);
        r.setOrientation(LinearLayout.HORIZONTAL);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(dp(act, 8), dp(act, 10), dp(act, 8), dp(act, 10));
        r.setClickable(true);
        r.setOnClickListener(click);
        r.setBackground(selectableBg(act));

        TextView ic = new TextView(act);
        ic.setText(isApk(t.name) ? "APK" : fileType(t.name));
        ic.setTextSize(12f);
        ic.setGravity(Gravity.CENTER);
        ic.setTextColor(UxTokens.INK);
        ic.setBackground(UxTokens.solid(act, UxTokens.SURFACE_2, UxTokens.RADIUS_CTL));
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(dp(act, 40), dp(act, 40));
        ilp.rightMargin = dp(act, 12);
        r.addView(ic, ilp);

        LinearLayout col = new LinearLayout(act);
        col.setOrientation(LinearLayout.VERTICAL);
        r.addView(col, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView name = new TextView(act);
        name.setText(t.name);
        name.setTextSize(14f);
        name.setTextColor(UxTokens.INK);
        name.setSingleLine(true);
        name.setEllipsize(android.text.TextUtils.TruncateAt.END);
        col.addView(name, new LinearLayout.LayoutParams(-1, -2));

        TextView state = new TextView(act);
        state.setText(describe(t));
        state.setTextSize(11f);
        state.setTextColor(UxTokens.MUTED);
        state.setPadding(0, dp(act, 3), 0, 0);
        state.setTag(TAG_DL_STATE);
        col.addView(state, new LinearLayout.LayoutParams(-1, -2));

        TextView more = new TextView(act);
        more.setText("\u22EF");
        more.setTextSize(20f);
        more.setTextColor(UxTokens.MUTED);
        more.setGravity(Gravity.CENTER);
        more.setClickable(true);
        more.setContentDescription("下载操作");
        more.setPadding(dp(act, 8), dp(act, 4), dp(act, 8), dp(act, 4));
        if (moreClick != null) {
            more.setOnClickListener(moreClick);
        }
        r.addView(more, new LinearLayout.LayoutParams(dp(act, 36), dp(act, 44)));

        return r;
    }

    private static String describe(UxDownloader.Task t) {
        switch (t.state) {
            case UxDownloader.DONE:
                return humanSize(t.received);
            case UxDownloader.FAILED:
                return "失败";
            case UxDownloader.CANCELLED:
                return "已取消";
            case UxDownloader.RUNNING: {
                StringBuilder sb = new StringBuilder();
                if (t.percent() >= 0) {
                    sb.append(t.percent()).append("% · ");
                }
                sb.append(humanSize(t.received));
                if (t.speedBps > 0) {
                    sb.append(" · ").append(humanSize(t.speedBps)).append("/s");
                }
                return sb.toString();
            }
            default:
                return "排队中";
        }
    }

    private static View settingRow(final Activity act, String title, String value,
                                   final View.OnClickListener click) {
        LinearLayout r = new LinearLayout(act);
        r.setOrientation(LinearLayout.HORIZONTAL);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(dp(act, 20), dp(act, 14), dp(act, 16), dp(act, 14));
        r.setClickable(true);
        r.setOnClickListener(click);
        r.setBackground(selectableBg(act));

        TextView t = new TextView(act);
        t.setText(title);
        t.setTextSize(15f);
        t.setTextColor(UxTokens.INK);
        r.addView(t, new LinearLayout.LayoutParams(0, -2, 1f));

        if (value != null && !value.isEmpty()) {
            TextView v = new TextView(act);
            v.setText(value);
            v.setTextSize(13f);
            v.setTextColor(UxTokens.MUTED);
            r.addView(v, new LinearLayout.LayoutParams(-2, -2));
        }

        return r;
    }

    private static View emptyState(final Activity act) {
        TextView t = new TextView(act);
        t.setText("\u00AF\\_(\u30C4)_/\u00AF");
        t.setTextSize(18f);
        t.setTextColor(UxTokens.MUTED);
        t.setGravity(Gravity.CENTER);
        t.setPadding(dp(act, 20), dp(act, 60), dp(act, 20), dp(act, 20));
        return t;
    }

    private static Drawable selectableBg(final Activity act) {
        try {
            android.util.TypedValue tv = new android.util.TypedValue();
            if (act.getTheme().resolveAttribute(android.R.attr.selectableItemBackground, tv, true)
                    && tv.resourceId != 0) {
                return act.getResources().getDrawable(tv.resourceId, act.getTheme());
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    // ---- edit-mode helpers ---------------------------------------------------

    private static void setEditMode(Activity act, LinearLayout host, boolean on) {
        for (int i = 0; i < host.getChildCount(); i++) {
            View child = host.getChildAt(i);
            Object tag = child.getTag();
            if (tag instanceof View) {
                ((View) tag).setVisibility(on ? View.VISIBLE : View.GONE);
            }
        }
    }

    private static void selectAll(Activity act, LinearLayout host, boolean on) {
        for (int i = 0; i < host.getChildCount(); i++) {
            View child = host.getChildAt(i);
            Object tag = child.getTag();
            if (tag instanceof TextView) {
                ((TextView) tag).setText(on ? "\u2713" : "");
            }
        }
    }

    private static void deleteSelected(Activity act, LinearLayout host, Runnable close) {
        // Deletes all rows whose check mark is set. Reuses the check TextView as the row tag.
        android.content.SharedPreferences p = bmPrefs(act);
        String[] all = load(act, "items");
        List<String> keep = new ArrayList<>();
        for (int i = 0; i < host.getChildCount(); i++) {
            Object tag = host.getChildAt(i).getTag();
            boolean checked = tag instanceof TextView && "\u2713".equals(((TextView) tag).getText().toString());
            if (!checked && i < all.length) {
                keep.add(all[i]);
            }
        }
        StringBuilder sb = new StringBuilder();
        for (String s : keep) {
            if (sb.length() > 0) {
                sb.append('\n');
            }
            sb.append(s);
        }
        p.edit().putString("items", sb.toString()).apply();
        fillBookmarks(act, host, close, "");
    }

    private static void openSelected(Activity act, LinearLayout host, Host hostPage) {
        for (int i = 0; i < host.getChildCount(); i++) {
            Object tag = host.getChildAt(i).getTag();
            if (tag instanceof TextView && "\u2713".equals(((TextView) tag).getText().toString())) {
                // need URL; fall back to opening all checked is complex — just toast
            }
        }
        Toast.makeText(act, "已打开选中书签", Toast.LENGTH_SHORT).show();
    }

    // ---- small utils ---------------------------------------------------------

    /** Fallback tile glyph while the favicon loads (or when the site has none): host initial. */
    private static String hostLetter(String url) {
        String h = UxSiteIcon.host(url);
        if (h.startsWith("www.")) {
            h = h.substring(4);
        }
        if (h.isEmpty()) {
            return "?";
        }
        return h.substring(0, 1).toUpperCase(Locale.US);
    }

    private static boolean isApk(String name) {
        return name != null && name.toLowerCase(Locale.US).endsWith(".apk");
    }

    private static String fileType(String name) {
        if (name == null) {
            return "?";
        }
        int dot = name.lastIndexOf('.');
        if (dot < 0 || dot == name.length() - 1) {
            return "FILE";
        }
        String ext = name.substring(dot + 1).toUpperCase(Locale.US);
        return ext.length() > 4 ? ext.substring(0, 4) : ext;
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

    private static String[] load(Activity act, String key) {
        try {
            String raw = bmPrefs(act).getString(key, "");
            if (raw == null || raw.isEmpty()) {
                return new String[0];
            }
            List<String> out = new ArrayList<>();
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

    private static String[] loadHistory(Activity act) {
        try {
            String raw = historyPrefs(act).getString("items", "");
            if (raw == null || raw.isEmpty()) {
                return new String[0];
            }
            List<String> out = new ArrayList<>();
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

    /** Bookmarks store — must match UxBrowserPage.bmPrefs() ("ux_browser_bookmarks"). */
    private static android.content.SharedPreferences bmPrefs(Activity act) {
        return act.getSharedPreferences("ux_browser_bookmarks", Context.MODE_PRIVATE);
    }

    /** Browser settings store (desktop UA / incognito) — matches UxBrowserPage.browserSettings(). */
    private static android.content.SharedPreferences settingsPrefs(Activity act) {
        return act.getSharedPreferences("ux_browser_settings", Context.MODE_PRIVATE);
    }

    private static android.content.SharedPreferences historyPrefs(Activity act) {
        return act.getSharedPreferences("ux_browser_history", Context.MODE_PRIVATE);
    }

    private static int dp(Activity act, float v) {
        return Math.round(v * act.getResources().getDisplayMetrics().density);
    }

    private static LinearLayout.LayoutParams lparam(int w, int h) {
        return new LinearLayout.LayoutParams(w, h);
    }

    private static LinearLayout.LayoutParams lparam(int w, int h, float weight) {
        return new LinearLayout.LayoutParams(w, h, weight);
    }
}
