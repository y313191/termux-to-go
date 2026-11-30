package com.termux.app.ux;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.StatFs;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.termux.app.TermuxActivity;
import com.termux.app.TermuxService;
import com.termux.shared.termux.shell.command.runner.terminal.TermuxSession;
import com.termux.terminal.TerminalSession;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.nio.charset.Charset;
import java.nio.charset.Charset;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.InterfaceAddress;
import java.net.NetworkInterface;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;

/**
 * GUI front end of the proot rootfs installer (the old {@code getrootfs.sh}).
 *
 * <p>It replaces the terminal questionnaire with: pick a distro, watch the real install log, then
 * jump straight into the container. The heavy lifting still happens in bash (assets/
 * ux-rootfs-install.sh) because proot, tar and wget are already there; this class only writes the
 * script out, streams its output, and turns the {@code @@STAGE}/{@code @@DONE} markers into UI
 * state. Container entry reuses {@link TermuxService#createTermuxSession} exactly like the shell
 * page does, so the container opens as a normal Termux session.
 */
public class UxLinuxActivity extends Activity {

    /** distro, suite, short name, tag line. */
    private static final String[][] DISTROS = {
            {"debian", "bookworm", "Debian 12", "bookworm · 稳定"},
            {"debian", "trixie", "Debian 13", "trixie · 测试"},
            {"alpine", "latest-stable", "Alpine", "latest-stable · 精简"},
    };

    private static final String PREFS = "ux_linux";
    private static final String KEY_SEL = "selected";

    /** VNC listen port; 5901 is display :1, which is what `vncviewer host:5901` expects. */
    private static final int VNC_PORT = 5901;
    /** Desktop size offered to VNC clients: wide enough for a laptop, light enough for proot. */
    private static final String VNC_GEOMETRY = "1280x720";

    private int pageBg;
    private int cardBg;
    private int stroke;
    private int textMain;
    private int textDim;
    private int accent;

    private ScrollView scroll;
    private LinearLayout content;
    private TextView envLine;
    private final TextView[] chips = new TextView[3];
    private TextView stateTitle;
    private TextView statePill;
    private TextView stateSub;
    private TextView primaryBtn;
    private LinearLayout secondaryRow;
    private TextView rebuildBtn;
    private TextView deleteBtn;
    private LinearLayout logCard;
    private TextView stageText;
    private ProgressBar progress;
    private ScrollView logScroll;
    private TextView logText;

    private int selected;
    private String arch = "arm64";
    private String rawArch = "";
    private boolean prootReady;
    private long freeMb;
    private boolean installed;
    private String installedSize = "";

    private Process proc;
    private Thread worker;
    /** True from the moment the install starts until the process exits, unlike {@link #proc},
     *  which is only set once ProcessBuilder returns. */
    private boolean busy;
    private volatile boolean cancelRequested;

    /** True while a proot shell for the selected distro is alive. Only ever set by an explicit
     *  "进入容器" tap: nothing on this page or in the app start-up path launches proot. */
    private volatile boolean containerRunning;
    private boolean containerProbeBusy;
    private TextView stopContainerBtn;

    // ---- remote desktop (XFCE4 + TigerVNC; Termux-native, see assets/ux-desktop.sh)
    private LinearLayout desktopCard;
    private TextView desktopPill;
    private TextView desktopSub;
    private TextView desktopPrimary;
    private TextView desktopCopy;
    private volatile boolean desktopInstalled;
    private volatile boolean desktopRunning;
    /** Install / start / stop of the desktop runs on its own thread so it never blocks the
     *  container buttons above it. */
    private boolean desktopBusy;
    private Process desktopProc;
    private String desktopAddr = "";

    private final Handler ui = new Handler(Looper.getMainLooper());
    private final StringBuilder logBuf = new StringBuilder();
    private int logLines;

    // ------------------------------------------------------------------ lifecycle

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        resolveTheme();
        selected = getSharedPreferences(PREFS, MODE_PRIVATE).getInt(KEY_SEL, 0);
        if (selected < 0 || selected >= DISTROS.length) {
            selected = 0;
        }
        build();
        setContentView(scroll);
        refreshEnvAsync();
        refreshDesktopAsync();
        refreshRunningAsync();
    }

    @Override
    protected void onResume() {
        super.onResume();
        // Coming back from the terminal (or from another app): the container may have been
        // exited with `exit`, so the "运行中" state has to be re-read, never assumed.
        refreshRunningAsync();
    }

    @Override
    public void onBackPressed() {
        if (busy || desktopBusy) {
            new AlertDialog.Builder(this)
                    .setTitle("安装还在进行")
                    .setMessage("现在离开会中断安装，已下载的部分会保留，下次可以继续。")
                    .setPositiveButton("留在页面", null)
                    .setNeutralButton("停止并退出", new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface d, int w) {
                            if (busy) {
                                stopInstall(true);
                            }
                            if (desktopBusy) {
                                stopDesktopWork();
                            }
                            finish();
                        }
                    })
                    .show();
            return;
        }
        super.onBackPressed();
    }

    @Override
    protected void onDestroy() {
        ui.removeCallbacksAndMessages(null);
        super.onDestroy();
    }

    // ------------------------------------------------------------------ build

    private void build() {
        scroll = new ScrollView(this);
        scroll.setBackgroundColor(pageBg);
        scroll.setFillViewport(true);
        scroll.setTag("ux_linux_page");

        content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(16), 0, dp(16), dp(28));
        scroll.addView(content, new ViewGroup.LayoutParams(-1, -2));

        // ---- header
        LinearLayout head = new LinearLayout(this);
        head.setOrientation(LinearLayout.VERTICAL);
        head.setPadding(dp(4), dp(14), dp(4), dp(2));

        LinearLayout titleRow = new LinearLayout(this);
        titleRow.setOrientation(LinearLayout.HORIZONTAL);
        titleRow.setGravity(Gravity.CENTER_VERTICAL);

        ImageView back = new ImageView(this);
        back.setContentDescription("返回");
        int iconId = getResources().getIdentifier("ux_ic_back_circle", "drawable", getPackageName());
        if (iconId != 0) {
            Drawable icon = getResources().getDrawable(iconId);
            if (icon != null) {
                icon = icon.mutate();
                icon.setTint(accent);
                back.setImageDrawable(icon);
            }
        }
        back.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                onBackPressed();
            }
        });
        titleRow.addView(back, new LinearLayout.LayoutParams(dp(26), dp(26)));

        TextView title = new TextView(this);
        title.setText("Linux 容器");
        title.setTextSize(24f);
        title.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        title.setTextColor(textMain);
        title.setPadding(dp(8), 0, 0, 0);
        titleRow.addView(title, new LinearLayout.LayoutParams(-2, -2));
        head.addView(titleRow);

        envLine = new TextView(this);
        envLine.setText("正在检测环境…");
        envLine.setTextSize(12.5f);
        envLine.setTextColor(textDim);
        envLine.setPadding(dp(34), dp(4), 0, 0);
        head.addView(envLine);
        content.addView(head);

        // ---- distro picker
        content.addView(section("选择发行版"));
        LinearLayout chipRow = new LinearLayout(this);
        chipRow.setOrientation(LinearLayout.HORIZONTAL);
        for (int i = 0; i < DISTROS.length; i++) {
            final int index = i;
            TextView chip = new TextView(this);
            chip.setText(DISTROS[i][2] + "\n" + DISTROS[i][3]);
            chip.setTextSize(12.5f);
            chip.setGravity(Gravity.CENTER);
            chip.setLineSpacing(dp(3), 1f);
            chip.setPadding(dp(4), dp(10), dp(4), dp(10));
            chip.setTag("ux_linux_chip_" + i);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (proc != null) {
                        return;
                    }
                    if (selected == index) {
                        return;
                    }
                    selected = index;
                    getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                            .putInt(KEY_SEL, index).apply();
                    // The log belongs to the distro that produced it; showing Alpine's log under
                    // Debian would read as if Debian had already been installed.
                    logLines = 0;
                    logBuf.setLength(0);
                    if (logText != null) {
                        logText.setText("");
                    }
                    desktopInstalled = false;
                    desktopRunning = false;
                    desktopAddr = "";
                    containerRunning = false;
                    refreshChips();
                    refreshState();
                    refreshEnvAsync();
                    refreshDesktopAsync();
                    refreshRunningAsync();
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, -2, 1f);
            if (i > 0) {
                lp.leftMargin = dp(8);
            }
            chipRow.addView(chip, lp);
            chips[i] = chip;
        }
        content.addView(chipRow);

        // ---- state card
        content.addView(section("状态"));
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(14), dp(14), dp(14));
        card.setTag("ux_linux_state_card");

        LinearLayout stateRow = new LinearLayout(this);
        stateRow.setOrientation(LinearLayout.HORIZONTAL);
        stateRow.setGravity(Gravity.CENTER_VERTICAL);
        card.addView(stateRow);

        stateTitle = new TextView(this);
        stateTitle.setTextSize(15.5f);
        stateTitle.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        stateTitle.setTextColor(textMain);
        stateTitle.setSingleLine(true);
        stateRow.addView(stateTitle, new LinearLayout.LayoutParams(0, -2, 1f));

        statePill = new TextView(this);
        statePill.setTextSize(11f);
        statePill.setGravity(Gravity.CENTER);
        statePill.setPadding(dp(9), dp(4), dp(9), dp(4));
        stateRow.addView(statePill);

        stateSub = new TextView(this);
        stateSub.setTextSize(12f);
        stateSub.setTextColor(textDim);
        stateSub.setLineSpacing(0, 1.15f);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(-1, -2);
        subLp.topMargin = dp(6);
        card.addView(stateSub, subLp);

        primaryBtn = new TextView(this);
        primaryBtn.setTextSize(14f);
        primaryBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        primaryBtn.setGravity(Gravity.CENTER);
        primaryBtn.setPadding(0, dp(12), 0, dp(12));
        primaryBtn.setTag("ux_linux_primary");
        primaryBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                onPrimary();
            }
        });
        LinearLayout.LayoutParams primaryLp = new LinearLayout.LayoutParams(-1, -2);
        primaryLp.topMargin = dp(12);
        card.addView(primaryBtn, primaryLp);

        stopContainerBtn = ghostButton("停止容器");
        stopContainerBtn.setTextColor(0xFFE5484D);
        stopContainerBtn.setTag("ux_linux_stop_container");
        stopContainerBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                stopContainer();
            }
        });
        LinearLayout.LayoutParams stopLp = new LinearLayout.LayoutParams(-1, -2);
        stopLp.topMargin = dp(8);
        card.addView(stopContainerBtn, stopLp);

        secondaryRow = new LinearLayout(this);
        secondaryRow.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams secLp = new LinearLayout.LayoutParams(-1, -2);
        secLp.topMargin = dp(8);
        card.addView(secondaryRow, secLp);

        rebuildBtn = ghostButton("重新安装");
        rebuildBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                confirmRebuild();
            }
        });
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(0, -2, 1f);
        rlp.rightMargin = dp(8);
        secondaryRow.addView(rebuildBtn, rlp);

        deleteBtn = ghostButton("删除");
        deleteBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                confirmDelete();
            }
        });
        secondaryRow.addView(deleteBtn, new LinearLayout.LayoutParams(0, -2, 1f));

        content.addView(card);

        // ---- remote desktop card (XFCE4 + TigerVNC, Termux packages)
        content.addView(section("远程桌面"));
        desktopCard = new LinearLayout(this);
        desktopCard.setOrientation(LinearLayout.VERTICAL);
        desktopCard.setBackground(round(cardBg, 16, stroke));
        desktopCard.setPadding(dp(14), dp(14), dp(14), dp(14));
        desktopCard.setTag("ux_linux_desktop_card");
        desktopCard.setVisibility(View.GONE);

        LinearLayout deskHead = new LinearLayout(this);
        deskHead.setOrientation(LinearLayout.HORIZONTAL);
        deskHead.setGravity(Gravity.CENTER_VERTICAL);
        desktopCard.addView(deskHead);

        TextView deskTitle = new TextView(this);
        deskTitle.setText("XFCE4 + VNC");
        deskTitle.setTextSize(15.5f);
        deskTitle.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        deskTitle.setTextColor(textMain);
        deskTitle.setSingleLine(true);
        deskHead.addView(deskTitle, new LinearLayout.LayoutParams(0, -2, 1f));

        desktopPill = new TextView(this);
        desktopPill.setTextSize(11f);
        desktopPill.setGravity(Gravity.CENTER);
        desktopPill.setPadding(dp(9), dp(4), dp(9), dp(4));
        deskHead.addView(desktopPill);

        desktopSub = new TextView(this);
        desktopSub.setTextSize(12f);
        desktopSub.setTextColor(textDim);
        desktopSub.setLineSpacing(0, 1.15f);
        LinearLayout.LayoutParams deskSubLp = new LinearLayout.LayoutParams(-1, -2);
        deskSubLp.topMargin = dp(6);
        desktopCard.addView(desktopSub, deskSubLp);

        desktopPrimary = new TextView(this);
        desktopPrimary.setTextSize(14f);
        desktopPrimary.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        desktopPrimary.setGravity(Gravity.CENTER);
        desktopPrimary.setPadding(0, dp(12), 0, dp(12));
        desktopPrimary.setTag("ux_linux_desktop_primary");
        desktopPrimary.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                onDesktopPrimary();
            }
        });
        LinearLayout.LayoutParams deskPrimLp = new LinearLayout.LayoutParams(-1, -2);
        deskPrimLp.topMargin = dp(12);
        desktopCard.addView(desktopPrimary, deskPrimLp);

        desktopCopy = ghostButton("复制连接地址");
        desktopCopy.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                copyDesktopAddr();
            }
        });
        LinearLayout.LayoutParams deskCopyLp = new LinearLayout.LayoutParams(-1, -2);
        deskCopyLp.topMargin = dp(8);
        desktopCard.addView(desktopCopy, deskCopyLp);

        content.addView(desktopCard);

        // ---- log card
        logCard = new LinearLayout(this);
        logCard.setOrientation(LinearLayout.VERTICAL);
        logCard.setBackground(round(cardBg, 16, stroke));
        logCard.setPadding(dp(14), dp(12), dp(14), dp(12));
        logCard.setVisibility(View.GONE);
        logCard.setTag("ux_linux_log_card");

        LinearLayout logHead = new LinearLayout(this);
        logHead.setOrientation(LinearLayout.HORIZONTAL);
        logHead.setGravity(Gravity.CENTER_VERTICAL);
        logCard.addView(logHead);

        TextView logTitle = new TextView(this);
        logTitle.setText("安装日志");
        logTitle.setTextSize(13f);
        logTitle.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        logTitle.setTextColor(textMain);
        logHead.addView(logTitle, new LinearLayout.LayoutParams(0, -2, 1f));

        stageText = new TextView(this);
        stageText.setTextSize(11.5f);
        stageText.setTextColor(accent);
        stageText.setSingleLine(true);
        stageText.setEllipsize(android.text.TextUtils.TruncateAt.END);
        logHead.addView(stageText);

        progress = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        progress.setIndeterminate(true);
        progress.setMax(100);
        LinearLayout.LayoutParams pLp = new LinearLayout.LayoutParams(-1, dp(3));
        pLp.topMargin = dp(10);
        logCard.addView(progress, pLp);

        logScroll = new ScrollView(this);
        logScroll.setBackground(round(withAlpha(textDim, 0x0F), 10, 0));
        logScroll.setPadding(dp(8), dp(8), dp(8), dp(8));
        LinearLayout.LayoutParams lsLp = new LinearLayout.LayoutParams(-1, dp(190));
        lsLp.topMargin = dp(10);
        logCard.addView(logScroll, lsLp);

        logText = new TextView(this);
        logText.setTextSize(10f);
        logText.setTextColor(textDim);
        logText.setTypeface(Typeface.MONOSPACE);
        logText.setLineSpacing(dp(2), 1f);
        logText.setTextIsSelectable(true);
        logScroll.addView(logText, new ViewGroup.LayoutParams(-1, -2));

        LinearLayout.LayoutParams logLp = new LinearLayout.LayoutParams(-1, -2);
        logLp.topMargin = dp(14);
        content.addView(logCard, logLp);

        refreshChips();
    }

    private void refreshChips() {
        for (int i = 0; i < chips.length; i++) {
            if (chips[i] == null) {
                continue;
            }
            boolean on = i == selected;
            chips[i].setBackground(round(on ? withAlpha(accent, 0x1F) : cardBg, 14,
                    on ? withAlpha(accent, 0x66) : stroke));
            chips[i].setTextColor(on ? accent : textDim);
            chips[i].setTypeface(Typeface.create("sans-serif-medium",
                    on ? Typeface.BOLD : Typeface.NORMAL));
        }
    }

    // ------------------------------------------------------------------ state

    private String distro() {
        return DISTROS[selected][0];
    }

    private String suite() {
        return DISTROS[selected][1];
    }

    private String label() {
        return DISTROS[selected][2];
    }

    private String rootfsPath() {
        return home() + "/.suroot/" + distro() + "-" + suite() + "-" + arch;
    }

    private File rootfsDir() {
        return new File(rootfsPath());
    }

    /** start-&lt;distro&gt;.sh lives inside the rootfs; its absence means the install half-finished. */
    private File startScript() {
        return new File(rootfsDir(), "start-" + distro() + ".sh");
    }

    private void refreshEnvAsync() {
        final String path = rootfsPath();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final String raw = execForOutput("uname -m").trim();
                final String mapped = mapArch(raw);
                final boolean proot = new File(prefix() + "/bin/proot").exists();
                final long free = freeMb();
                final File dir = new File(path);
                final boolean has = hasRootfs(dir);
                String size = "";
                if (has) {
                    size = duSize(path);
                }
                final String finalSize = size;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        rawArch = raw;
                        arch = mapped;
                        prootReady = proot;
                        freeMb = free;
                        installed = has;
                        installedSize = finalSize;
                        refreshState();
                    }
                });
            }
        }, "ux-linux-env").start();
    }

    private void refreshState() {
        if (envLine != null) {
            envLine.setText(arch + (prootReady ? " · proot 就绪" : " · proot 待安装")
                    + " · 剩余 " + formatMb(freeMb));
            // Missing proot is not an error: the installer pulls it in with pkg.
            envLine.setTextColor(prootReady ? textDim : 0xFFB45309);
        }
        if (stateTitle != null) {
            stateTitle.setText(label());
        }
        // A rootfs that extracted but never got configured (interrupted install) is not usable:
        // report it honestly instead of offering an "enter" that would just fail.
        final boolean ready = installed && startScript().exists();
        if (statePill != null) {
            final String pill;
            final int pillColor;
            if (busy) {
                pill = "安装中";
                pillColor = accent;
            } else if (containerRunning) {
                pill = "运行中";
                pillColor = 0xFF2FA84F;
            } else if (ready) {
                pill = "已安装";
                pillColor = 0xFF8A94A6;
            } else if (installed) {
                pill = "待修复";
                pillColor = 0xFF8A94A6;
            } else {
                pill = "未安装";
                pillColor = 0xFF8A94A6;
            }
            statePill.setText(pill);
            statePill.setTextColor(busy ? 0xFF8A94A6 : (containerRunning ? 0xFF2FA84F
                    : (ready ? 0xFF2FA84F : 0xFF8A94A6)));
            statePill.setBackground(round(withAlpha(pillColor, 0x1A), 9, 0));
        }
        if (stateSub != null) {
            if (busy) {
                stateSub.setText("正在安装 " + label() + "，完成后可直接进入容器。");
            } else if (containerRunning) {
                stateSub.setText("容器正在运行 · 在终端输入 exit 退出，或点下面的「停止容器」");
            } else if (ready) {
                stateSub.setText("占用 " + (installedSize.isEmpty() ? "—" : installedSize)
                        + " · 未运行\n只有点「进入容器」才会启动 proot，不会随 App 自动启动");
            } else if (installed) {
                stateSub.setText("占用 " + (installedSize.isEmpty() ? "—" : installedSize)
                        + " · 上次安装没走完，缺少启动脚本\n点「修复安装」补完配置（不重新下载）");
            } else {
                stateSub.setText("将下载 " + label() + " (" + arch + ") 到\n"
                        + rootfsPath().replace(home(), "~") + "\n首次安装需要下载约 "
                        + (distro().equals("alpine") ? "3–5 MB" : "150–220 MB") + "。");
            }
        }
        if (primaryBtn != null) {
            if (busy) {
                primaryBtn.setText("取消安装");
                primaryBtn.setBackground(round(withAlpha(0xFFE5484D, 0x14), 12,
                        withAlpha(0xFFE5484D, 0x4D)));
                primaryBtn.setTextColor(0xFFE5484D);
            } else if (ready) {
                primaryBtn.setText("进入容器");
                primaryBtn.setBackground(round(accent, 12, 0));
                primaryBtn.setTextColor(Color.WHITE);
            } else if (installed) {
                primaryBtn.setText("修复安装");
                primaryBtn.setBackground(round(accent, 12, 0));
                primaryBtn.setTextColor(Color.WHITE);
            } else {
                primaryBtn.setText("开始安装");
                primaryBtn.setBackground(round(accent, 12, 0));
                primaryBtn.setTextColor(Color.WHITE);
            }
        }
        if (secondaryRow != null) {
            secondaryRow.setVisibility(installed && !busy ? View.VISIBLE : View.GONE);
        }
        if (stopContainerBtn != null) {
            stopContainerBtn.setVisibility(containerRunning && !busy ? View.VISIBLE : View.GONE);
        }
        if (logCard != null) {
            logCard.setVisibility(busy || logLines > 0 ? View.VISIBLE : View.GONE);
        }
        if (progress != null) {
            progress.setVisibility(busy ? View.VISIBLE : View.GONE);
        }
        refreshDesktopUi();
    }

    // ------------------------------------------------------------------ container runtime state

    /** Re-reads whether a proot for the selected distro is alive; cheap enough for onResume. */
    private void refreshRunningAsync() {
        if (containerProbeBusy || busy) {
            return;
        }
        containerProbeBusy = true;
        final String rootfs = rootfsPath();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final boolean running = hasRootfs(new File(rootfs)) && !pidsInRootfs(rootfs).isEmpty();
                android.util.Log.i("UxLinux", "container running=" + running + " rootfs=" + rootfs);
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        containerProbeBusy = false;
                        if (running != containerRunning) {
                            containerRunning = running;
                            refreshState();
                        }
                    }
                });
            }
        }, "ux-linux-running").start();
    }

    /**
     * PIDs that belong to {@code rootfs}. proot does not chroot, so a guest process keeps the
     * real host path in /proc/&lt;pid&gt;/exe; proot itself is matched through its command line,
     * which names the rootfs it serves. Nothing else on the device lives under that directory.
     */
    static java.util.ArrayList<Integer> pidsInRootfs(String rootfs) {
        final java.util.ArrayList<Integer> out = new java.util.ArrayList<>();
        // The app process sees $HOME as /data/user/0/... while the shell inside a Termux session
        // is handed /data/data/... for the same directory; /data/user/0 is a bind mount, so even
        // getCanonicalPath() keeps the spelling it was given. Match both spellings.
        final java.util.ArrayList<String> bases = new java.util.ArrayList<>(3);
        final String base = rootfs.endsWith("/") ? rootfs.substring(0, rootfs.length() - 1) : rootfs;
        addIfAbsent(bases, base);
        try {
            addIfAbsent(bases, new File(base).getCanonicalPath());
        } catch (Throwable ignored) {
        }
        if (base.startsWith("/data/user/0/")) {
            addIfAbsent(bases, "/data/data/" + base.substring("/data/user/0/".length()));
        } else if (base.startsWith("/data/data/")) {
            addIfAbsent(bases, "/data/user/0/" + base.substring("/data/data/".length()));
        }
        // proot execs a copy of the guest binary from its temp dir, so those processes are only
        // recognisable by the per-container temp directory (see writeEnterWrapper/isolateProotTmp).
        final int slash = base.lastIndexOf('/');
        final String name = slash > 0 ? base.substring(slash + 1) : base;
        final java.util.ArrayList<String> tmpBases = new java.util.ArrayList<>(2);
        for (String b : bases) {
            final int at = b.lastIndexOf('/');
            if (at > 0) {
                addIfAbsent(tmpBases, b.substring(0, at) + "/tmp/" + name);
            }
        }

        final int self = android.os.Process.myPid();
        final String[] names = new File("/proc").list();
        if (names == null) {
            return out;
        }
        for (String n : names) {
            if (n.isEmpty() || !Character.isDigit(n.charAt(0))) {
                continue;
            }
            int pid;
            try {
                pid = Integer.parseInt(n);
            } catch (Throwable t) {
                continue;
            }
            if (pid == self) {
                continue;
            }
            try {
                String exe = new File("/proc/" + n + "/exe").getCanonicalPath();
                if (startsWithAny(exe, bases) || startsWithAny(exe, tmpBases)) {
                    out.add(pid);
                    continue;
                }
            } catch (Throwable ignored) {
            }
            try {
                String cmd = readProcCmdline(pid);
                for (String b : bases) {
                    if (cmd.contains(b)) {
                        out.add(pid);
                        break;
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        return out;
    }

    private static void addIfAbsent(java.util.ArrayList<String> list, String value) {
        if (value != null && !value.isEmpty() && !list.contains(value)) {
            list.add(value);
        }
    }

    private static boolean startsWithAny(String path, java.util.ArrayList<String> bases) {
        for (String b : bases) {
            if (path.startsWith(b + "/")) {
                return true;
            }
        }
        return false;
    }

    private static String readProcCmdline(int pid) {
        final StringBuilder sb = new StringBuilder(128);
        InputStream in = null;
        try {
            in = new FileInputStream("/proc/" + pid + "/cmdline");
            byte[] buf = new byte[512];
            int n;
            while ((n = in.read(buf)) > 0) {
                for (int i = 0; i < n; i++) {
                    sb.append(buf[i] == 0 ? ' ' : (char) buf[i]);
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Throwable ignored) {
                }
            }
        }
        return sb.toString();
    }

    /** Ends the container from the page: the same sweep the `exit` path runs, without the shell. */
    private void stopContainer() {
        if (!containerRunning) {
            toast("容器没有在运行");
            return;
        }
        new AlertDialog.Builder(this)
                .setTitle("停止 " + label() + "？")
                .setMessage("容器里没保存的工作会丢失，rootfs 和已装软件都保留。")
                .setPositiveButton("停止", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        doStopContainer();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void doStopContainer() {
        final String rootfs = rootfsPath();
        new Thread(new Runnable() {
            @Override
            public void run() {
                java.util.ArrayList<Integer> pids = pidsInRootfs(rootfs);
                for (int round = 0; round < 12 && !pids.isEmpty(); round++) {
                    for (Integer pid : pids) {
                        signalProcess("-TERM", pid);
                    }
                    try {
                        Thread.sleep(300);
                    } catch (InterruptedException ignored) {
                        break;
                    }
                    pids = pidsInRootfs(rootfs);
                }
                for (Integer pid : pidsInRootfs(rootfs)) {
                    signalProcess("-KILL", pid);
                }
                final boolean left = !pidsInRootfs(rootfs).isEmpty();
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        containerRunning = left;
                        toast(left ? "还有进程没退出，请再点一次「停止容器」" : "容器已停止");
                        refreshState();
                    }
                });
            }
        }, "ux-linux-stop").start();
    }

    private static void signalProcess(String sig, int pid) {
        try {
            new ProcessBuilder("/system/bin/kill", sig, String.valueOf(pid)).start().waitFor();
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------------ actions

    private void onPrimary() {
        if (busy) {
            stopInstall(false);
            return;
        }
        if (installed) {
            if (!startScript().exists()) {
                // Half-finished install: the rootfs is there but start-<distro>.sh was never
                // written. Re-run the script in config-only mode instead of re-downloading.
                startInstall(false, true);
                return;
            }
            if (containerRunning) {
                // One proot per distro keeps `exit` / 「停止容器」 unambiguous: a second entry
                // would silently start a second container the user then cannot see.
                toast(label() + " 已经在运行：在终端输入 exit，或点「停止容器」");
                return;
            }
            if (!enterContainer(this, distro(), suite(), arch)) {
                toast("先在终端页新建一个会话，再进入容器");
            }
            return;
        }
        startInstall(false, false);
    }

    private void confirmRebuild() {
        new AlertDialog.Builder(this)
                .setTitle("重新安装 " + label() + "？")
                .setMessage("会删除现有 rootfs 并重新下载解压。容器里的改动会全部丢失。")
                .setPositiveButton("重新安装", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        startInstall(true, false);
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void confirmDelete() {
        new AlertDialog.Builder(this)
                .setTitle("删除 " + label() + "？")
                .setMessage("只删除这个发行版的 rootfs（" + rootfsPath().replace(home(), "~")
                        + "），其他发行版不受影响。")
                .setPositiveButton("删除", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        deleteRootfs();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void deleteRootfs() {
        final File dir = rootfsDir();
        new Thread(new Runnable() {
            @Override
            public void run() {
                // Deleting a rootfs out from under a running proot wedges both sides; end the
                // container first, exactly like the stop button does.
                for (Integer pid : pidsInRootfs(dir.getAbsolutePath())) {
                    signalProcess("-KILL", pid);
                }
                deleteTree(dir);
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        installed = false;
                        installedSize = "";
                        desktopInstalled = false;
                        desktopRunning = false;
                        desktopAddr = "";
                        containerRunning = false;
                        logLines = 0;
                        logBuf.setLength(0);
                        if (logText != null) {
                            logText.setText("");
                        }
                        refreshState();
                        toast("已删除");
                    }
                });
            }
        }, "ux-linux-rm").start();
    }

    private void startInstall(final boolean force, final boolean configOnly) {
        ensureProot(this);
        final String d = distro();
        final String s = suite();
        installed = false;
        desktopInstalled = false;
        desktopRunning = false;
        desktopAddr = "";
        logLines = 0;
        logBuf.setLength(0);
        if (logText != null) {
            logText.setText("");
        }
        if (stageText != null) {
            stageText.setText("准备中…");
        }
        if (logCard != null) {
            logCard.setVisibility(View.VISIBLE);
        }
        proc = null;
        cancelRequested = false;
        busy = true;
        final Object lock = new Object();

        worker = new Thread(new Runnable() {
            @Override
            public void run() {
                int exit = -1;
                try {
                    File script = unpackInstaller();
                    String bash = prefix() + "/bin/bash";
                    List<String> cmd = new ArrayList<String>();
                    // setsid puts bash and everything it spawns into its own process group, so a
                    // cancel can take down the whole tree (bash -> proot -> tar). Without it the
                    // grandchildren were orphaned and kept extracting in the background.
                    cmd.add("/system/bin/setsid");
                    cmd.add(bash);
                    cmd.add(script.getAbsolutePath());
                    cmd.add("--distro");
                    cmd.add(d);
                    cmd.add("--suite");
                    cmd.add(s);
                    if (configOnly) {
                        // Reuse the extracted rootfs; only re-run DNS / mirror / start-script.
                        cmd.add("--config-only");
                    } else if (force) {
                        cmd.add("--force");
                    }
                    ProcessBuilder pb = new ProcessBuilder(cmd);
                    pb.directory(new File(home()));
                    pb.redirectErrorStream(true);
                    Process p = pb.start();
                    synchronized (lock) {
                        if (cancelRequested) {
                            p.destroy();
                        }
                        proc = p;
                    }
                    BufferedReader br = new BufferedReader(
                            new InputStreamReader(p.getInputStream()), 4096);
                    String line;
                    while ((line = br.readLine()) != null) {
                        handleLine(line);
                    }
                    exit = p.waitFor();
                } catch (final Throwable t) {
                    appendLog("! " + t.getClass().getSimpleName() + ": " + t.getMessage());
                } finally {
                    final int code = exit;
                    ui.post(new Runnable() {
                        @Override
                        public void run() {
                            onInstallFinished(code);
                        }
                    });
                }
            }
        }, "ux-linux-install");
        worker.start();
        refreshState();
        // Bring the log into view: on a phone the card sits below the fold and the user would
        // otherwise stare at a static state card while the install runs.
        if (scroll != null && logCard != null) {
            scroll.post(new Runnable() {
                @Override
                public void run() {
                    scroll.smoothScrollTo(0, Math.max(0, logCard.getTop() - dp(8)));
                }
            });
        }
    }

    private void stopInstall(final boolean silent) {
        cancelRequested = true;
        Process p = proc;
        if (p != null) {
            killTree(p, "install.pid");
        }
        if (!silent) {
            appendLog("已请求取消，等待进程退出…");
        }
    }

    /**
     * Kills the whole install process tree (bash -> wget/tar).
     *
     * <p>The script records its own pid in {@code .suroot/install.pid}; that pid is the session
     * leader created by {@code setsid}, so {@code kill -PID} reaches its children. Killing the
     * {@link Process} from here is not enough — it only covers the setsid wrapper, and the
     * grandchildren get reparented to init and keep downloading.
     */
    private void killTree(Process p, String pidFileName) {
        try {
            int pid = pidFileName == null ? 0 : readPidFile(pidFileName);
            if (pid <= 0) {
                java.lang.reflect.Method pidMethod = Process.class.getMethod("pid");
                Object pidObj = pidMethod.invoke(p);
                pid = pidObj instanceof Integer ? (Integer) pidObj : -1;
            }
            if (pid > 0) {
                new ProcessBuilder("/system/bin/kill", "-TERM", "-" + pid).start().waitFor();
                Thread.sleep(400);
                new ProcessBuilder("/system/bin/kill", "-KILL", "-" + pid).start().waitFor();
                return;
            }
        } catch (Throwable ignored) {
        }
        try {
            p.destroy();
        } catch (Throwable ignored) {
        }
    }

    /**
     * Removes the half-extracted rootfs left behind by a cancel, so a 150 MB Debian partial does
     * not silently eat storage. A complete rootfs (repair cancelled after configuring) is kept.
     */
    private void dropPartialRootfs() {
        final File dir = rootfsDir();
        if (hasRootfs(dir)) {
            return;
        }
        new Thread(new Runnable() {
            @Override
            public void run() {
                deleteTree(dir);
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        installedSize = "";
                        refreshState();
                    }
                });
            }
        }, "ux-linux-cleanup").start();
    }

    /** Pid written by the install script; 0 when it is not running or the file is gone. */
    private int readPidFile(String name) {
        try {
            File f = new File(home() + "/.suroot/" + name);
            if (!f.isFile()) {
                return 0;
            }
            BufferedReader br = new BufferedReader(new java.io.FileReader(f));
            String line = br.readLine();
            br.close();
            return line == null ? 0 : Integer.parseInt(line.trim());
        } catch (Throwable t) {
            return 0;
        }
    }

    private void onInstallFinished(int exitCode) {
        proc = null;
        busy = false;
        if (progress != null) {
            progress.setVisibility(View.GONE);
        }
        if (cancelRequested) {
            if (stageText != null) {
                stageText.setText("已取消");
                stageText.setTextColor(0xFFE5484D);
            }
            appendLog("安装已取消。");
            dropPartialRootfs();
            refreshEnvAsync();
            return;
        }
        if (exitCode == 0 && hasRootfs(rootfsDir()) && startScript().exists()) {
            if (stageText != null) {
                stageText.setText("完成");
                stageText.setTextColor(0xFF2FA84F);
            }
            appendLog("✔ " + label() + " 安装完成，可以进入容器了。");
            installed = true;
            refreshEnvAsync();
            refreshState();
            refreshDesktopAsync();
            return;
        }
        if (stageText != null) {
            stageText.setText("失败");
            stageText.setTextColor(0xFFE5484D);
        }
        appendLog("✘ 安装结束（退出码 " + exitCode + "），请查看上面的日志。");
        refreshEnvAsync();
    }

    // ------------------------------------------------------------------ remote desktop

    /**
     * Paints the XFCE4/VNC card from the current flags. Kept separate from
     * {@link #refreshDesktopAsync()} so ordinary state refreshes never spawn a process.
     */
    private void refreshDesktopUi() {
        if (desktopCard == null) {
            return;
        }
        desktopCard.setVisibility(busy ? View.GONE : View.VISIBLE);
        if (desktopAddr.isEmpty()) {
            desktopAddr = localIp() + ":" + VNC_PORT;
        }
        if (desktopPill != null) {
            if (desktopBusy && !desktopInstalled) {
                desktopPill.setText("安装中");
                desktopPill.setTextColor(accent);
                desktopPill.setBackground(round(withAlpha(accent, 0x1A), 9, 0));
            } else if (desktopRunning) {
                desktopPill.setText("运行中");
                desktopPill.setTextColor(0xFF2FA84F);
                desktopPill.setBackground(round(withAlpha(0xFF2FA84F, 0x1A), 9, 0));
            } else if (desktopInstalled) {
                desktopPill.setText("已安装");
                desktopPill.setTextColor(textDim);
                desktopPill.setBackground(round(withAlpha(textDim, 0x14), 9, 0));
            } else {
                desktopPill.setText("未安装");
                desktopPill.setTextColor(textDim);
                desktopPill.setBackground(round(withAlpha(textDim, 0x14), 9, 0));
            }
        }
        if (desktopSub != null) {
            if (desktopBusy && !desktopInstalled) {
                desktopSub.setText("正在通过 Termux 包管理器安装，进度见下方日志。\n"
                        + "首次安装会下载约 250 MB，建议接 Wi-Fi。");
            } else if (!desktopInstalled) {
                desktopSub.setText("装 XFCE4 桌面 + TigerVNC 服务，之后用电脑/手机的 VNC 客户端连进来。\n"
                        + "桌面跑在 Termux 侧：Android 禁止应用建硬链接、也挡住了容器里的 dbus，"
                        + "所以在 proot 里 apt/apk 装不了 XFCE。");
            } else if (desktopRunning) {
                desktopSub.setText("VNC 客户端里输入 " + desktopAddr + " 连接\n"
                        + "分辨率 " + VNC_GEOMETRY + " · 无密码，仅限同一局域网");
            } else {
                desktopSub.setText("已安装 · 端口 " + VNC_PORT + " · 分辨率 " + VNC_GEOMETRY + "\n"
                        + "启动后即可用 VNC 客户端连接 " + desktopAddr);
            }
        }
        if (desktopPrimary != null) {
            if (desktopBusy) {
                desktopPrimary.setText(desktopInstalled ? "处理中…" : "取消安装");
                desktopPrimary.setBackground(round(withAlpha(0xFFE5484D, 0x14), 12,
                        withAlpha(0xFFE5484D, 0x4D)));
                desktopPrimary.setTextColor(0xFFE5484D);
            } else if (!desktopInstalled) {
                desktopPrimary.setText("安装 XFCE4 + VNC");
                desktopPrimary.setBackground(round(accent, 12, 0));
                desktopPrimary.setTextColor(Color.WHITE);
            } else if (desktopRunning) {
                desktopPrimary.setText("停止 VNC 服务");
                desktopPrimary.setBackground(round(withAlpha(0xFFE5484D, 0x14), 12,
                        withAlpha(0xFFE5484D, 0x4D)));
                desktopPrimary.setTextColor(0xFFE5484D);
            } else {
                desktopPrimary.setText("启动 VNC 服务");
                desktopPrimary.setBackground(round(accent, 12, 0));
                desktopPrimary.setTextColor(Color.WHITE);
            }
        }
        if (desktopCopy != null) {
            desktopCopy.setVisibility(desktopInstalled && desktopRunning ? View.VISIBLE : View.GONE);
        }
    }

    /** Xvnc + startxfce4 are Termux packages, so the check is on the prefix, not a rootfs. */
    private boolean desktopPackagesReady() {
        final File bin = new File(prefix(), "bin");
        return new File(bin, "Xvnc").exists() && new File(bin, "startxfce4").exists();
    }

    /** Asks the script whether the service is up (and lets it regenerate the serve wrapper). */
    private void refreshDesktopAsync() {
        new Thread(new Runnable() {
            @Override
            public void run() {
                final boolean pkgs = desktopPackagesReady();
                boolean running = false;
                try {
                    running = runDesktopQuiet();
                } catch (Throwable ignored) {
                }
                final boolean run = running;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        desktopInstalled = pkgs;
                        desktopRunning = run;
                        desktopAddr = localIp() + ":" + VNC_PORT;
                        refreshDesktopUi();
                    }
                });
            }
        }, "ux-desktop-probe").start();
    }

    /** Runs {@code --action status}; output is swallowed so probes never spam the log card. */
    private boolean runDesktopQuiet() throws Exception {
        Process p = buildDesktopProcess("status");
        BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream()), 2048);
        boolean running = false;
        String line;
        while ((line = br.readLine()) != null) {
            if (line.contains("running=1")) {
                running = true;
            }
        }
        p.waitFor();
        return running;
    }

    private Process buildDesktopProcess(String action) throws Exception {
        File script = unpackAsset("ux-desktop.sh", ".ux-desktop.sh");
        List<String> cmd = new ArrayList<String>();
        // setsid: install spawns apt/dpkg; giving it a private process group lets a cancel take
        // the whole tree down instead of leaving dpkg running in the background.
        cmd.add("/system/bin/setsid");
        cmd.add(prefix() + "/bin/bash");
        cmd.add(script.getAbsolutePath());
        cmd.add("--action");
        cmd.add(action);
        cmd.add("--port");
        cmd.add(String.valueOf(VNC_PORT));
        cmd.add("--geometry");
        cmd.add(VNC_GEOMETRY);
        ProcessBuilder pb = new ProcessBuilder(cmd);
        pb.directory(new File(home()));
        pb.redirectErrorStream(true);
        return pb.start();
    }

    private int runDesktop(String action) throws Exception {
        Process p = buildDesktopProcess(action);
        desktopProc = p;
        try {
            BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream()), 4096);
            String line;
            while ((line = br.readLine()) != null) {
                handleDesktopLine(line);
            }
            return p.waitFor();
        } finally {
            desktopProc = null;
        }
    }

    private void handleDesktopLine(String line) {
        if (line.startsWith("@@INFO:")) {
            final String kv = line.substring(7).trim();
            if (kv.equals("running=1")) {
                desktopRunning = true;
            } else if (kv.equals("running=0")) {
                desktopRunning = false;
            } else if (kv.equals("xvnc=1")) {
                desktopInstalled = true;
            } else if (kv.equals("xvnc=0")) {
                desktopInstalled = false;
            }
            return;
        }
        handleLine(line);
    }

    private void onDesktopPrimary() {
        if (desktopBusy) {
            stopDesktopWork();
            return;
        }
        if (!desktopInstalled) {
            startDesktopInstall();
            return;
        }
        if (desktopRunning) {
            runDesktopToggle("stop");
        } else {
            startDesktopServe();
        }
    }

    private void startDesktopInstall() {
        desktopBusy = true;
        logLines = 0;
        logBuf.setLength(0);
        if (logText != null) {
            logText.setText("");
        }
        if (logCard != null) {
            logCard.setVisibility(View.VISIBLE);
        }
        if (stageText != null) {
            stageText.setText("准备安装桌面…");
            stageText.setTextColor(accent);
        }
        if (progress != null) {
            progress.setVisibility(View.VISIBLE);
        }
        refreshDesktopUi();
        new Thread(new Runnable() {
            @Override
            public void run() {
                int code = -1;
                try {
                    code = runDesktop("install");
                } catch (final Throwable t) {
                    appendLog("! " + t.getClass().getSimpleName() + ": " + t.getMessage());
                }
                final int c = code;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        desktopBusy = false;
                        if (progress != null) {
                            progress.setVisibility(View.GONE);
                        }
                        if (c == 0) {
                            desktopInstalled = true;
                            if (stageText != null) {
                                stageText.setText("完成");
                                stageText.setTextColor(0xFF2FA84F);
                            }
                            appendLog("✔ 远程桌面已就绪，点「启动 VNC 服务」即可连接。");
                        } else {
                            if (stageText != null) {
                                stageText.setText("失败");
                                stageText.setTextColor(0xFFE5484D);
                            }
                            appendLog("✘ 桌面安装结束（退出码 " + c + "），查看上面的日志。");
                        }
                        refreshDesktopUi();
                        refreshDesktopAsync();
                    }
                });
            }
        }, "ux-desktop-install").start();
    }

    /**
     * Starts Xvnc + XFCE as a Termux session when possible.
     *
     * <p>Why a session and not a bare child process: {@link TermuxService} holds a foreground
     * notification while sessions exist, so the desktop is not frozen/killed once the app goes to
     * the background — which is exactly the state it must survive in while the user works from
     * another machine.
     */
    private void startDesktopServe() {
        desktopBusy = true;
        if (logCard != null) {
            logCard.setVisibility(View.VISIBLE);
        }
        if (stageText != null) {
            stageText.setText("启动桌面…");
            stageText.setTextColor(accent);
        }
        if (progress != null) {
            progress.setVisibility(View.VISIBLE);
        }
        refreshDesktopUi();
        new Thread(new Runnable() {
            @Override
            public void run() {
                boolean ok = false;
                try {
                    // The script rewrites desktop-serve.sh on every status call, so this also
                    // covers an install that happened in an older app version.
                    runDesktopQuiet();
                    File serve = new File(home(), ".suroot/desktop-serve.sh");
                    // 桌面必须长期后台运行，不能绑在 Termux 终端会话上（会话会被切走/回收，
                    // 连带的进程组也会被杀）。用 setsid 起独立进程，pid 由 serve 脚本自己落盘，
                    // 之后由 --action stop 按 pid 文件 + pkill 兜底清理。
                    ProcessBuilder pb = new ProcessBuilder("/system/bin/setsid",
                            prefix() + "/bin/bash", serve.getAbsolutePath());
                    pb.directory(new File(home()));
                    pb.redirectErrorStream(true);
                    pb.start();
                    for (int i = 0; i < 30; i++) {
                        Thread.sleep(500L);
                        try {
                            if (runDesktopQuiet()) {
                                ok = true;
                                break;
                            }
                        } catch (Throwable ignored) {
                        }
                    }
                } catch (final Throwable t) {
                    appendLog("! " + t.getClass().getSimpleName() + ": " + t.getMessage());
                }
                final boolean started = ok;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        desktopBusy = false;
                        if (progress != null) {
                            progress.setVisibility(View.GONE);
                        }
                        desktopRunning = started;
                        if (stageText != null) {
                            stageText.setText(started ? "桌面已启动" : "启动超时");
                            stageText.setTextColor(started ? 0xFF2FA84F : 0xFFE5484D);
                        }
                        if (started) {
                            appendLog("✔ 桌面已启动，VNC 地址 " + desktopAddr
                                    + "（可从底部「XFCE 桌面」标签看日志）");
                        } else {
                            appendLog("✘ 15 秒内没等到 VNC 就绪，看看 ~/.suroot/desktop.log");
                        }
                        refreshDesktopUi();
                        refreshDesktopAsync();
                        if (!started) {
                            toast("桌面启动失败，查看日志");
                        }
                    }
                });
            }
        }, "ux-desktop-start").start();
    }

    private void runDesktopToggle(final String action) {
        if (desktopBusy) {
            return;
        }
        desktopBusy = true;
        if (logCard != null) {
            logCard.setVisibility(View.VISIBLE);
        }
        if (stageText != null) {
            stageText.setText(action.equals("start") ? "启动 VNC…" : "停止 VNC…");
            stageText.setTextColor(accent);
        }
        if (progress != null) {
            progress.setVisibility(View.VISIBLE);
        }
        refreshDesktopUi();
        new Thread(new Runnable() {
            @Override
            public void run() {
                int code = -1;
                try {
                    code = runDesktop(action);
                } catch (final Throwable t) {
                    appendLog("! " + t.getClass().getSimpleName() + ": " + t.getMessage());
                }
                final int c = code;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        desktopBusy = false;
                        if (progress != null) {
                            progress.setVisibility(View.GONE);
                        }
                        if (stageText != null) {
                            stageText.setText(c == 0 ? "完成" : "失败");
                            stageText.setTextColor(c == 0 ? 0xFF2FA84F : 0xFFE5484D);
                        }
                        if (c == 0 && "stop".equals(action)) {
                            desktopRunning = false;
                        }
                        refreshDesktopUi();
                        refreshDesktopAsync();
                        if (c != 0) {
                            toast("操作失败，查看日志");
                        }
                    }
                });
            }
        }, "ux-desktop-" + action).start();
    }

    private void stopDesktopWork() {
        final Process p = desktopProc;
        if (p == null) {
            return;
        }
        appendLog("已请求取消…");
        killTree(p, null);
    }

    private void copyDesktopAddr() {
        if (desktopAddr.isEmpty()) {
            desktopAddr = localIp() + ":" + VNC_PORT;
        }
        try {
            ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) {
                cm.setPrimaryClip(ClipData.newPlainText("vnc", desktopAddr));
                toast("已复制 " + desktopAddr);
            }
        } catch (Throwable ignored) {
        }
    }

    /** First non-loopback IPv4 of a real interface; empty when there is no LAN (e.g. airplane). */
    static String localIp() {
        try {
            for (NetworkInterface ni : Collections.list(NetworkInterface.getNetworkInterfaces())) {
                if (!ni.isUp() || ni.isLoopback()) {
                    continue;
                }
                final String n = ni.getName();
                if (n == null || n.startsWith("rmnet") || n.startsWith("dummy")
                        || n.startsWith("tun") || n.startsWith("p2p")) {
                    continue;
                }
                for (InterfaceAddress ia : ni.getInterfaceAddresses()) {
                    InetAddress a = ia.getAddress();
                    if (a instanceof Inet4Address && !a.isLoopbackAddress()) {
                        return a.getHostAddress();
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return "";
    }

    // ------------------------------------------------------------------ installer plumbing

    private File unpackInstaller() throws Exception {
        return unpackAsset("ux-rootfs-install.sh", ".ux-install.sh");
    }

    private File unpackAsset(String asset, String name) throws Exception {
        File dir = new File(home(), ".suroot");
        if (!dir.exists() && !dir.mkdirs()) {
            throw new IllegalStateException("无法创建 " + dir.getAbsolutePath());
        }
        File out = new File(dir, name);
        InputStream in = getAssets().open(asset);
        OutputStream os = new FileOutputStream(out);
        byte[] buf = new byte[8192];
        try {
            int n;
            while ((n = in.read(buf)) > 0) {
                os.write(buf, 0, n);
            }
        } finally {
            try {
                os.close();
            } catch (Throwable ignored) {
            }
            try {
                in.close();
            } catch (Throwable ignored) {
            }
        }
        //noinspection ResultOfMethodCallIgnored
        out.setExecutable(true, false);
        return out;
    }

    private void handleLine(final String line) {
        if (line.startsWith("@@STAGE:")) {
            final String stage = line.substring(8).trim();
            ui.post(new Runnable() {
                @Override
                public void run() {
                    if (stageText != null) {
                        stageText.setText(stage);
                        stageText.setTextColor(accent);
                    }
                }
            });
            return;
        }
        if (line.startsWith("@@INFO:")) {
            return;
        }
        if (line.startsWith("@@ERROR:")) {
            appendLog("✘ " + line.substring(8).trim());
            return;
        }
        if (line.startsWith("@@DONE")) {
            return;
        }
        appendLog(line);
    }

    private void appendLog(final String line) {
        ui.post(new Runnable() {
            @Override
            public void run() {
                if (logBuf.length() > 24000) {
                    int cut = logBuf.indexOf("\n", 8000);
                    if (cut > 0) {
                        logBuf.delete(0, cut + 1);
                    }
                }
                logBuf.append(line).append('\n');
                logLines++;
                if (logText != null) {
                    logText.setText(logBuf.toString());
                }
                if (logScroll != null) {
                    logScroll.post(new Runnable() {
                        @Override
                        public void run() {
                            logScroll.fullScroll(View.FOCUS_DOWN);
                        }
                    });
                }
            }
        });
    }

    // ------------------------------------------------------------------ container entry

    /**
     * Opens the container in a fresh Termux session. Shared by this page and the drawer, so both
     * entry points behave identically.
     *
     * <p>The session runs a generated wrapper rather than {@code start-<distro>.sh} directly, so
     * quitting the container (`exit`, Ctrl-D, or killing the shell) also sweeps whatever the
     * guest left running and lets the tab close itself. Nothing calls this on app start-up: a
     * container exists only after an explicit tap.
     */
    public static boolean enterContainer(Context ctx, String distro, String suite, String arch) {
        ensureProot(ctx);
        String home = homePath(ctx);
        String rootfs = home + "/.suroot/" + distro + "-" + suite + "-" + arch;
        File start = new File(rootfs, "start-" + distro + ".sh");
        if (!start.isFile()) {
            Toast.makeText(ctx, "找不到启动脚本，先安装一次", Toast.LENGTH_SHORT).show();
            return false;
        }
        if (!pidsInRootfs(rootfs).isEmpty()) {
            Toast.makeText(ctx, "容器已经在运行：在终端输入 exit，或点「停止容器」",
                    Toast.LENGTH_SHORT).show();
            return true;
        }
        TermuxService svc = TermuxService.getInstance();
        if (svc == null) {
            Toast.makeText(ctx, "先在终端页新建一个会话，再进入容器", Toast.LENGTH_LONG).show();
            return false;
        }

        TerminalSession ts = null;
        String handle = null;
        File wrap = null;
        try {
            // The wrapper execs into proot (as its child), so the tab *is* the container shell,
            // and the lines after that call are the cleanup that runs once proot is gone.
            // Passing a null executable ("just give me a login shell") produces a session whose
            // pty never gets a pid, so there would be nothing to type into afterwards.
            wrap = writeEnterWrapper(ctx, home, distro, suite, arch, start);            TermuxSession session = svc.createTermuxSession(prefixPath(ctx) + "/bin/bash",
                    new String[]{wrap.getAbsolutePath()}, null, home, false,
                    distro.equals("alpine") ? "Alpine" : "Debian");
            if (session != null) {
                ts = session.getTerminalSession();
                if (ts != null) {
                    handle = ts.mHandle;
                }
            }
        } catch (Throwable ignored) {
        }
        if (ts != null) {
            watchContainerSession(ctx, svc, ts);
        }

        Intent intent = new Intent();
        intent.setClassName(ctx, "com.termux.app.TermuxActivity");
        intent.setAction(Intent.ACTION_MAIN);
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        if (handle != null) {
            intent.putExtra("com.termux.app.session_handle", handle);
        }
        // The intent extra only works on a cold start (TermuxActivity has no onNewIntent), so when
        // the page is already alive switch tabs through its session client. Raise the page first:
        // the resume pass touches the terminal view and would otherwise undo an earlier switch.
        final TermuxActivity live = TermuxActivity.getLastInstance();
        ctx.startActivity(intent);
        if (live != null && ts != null) {
            final TerminalSession target = ts;
            final Handler h = new Handler(Looper.getMainLooper());
            final Runnable switchNow = new Runnable() {
                @Override
                public void run() {
                    try {
                        live.getTermuxTerminalSessionClient().setCurrentSession(target);
                        live.getTermuxTerminalSessionClient().checkAndScrollToSession(target);
                        closeDrawer(live);
                    } catch (Throwable t) {
                        android.util.Log.e("UxLinux", "switch failed", t);
                    }
                    logCurrent(live, target, "switch");
                }
            };
            h.postDelayed(switchNow, 450L);
            h.postDelayed(new Runnable() {
                @Override
                public void run() {
                    logCurrent(live, target, "2.5s");
                }
            }, 2500L);
        }

        android.util.Log.i("UxLinux", "enter " + start + " session=" + ts
                + " pid=" + (ts == null ? -1 : ts.getPid()) + " handle=" + handle);
        if (ts != null && ts.getPid() <= 0) {
            // Fallback for firmware where the started-command session still has no pty process:
            // type the command into the login shell instead. Only when the direct launch did not
            // work, otherwise we would run the wrapper twice.
            final TerminalSession session = ts;
            final File entry = wrap != null ? wrap : start;
            final String command = "bash '" + entry.getAbsolutePath() + "'\n";
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (session.getPid() <= 0) {
                        writeWhenReady(session, command, 0);
                    }
                }
            }, 900L);
        }
        return true;
    }

    /**
     * Writes {@code ~/.suroot/enter-<distro>-<suite>-<arch>.sh}, the shell the container tab
     * runs. It enters proot, and when proot returns it sweeps every process still executing out
     * of the rootfs (sshd, cron, package daemons) before letting the session end — otherwise
     * {@code exit} leaves the container running invisibly in the background.
     *
     * <p>The file is rewritten on every entry so it always matches the current rootfs path and
     * never depends on installer state.
     */
    static File writeEnterWrapper(Context ctx, String home, String distro, String suite,
                                  String arch, File start) throws Exception {
        File dir = new File(home, ".suroot");
        if (!dir.exists() && !dir.mkdirs()) {
            throw new IllegalStateException("无法创建 " + dir.getAbsolutePath());
        }
        File rootfs = new File(dir, distro + "-" + suite + "-" + arch);
        File out = new File(dir, "enter-" + distro + "-" + suite + "-" + arch + ".sh");

        StringBuilder sb = new StringBuilder(1800);
        sb.append("#!").append(prefixPath(ctx)).append("/bin/bash\n");
        sb.append("# 由 App 的「Linux 容器」页生成（每次进入都会重写），不要手改。\n");
        sb.append("# 作用：进入 proot，退出后清理容器残留进程，让 exit 真的把容器关掉。\n");
        sb.append("RT=\"").append(escapeSh(rootfs.getAbsolutePath())).append("\"\n");
        sb.append("# App 进程看到的是 /data/user/0/...，会话里的 $HOME 是 /data/data/...（同一目录的\n");
        sb.append("# 两种写法，bind mount 不会互相解析）。两种都要匹配，否则 sweep 找不到容器进程。\n");
        sb.append("case \"$RT\" in\n");
        sb.append("    /data/user/0/*) RT_ALT=\"/data/data/${RT#/data/user/0/}\" ;;\n");
        sb.append("    /data/data/*) RT_ALT=\"/data/user/0/${RT#/data/data/}\" ;;\n");
        sb.append("    *) RT_ALT=\"$RT\" ;;\n");
        sb.append("esac\n");
        sb.append("# proot 把容器里的二进制复制到自己的临时目录再执行（prooted-<pid>-xxxx），\n");
        sb.append("# 所以这些进程的 /proc/<pid>/exe 指向临时目录而不是 rootfs，必须一起匹配。\n");
        sb.append("RT_NAME=\"${RT##*/}\"\n");
        sb.append("TMP_RT=\"${RT%/*}/tmp/$RT_NAME\"\n");
        sb.append("TMP_ALT=\"${RT_ALT%/*}/tmp/$RT_NAME\"\n");
        sb.append("START=\"").append(escapeSh(start.getAbsolutePath())).append("\"\n");
        sb.append("cd \"$HOME\" 2>/dev/null || cd /\n");
        sb.append("\n");
        sb.append("# proot 放进后台，脚本自己盯着容器里的登录 shell：只有它退出才算「退出容器」。\n");
        sb.append("# 不能只等 proot 自己返回 —— 容器里还有后台进程时，proot 会一直等它们，\n");
        sb.append("# 于是 exit 之后容器留在后台跑，正是要避免的情况。\n");
        sb.append("# 后台作业在非交互 shell 里默认把 stdin 接到 /dev/null（容器 shell 会立刻 EOF 退出），\n");
        sb.append("# 所以先把会话的 tty 存一份再显式接回去。\n");
        sb.append("exec 9<&0\n");
        sb.append("BEGAN=$(date +%s)\n");
        sb.append("bash \"$START\" 0<&9 &\n");
        sb.append("PROOT_PID=$!\n");
        sb.append("exec 9<&-\n");
        sb.append("GUEST_PID=\"\"\n");
        sb.append("for i in 1 2 3 4 5 6 7 8 9 10; do\n");
        sb.append("    for p in /proc/[0-9]*; do\n");
        sb.append("        st=$(cat \"$p/stat\" 2>/dev/null) || continue\n");
        sb.append("        rest=${st##*) }\n");
        sb.append("        set -- $rest\n");
        sb.append("        if [ \"$2\" = \"$PROOT_PID\" ]; then GUEST_PID=${p#/proc/}; break; fi\n");
        sb.append("    done\n");
        sb.append("    [ -n \"$GUEST_PID\" ] && break\n");
        sb.append("    kill -0 \"$PROOT_PID\" 2>/dev/null || break\n");
        sb.append("    sleep 0.3\n");
        sb.append("done\n");
        sb.append("if [ -n \"$GUEST_PID\" ]; then\n");
        sb.append("    while kill -0 \"$GUEST_PID\" 2>/dev/null; do sleep 0.7; done\n");
        sb.append("fi\n");
        sb.append("rc=0\n");
        sb.append("# 秒退：不是用户 exit，而是容器根本没跑起来。留个说明，别让它静默消失。\n");
        sb.append("if [ $(( $(date +%s) - BEGAN )) -lt 3 ]; then\n");
        sb.append("    echo\n");
        sb.append("    echo \"容器没有启动起来（3 秒内就退出了）。\"\n");
        sb.append("    echo \"可以换一个发行版试，或点「重新安装」重建容器。\"\n");
        sb.append("fi\n");
        sb.append("\n");
        sb.append("# proot 不做 chroot，容器里的进程在宿主机上仍是普通进程，只是 exe 指向 rootfs 或\n");
        sb.append("# proot 的临时目录。先 TERM 给它们收尾的机会，10 轮还没走就 KILL。\n");
        sb.append("sweep() {\n");
        sb.append("    local i p pid left exe\n");
        sb.append("    for i in 1 2 3 4 5 6 7 8 9 10; do\n");
        sb.append("        left=0\n");
        sb.append("        for p in /proc/[0-9]*; do\n");
        sb.append("            pid=${p#/proc/}\n");
        sb.append("            [ \"$pid\" = \"$$\" ] && continue\n");
        sb.append("            [ \"$pid\" = \"$PROOT_PID\" ] && continue\n");
        sb.append("            exe=$(readlink \"$p/exe\" 2>/dev/null) || continue\n");
        sb.append("            case \"$exe\" in \"$RT\"/*|\"$RT_ALT\"/*|\"$TMP_RT\"/*|\"$TMP_ALT\"/*) ;; *) continue ;; esac\n");
        sb.append("            left=1\n");
        sb.append("            kill -TERM \"$pid\" 2>/dev/null\n");
        sb.append("        done\n");
        sb.append("        [ \"$left\" -eq 0 ] && return 0\n");
        sb.append("        sleep 0.3\n");
        sb.append("    done\n");
        sb.append("    for p in /proc/[0-9]*; do\n");
        sb.append("        pid=${p#/proc/}\n");
        sb.append("        [ \"$pid\" = \"$$\" ] && continue\n");
        sb.append("        [ \"$pid\" = \"$PROOT_PID\" ] && continue\n");
        sb.append("        exe=$(readlink \"$p/exe\" 2>/dev/null) || continue\n");
        sb.append("        case \"$exe\" in \"$RT\"/*|\"$RT_ALT\"/*|\"$TMP_RT\"/*|\"$TMP_ALT\"/*) kill -KILL \"$pid\" 2>/dev/null ;; esac\n");
        sb.append("    done\n");
        sb.append("}\n");
        sb.append("sweep\n");
        sb.append("# 容器 shell 已经走了，proot 若还赖着（ptrace 卡住）就把它收掉。\n");
        sb.append("if kill -0 \"$PROOT_PID\" 2>/dev/null; then\n");
        sb.append("    kill -TERM \"$PROOT_PID\" 2>/dev/null\n");
        sb.append("    for i in 1 2 3 4 5 6 7 8 9 10; do\n");
        sb.append("        kill -0 \"$PROOT_PID\" 2>/dev/null || break\n");
        sb.append("        sleep 0.2\n");
        sb.append("    done\n");
        sb.append("    kill -KILL \"$PROOT_PID\" 2>/dev/null\n");
        sb.append("fi\n");
        sb.append("wait \"$PROOT_PID\" 2>/dev/null\n");
        sb.append("exit $rc\n");

        OutputStream os = new FileOutputStream(out);
        try {
            os.write(sb.toString().getBytes("UTF-8"));
        } finally {
            try {
                os.close();
            } catch (Throwable ignored) {
            }
        }
        //noinspection ResultOfMethodCallIgnored
        out.setExecutable(true, false);
        return out;
    }

    private static String escapeSh(String s) {
        return s.replace("\\", "\\\\").replace("\"", "\\\"").replace("$", "\\$").replace("`", "\\`");
    }

    /**
     * Closes the container tab once its shell is gone. Termux normally parks a finished session
     * at "[Process completed — press Enter]" and keeps the tab; for a container that reads as
     * "still open", so the tab is removed the same way the session list's close button does it.
     */
    private static void watchContainerSession(final Context ctx, final TermuxService svc,
                                              final TerminalSession ts) {
        final Handler h = new Handler(Looper.getMainLooper());
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                final long began = android.os.SystemClock.elapsedRealtime();
                try {
                    // A session that never got a pid (or died instantly) is still "finished".
                    for (int i = 0; i < 20 && !ts.isRunning(); i++) {
                        Thread.sleep(150);
                    }
                    while (ts.isRunning()) {
                        Thread.sleep(800);
                    }
                    // Let the wrapper finish its sweep before the tab disappears.
                    Thread.sleep(1500);
                } catch (InterruptedException ignored) {
                    return;
                }
                // A container that dies right away is a failure, not an exit: the tab would be an
                // empty "Process completed" page nobody can reach (the session list is replaced
                // by our drawer), so drop it and say what happened.
                final boolean failedFast = android.os.SystemClock.elapsedRealtime() - began < 3000;
                h.post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            TermuxActivity live = TermuxActivity.getLastInstance();
                            if (live != null) {
                                live.getTermuxTerminalSessionClient().removeFinishedSession(ts);
                                if (failedFast) {
                                    Toast.makeText(ctx.getApplicationContext(),
                                            "容器没能启动（几秒内就退出了），换一个发行版试试",
                                            Toast.LENGTH_LONG).show();
                                }
                            } else {
                                svc.removeTermuxSession(ts);
                            }
                        } catch (Throwable e) {
                            android.util.Log.w("UxLinux", "close container tab failed", e);
                        }
                    }
                });
            }
        }, "ux-container-watch");
        t.setDaemon(true);
        t.start();
    }

    /** Temporary probe while the container tab is being wired up; harmless but noisy, drop later. */
    private static void logCurrent(TermuxActivity live, TerminalSession target, String tag) {        try {
            TerminalSession now = live.getCurrentSession();
            android.util.Log.i("UxLinux", "cur[" + tag + "]="
                    + (now == null ? "null" : now.mHandle)
                    + " target=" + target.mHandle + " same=" + (now == target));
        } catch (Throwable t) {
            android.util.Log.e("UxLinux", "probe failed", t);
        }
    }

    /** Closed by reflection: DrawerLayout is not on the compile classpath here. */
    private static void closeDrawer(Object activity) {
        try {
            Object drawer = activity.getClass().getMethod("getDrawer").invoke(activity);
            if (drawer != null) {
                drawer.getClass().getMethod("closeDrawers").invoke(drawer);
            }
        } catch (Throwable ignored) {
        }
    }

    /** Types {@code text} into the session as soon as its pty has a pid. */
    private static void writeWhenReady(final TerminalSession ts, final String text,
                                      final int attempt) {
        if (ts.getPid() > 0) {
            byte[] bytes = text.getBytes(Charset.forName("UTF-8"));
            android.util.Log.i("UxLinux", "write " + bytes.length + " bytes, pid=" + ts.getPid());
            ts.write(bytes, 0, bytes.length);
            return;
        }
        if (attempt >= 25) {
            return;
        }
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
            @Override
            public void run() {
                writeWhenReady(ts, text, attempt + 1);
            }
        }, 150);
    }

    // ------------------------------------------------------------------ helpers

    private String execForOutput(String cmd) {
        try {
            ProcessBuilder pb = new ProcessBuilder(prefix() + "/bin/sh", "-c", cmd);
            pb.redirectErrorStream(true);
            Process p = pb.start();
            BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream()));
            String line = br.readLine();
            p.waitFor();
            return line == null ? "" : line;
        } catch (Throwable t) {
            return "";
        }
    }

    private String duSize(String path) {
        try {
            ProcessBuilder pb = new ProcessBuilder(prefix() + "/bin/du", "-sh", path);
            // stderr is merged so the pipe cannot fill up; the "cannot read directory" warnings
            // that a proot rootfs produces on its mnt/ symlinks are then skipped below.
            pb.redirectErrorStream(true);
            Process p = pb.start();
            BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream()));
            String size = "";
            String line;
            while ((line = br.readLine()) != null) {
                String t = line.trim();
                if (t.isEmpty() || !Character.isDigit(t.charAt(0))) {
                    continue;
                }
                int tab = t.indexOf('\t');
                size = tab > 0 ? t.substring(0, tab) : t.split("\\s+")[0];
                break;
            }
            p.waitFor();
            return size;
        } catch (Throwable t) {
            return "";
        }
    }

    private static String mapArch(String raw) {
        if (raw == null) {
            return "arm64";
        }
        String a = raw.trim();
        if (a.startsWith("aarch64") || a.startsWith("arm64")) {
            return "arm64";
        }
        if (a.startsWith("armv7") || a.startsWith("armv8l")) {
            return "armhf";
        }
        if (a.startsWith("x86_64") || a.startsWith("amd64")) {
            return "amd64";
        }
        if (a.startsWith("i686") || a.startsWith("i386")) {
            return "i686";
        }
        return a.isEmpty() ? "arm64" : a;
    }

    private long freeMb() {
        try {
            StatFs sf = new StatFs(home());
            return sf.getAvailableBytes() / (1024L * 1024L);
        } catch (Throwable t) {
            return 0;
        }
    }

    private String formatMb(long mb) {
        if (mb <= 0) {
            return "—";
        }
        if (mb >= 1024) {
            return String.format(Locale.US, "%.1f GB", mb / 1024f);
        }
        return mb + " MB";
    }

    private void deleteTree(File f) {
        if (f == null) {
            return;
        }
        // Never recurse through a link: listFiles() would follow it and delete the target
        // (Alpine has lib -> usr/lib; a stray link into /sdcard would be much worse).
        if (isSymlink(f)) {
            //noinspection ResultOfMethodCallIgnored
            f.delete();
            return;
        }
        File[] kids = f.listFiles();
        if (kids != null) {
            for (File k : kids) {
                deleteTree(k);
            }
        }
        // Deleting a dangling symlink is fine and returns true; a missing file just returns false.
        //noinspection ResultOfMethodCallIgnored
        f.delete();
    }

    /** lstat-based check: {@link File#exists()} follows links and reports dangling ones as absent. */
    static boolean isSymlink(File f) {
        try {
            android.system.StructStat st = android.system.Os.lstat(f.getAbsolutePath());
            return android.system.OsConstants.S_ISLNK(st.st_mode);
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * True when the entry exists, even if it is a symlink whose target is only valid inside the
     * container (Alpine ships {@code /bin/sh -> /bin/busybox}, which is dangling from the host).
     * {@link File#exists()} follows links and would report "not installed" for a healthy rootfs.
     */
    static boolean existsNoFollow(File f) {
        if (f.exists()) {
            return true;
        }
        File parent = f.getParentFile();
        String[] names = parent == null ? null : parent.list();
        if (names != null) {
            for (String n : names) {
                if (n.equals(f.getName())) {
                    return true;
                }
            }
        }
        return false;
    }

    /** A directory counts as a usable container when it carries a distro marker file. */
    static boolean hasRootfs(File dir) {
        // A half-deleted rootfs keeps dangling symlinks (bin/sh -> /bin/busybox) but loses the
        // real files, so the marker must be a regular file. isFile() follows links, which is
        // exactly what we want here: the links in a skeleton point at nothing.
        return new File(dir, "usr/lib/os-release").isFile()
                || new File(dir, "etc/os-release").isFile()
                || new File(dir, "etc/apk/world").isFile()
                || new File(dir, "etc/debian_version").isFile()
                || new File(dir, "etc/alpine-release").isFile();
    }

    /**
     * Termux's home is always {@code <filesDir>/home}; the process environment is not reliable
     * here (the app process does not inherit the shell's HOME/PREFIX), so derive it from the
     * context instead of getenv().
     */
    /**
     * Lays down the bundled proot and upgrades start scripts written by older installers.
     *
     * <p>Termux's proot 5.1.107.102 loops forever on {@code clone()} on some kernels (it keeps
     * returning -513), so any external command inside the container hangs. The bundled
     * proot-me 5.3.0 static build has no ptrace/seccomp accelerators and does not hit it.
     */
    static void ensureProot(Context ctx) {
        File suroot = new File(homePath(ctx), ".suroot");
        File bin = new File(suroot, "bin/proot");
        File tmp = new File(suroot, "tmp");
        if (!tmp.exists()) {
            //noinspection ResultOfMethodCallIgnored
            tmp.mkdirs();
        }
        if (!(bin.isFile() && bin.length() > 1024 * 1024)) {
            File parent = bin.getParentFile();
            if (parent != null && (parent.exists() || parent.mkdirs())) {
                InputStream in = null;
                OutputStream out = null;
                try {
                    in = ctx.getAssets().open("proot-aarch64");
                    out = new FileOutputStream(bin);
                    byte[] buf = new byte[16384];
                    int n;
                    while ((n = in.read(buf)) > 0) {
                        out.write(buf, 0, n);
                    }
                    out.flush();
                } catch (Throwable ignored) {
                    // Assets are arm64 only; on other ABIs we fall back to the system proot.
                } finally {
                    if (out != null) {
                        try {
                            out.close();
                        } catch (Throwable ignored) {
                        }
                    }
                    if (in != null) {
                        try {
                            in.close();
                        } catch (Throwable ignored) {
                        }
                    }
                }
                //noinspection ResultOfMethodCallIgnored
                bin.setExecutable(true, false);
            }
        }
        upgradeStartScripts(suroot);
    }

    /**
     * Gives a start script its own {@code PROOT_TMP_DIR} ({@code ~/.suroot/tmp/<name>}).
     * Returns null when the script is already isolated or does not set the variable.
     */
    private static String isolateProotTmp(String text, String name) {
        final String plain = "export PROOT_TMP_DIR=\"$SUROOT/tmp\"";
        if (text == null || !text.contains(plain)) {
            return null;
        }
        return text.replace(plain, "export PROOT_TMP_DIR=\"$SUROOT/tmp/" + name + "\"");
    }

    /** Rewrites start-*.sh that still point at the system proot with --link2symlink. */
    private static void upgradeStartScripts(File suroot) {        File[] dirs = suroot.listFiles();
        if (dirs == null) {
            return;
        }
        for (File d : dirs) {
            if (!d.isDirectory()) {
                continue;
            }
            File[] files = d.listFiles();
            if (files == null) {
                continue;
            }
            for (File f : files) {
                String name = f.getName();
                if (!name.startsWith("start-") || !name.endsWith(".sh")) {
                    continue;
                }
                try {
                    String text = readText(f);
                    if (text == null) {
                        continue;
                    }
                    String orig = text;
                    String fixed = repairStartScript(text, suroot.getAbsolutePath());
                    if (fixed != null) {
                        text = fixed;
                    }
                    // proot copies every guest binary into PROOT_TMP_DIR ("prooted-<pid>-xxx")
                    // and execs that copy, so /proc/<pid>/exe never points into the rootfs. A
                    // per-container temp dir gives the exit sweep a path prefix it can match.
                    String isolated = isolateProotTmp(text, d.getName());
                    if (isolated != null) {
                        text = isolated;
                    }
                    if (text.equals(orig)) {
                        continue;
                    }
                    OutputStream out = new FileOutputStream(f);
                    try {
                        out.write(text.getBytes("UTF-8"));
                    } finally {
                        out.close();
                    }
                    //noinspection ResultOfMethodCallIgnored
                    f.setExecutable(true, false);
                } catch (Throwable ignored) {
                    // A broken script is repaired on the next install; never block entering.
                }
            }
        }
    }

    /**
     * Repairs a start-*.sh whose proot path got lost. Returns null when nothing needs doing.
     *
     * <p>Two historic breakages, both of which send the container back to Termux's proot
     * (5.1.107.102), whose fork() retries clone() forever and returns -513 on some kernels —
     * inside the container every external command then hangs with no output:
     * <ul>
     *   <li>{@code COMMAND="proot"} — the original script plus {@code --link2symlink};</li>
     *   <li>{@code PROOT="/bin/proot"} + {@code [ -x "" ]} + {@code COMMAND=""} — the installer
     *       heredoc expanded its own (empty) shell variables while writing the file.</li>
     * </ul>
     */
    private static String repairStartScript(String text, String surootPath) {
        String out = text;
        boolean dirty = false;

        if (out.contains("COMMAND=\"proot\"")) {
            out = out.replace("COMMAND=\"proot\"",
                    "SUROOT=\"" + surootPath + "\"\n"
                            + "PROOT=\"$SUROOT/bin/proot\"\n"
                            + "[ -x \"$PROOT\" ] || PROOT=proot\n"
                            + "export PROOT_TMP_DIR=\"$SUROOT/tmp\"\n"
                            + "mkdir -p \"$PROOT_TMP_DIR\"\n"
                            + "COMMAND=\"$PROOT\"");
            out = out.replace("COMMAND+=\" --link2symlink\"\n", "");
            dirty = true;
        }

        // 生成脚本时 heredoc 未转义，$SUROOT/$PROOT 在写盘时就被展开成了空值。
        if (out.contains("PROOT=\"/bin/proot\"") || out.contains("[ -x \"\" ]")
                || out.contains("PROOT_TMP_DIR=\"/tmp\"") || out.contains("mkdir -p \"\"\n")) {
            if (!out.contains("SUROOT=\"")) {
                out = out.replaceFirst("unset LD_PRELOAD\\n",
                        "unset LD_PRELOAD\nSUROOT=\"" + surootPath + "\"\n");
            }
            out = out.replace("PROOT=\"/bin/proot\"", "PROOT=\"$SUROOT/bin/proot\"");
            out = out.replace("[ -x \"\" ] || PROOT=\"proot\"", "[ -x \"$PROOT\" ] || PROOT=proot");
            out = out.replace("[ -x \"\" ] || PROOT=proot", "[ -x \"$PROOT\" ] || PROOT=proot");
            out = out.replace("export PROOT_TMP_DIR=\"/tmp\"", "export PROOT_TMP_DIR=\"$SUROOT/tmp\"");
            out = out.replace("mkdir -p \"\"\n", "mkdir -p \"$PROOT_TMP_DIR\"\n");
            out = out.replace("COMMAND=\"\"\n", "COMMAND=\"$PROOT\"\n");
            dirty = true;
        }

        // 兜底：脚本里根本没有指向内置静态 proot 的赋值，补一段前置声明。
        if (!out.contains("$SUROOT/bin/proot") && !out.contains(surootPath + "/bin/proot")) {
            int idx = out.indexOf("\nCOMMAND=");
            if (idx >= 0) {
                out = out.substring(0, idx + 1)
                        + "SUROOT=\"" + surootPath + "\"\n"
                        + "PROOT=\"$SUROOT/bin/proot\"\n"
                        + "[ -x \"$PROOT\" ] || PROOT=proot\n"
                        + "export PROOT_TMP_DIR=\"$SUROOT/tmp\"\n"
                        + "mkdir -p \"$PROOT_TMP_DIR\"\n"
                        + out.substring(idx + 1);
                dirty = true;
            }
        }

        return dirty ? out : null;
    }

    private static String readText(File f) {
        InputStream in = null;
        try {
            in = new FileInputStream(f);
            java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) {
                bos.write(buf, 0, n);
            }
            return new String(bos.toByteArray(), "UTF-8");
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    static String homePath(Context ctx) {
        String env = System.getenv("HOME");
        if (env != null && env.contains("/files/home")) {
            return env;
        }
        return new File(ctx.getFilesDir(), "home").getAbsolutePath();
    }

    static String prefixPath(Context ctx) {
        String env = System.getenv("PREFIX");
        if (env != null && env.contains("/files/usr")) {
            return env;
        }
        return new File(ctx.getFilesDir(), "usr").getAbsolutePath();
    }

    private String home() {
        return homePath(this);
    }

    private String prefix() {
        return prefixPath(this);
    }

    private void toast(String s) {
        Toast.makeText(this, s, Toast.LENGTH_SHORT).show();
    }

    private TextView section(String text) {
        TextView t = new TextView(this);
        t.setText(text);
        t.setTextSize(12f);
        t.setTextColor(textDim);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setPadding(dp(4), dp(14), dp(4), dp(6));
        return t;
    }

    private TextView ghostButton(String text) {
        TextView t = new TextView(this);
        t.setText(text);
        t.setTextSize(13f);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setTextColor(textDim);
        t.setGravity(Gravity.CENTER);
        t.setPadding(0, dp(10), 0, dp(10));
        t.setBackground(round(withAlpha(textDim, 0x12), 12, 0));
        return t;
    }

    private GradientDrawable round(int fill, float radiusDp, int strokeColor) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(fill);
        d.setCornerRadius(dp(radiusDp));
        if (strokeColor != 0) {
            d.setStroke(Math.max(1, dp(1)), strokeColor);
        }
        return d;
    }

    private int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | (alpha << 24);
    }

    private void resolveTheme() {
        boolean dark = (getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        pageBg = themeColor("uxBg", dark ? 0xFF0E1013 : 0xFFF5F6F8);
        cardBg = themeColor("uxSurface", dark ? 0xFF171A1F : 0xFFFFFFFF);
        stroke = themeColor("uxDivider", dark ? 0xFF262B33 : 0xFFE6E8EC);
        textMain = themeColor("uxText", dark ? 0xFFF2F4F7 : 0xFF111418);
        textDim = themeColor("uxTextSecondary", dark ? 0xFF98A2B3 : 0xFF6B7280);
        accent = themeColor("colorPrimary", 0xFF3B82F6);
    }

    private int themeColor(String attrName, int fallback) {
        try {
            int id = getResources().getIdentifier(attrName, "attr", getPackageName());
            if (id == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (getTheme().resolveAttribute(id, tv, true)) {
                if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
                if (tv.resourceId != 0) {
                    return getResources().getColor(tv.resourceId);
                }
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private int dp(float v) {
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }
}
