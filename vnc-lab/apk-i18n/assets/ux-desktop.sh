#!/data/data/com.termux/files/usr/bin/bash
# ============================================================
#  Termux 原生 XFCE4 + TigerVNC 远程桌面（不进 proot 容器）
#
#  为什么不在容器里装：Android 的 SELinux 禁止 untrusted_app 建硬链接，
#  proot 里的 dpkg/apk 会以「unable to make backup link ... Permission denied」
#  失败；proot 还挡住了 dbus 的 SCM_CREDENTIALS（EPERM），而 XFCE 的 xfconf
#  设置服务强依赖 dbus。所以桌面跑在 Termux 自身（同一内核、无 ptrace），
#  容器继续当命令行环境用。
#
#  用法:
#    ux-desktop.sh --action install
#    ux-desktop.sh --action stop
#    ux-desktop.sh --action status [--port 5901]
#  回传标记: @@STAGE: / @@INFO:k=v / @@ERROR: / @@DONE
# ============================================================

ACTION="status"
PORT=5901
GEOMETRY="1280x720"

while [ $# -gt 0 ]; do
    case "$1" in
        --action)   ACTION="${2:-}";   shift 2 ;;
        --port)     PORT="${2:-5901}"; shift 2 ;;
        --geometry) GEOMETRY="${2:-1280x720}"; shift 2 ;;
        *) echo "@@ERROR:未知参数 $1"; exit 2 ;;
    esac
done

PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
HOME="${HOME:-/data/data/com.termux/files/home}"
case "$HOME" in */files/home*) ;; *) HOME=/data/data/com.termux/files/home ;; esac
case "$PREFIX" in */files/usr*) ;; *) PREFIX=/data/data/com.termux/files/usr ;; esac
export HOME PREFIX
export PATH="$PREFIX/bin:$PATH"
export TMPDIR="${TMPDIR:-$PREFIX/tmp}"

STATE_DIR="$HOME/.suroot"
PID_FILE="$STATE_DIR/desktop.pid"
XVNC_PID_FILE="$STATE_DIR/desktop-xvnc.pid"
SESS_PID_FILE="$STATE_DIR/desktop-session.pid"
DBUS_PID_FILE="$STATE_DIR/desktop-dbus.pid"
LOG_FILE="$STATE_DIR/desktop.log"
SERVE_SH="$STATE_DIR/desktop-serve.sh"

mkdir -p "$STATE_DIR" "$TMPDIR" 2>/dev/null

# 注意：Termux 的 bash 里 `[ -x ]` 会走 access()，在 app 私有目录上被 SELinux 判成
# EACCES（明明能 execve），所以这里只判文件存在。
has_desktop() {
    [ -f "$PREFIX/bin/Xvnc" ] && [ -f "$PREFIX/bin/startxfce4" ]
}

running_pid() {
    [ -f "$PID_FILE" ] || return 1
    local pid
    pid=$(head -n1 "$PID_FILE" 2>/dev/null | tr -cd '0-9')
    [ -n "$pid" ] || return 1
    kill -0 "$pid" 2>/dev/null || return 1
    echo "$pid"
}

install_fonts() {
    mkdir -p "$HOME/.fonts" 2>/dev/null
    # Android 自带的 Noto CJK 直接复用，省掉几十 MB 下载；没有就跳过（英文界面仍可用）。
    for f in NotoSansCJK-Regular.ttc NotoSansCJKsc-Regular.otf; do
        if [ -f "/system/fonts/$f" ] && [ ! -f "$HOME/.fonts/$f" ]; then
            cp "/system/fonts/$f" "$HOME/.fonts/$f" 2>/dev/null && echo "已复制中文字体 $f"
        fi
    done
    command -v fc-cache >/dev/null 2>&1 && fc-cache -f >/dev/null 2>&1
    return 0
}

write_serve_script() {
    cat > "$SERVE_SH" <<EOS
#!/data/data/com.termux/files/usr/bin/bash
# 由 ux-desktop.sh 生成：起 Xvnc + dbus + XFCE 会话（Termux 原生，无 proot）
export HOME="$HOME"
export PREFIX="$PREFIX"
export PATH="$PREFIX/bin:\$PATH"
export TMPDIR="$TMPDIR"
export DISPLAY=:1
export LANG=C.UTF-8
mkdir -p "\$TMPDIR" "$STATE_DIR" 2>/dev/null
echo "\$\$" > "$PID_FILE"

"$PREFIX/bin/Xvnc" :1 -nolock -geometry $GEOMETRY -depth 24 -rfbport $PORT \\
    -SecurityTypes None -AlwaysShared -nolisten tcp > "$LOG_FILE" 2>&1 &
XVNC=\$!
echo "\$XVNC" > "$XVNC_PID_FILE"
sleep 2
if ! kill -0 \$XVNC 2>/dev/null; then
    echo "Xvnc 启动失败，见 $LOG_FILE"
    exit 1
fi

if command -v dbus-launch >/dev/null 2>&1; then
    eval "\$(dbus-launch --sh-syntax)"
    [ -n "\$DBUS_SESSION_BUS_PID" ] && echo "\$DBUS_SESSION_BUS_PID" > "$DBUS_PID_FILE"
fi

"$PREFIX/bin/startxfce4" &
SESS=\$!
echo "\$SESS" > "$SESS_PID_FILE"
wait \$SESS
kill \$XVNC 2>/dev/null
# 会话结束时把可能残留的 dbus/Xvnc 一并带走（dbus-daemon fork 后 ppid=1，单杀 pid 不够）。
pkill -TERM -f "dbus-daemon" 2>/dev/null
pkill -TERM -f "Xvnc :1" 2>/dev/null
rm -f "$PID_FILE" "$XVNC_PID_FILE" "$SESS_PID_FILE" "$DBUS_PID_FILE"
EOS
    chmod 0755 "$SERVE_SH"
}

xvnc_ready() {
    [ -f "$LOG_FILE" ] && grep -q "Created VNC server" "$LOG_FILE" 2>/dev/null
}

case "$ACTION" in
    install)
        write_serve_script
        echo "@@STAGE:添加 x11 软件源"
        pkg install -y x11-repo || {
            echo "@@ERROR:添加 x11-repo 失败，检查网络后重试"
            exit 5
        }
        echo "@@STAGE:下载 XFCE4 与 TigerVNC（约 250 MB）"
        if ! pkg install -y xfce4 xfce4-terminal tigervnc; then
            echo "@@ERROR:安装 xfce4 / tigervnc 失败"
            exit 6
        fi
        echo "@@STAGE:准备中文字体"
        install_fonts
        if ! has_desktop; then
            echo "@@ERROR:装完了但找不到 Xvnc / startxfce4"
            exit 7
        fi
        echo "✅ XFCE4 与 VNC 已就绪"
        echo "@@INFO:xvnc=1"
        echo "@@INFO:port=$PORT"
        echo "@@DONE"
        exit 0
        ;;

    stop)
        echo "@@STAGE:停止桌面"
        for f in "$SESS_PID_FILE" "$XVNC_PID_FILE" "$DBUS_PID_FILE" "$PID_FILE"; do
            [ -f "$f" ] || continue
            p=$(head -n1 "$f" 2>/dev/null | tr -cd '0-9')
            [ -n "$p" ] || continue
            kill -TERM "-$p" 2>/dev/null || kill -TERM "$p" 2>/dev/null
        done
        sleep 1
        for f in "$SESS_PID_FILE" "$XVNC_PID_FILE" "$DBUS_PID_FILE" "$PID_FILE"; do
            [ -f "$f" ] || continue
            p=$(head -n1 "$f" 2>/dev/null | tr -cd '0-9')
            [ -n "$p" ] || continue
            kill -KILL "-$p" 2>/dev/null || kill -KILL "$p" 2>/dev/null
        done
        # 兜底：dbus-launch --fork 会把 dbus-daemon 脱离进程组、ppid 变 1，
        # 杀进程组/pid 都够不到它；Xvnc/xfce 若曾以 setsid 另起也同理。按进程名再清一遍。
        for pat in "Xvnc :1" "xfce4-" "xfdesktop" "xfwm4" "dbus-daemon --session"; do
            pkill -TERM -f "$pat" 2>/dev/null
        done
        sleep 1
        for pat in "Xvnc :1" "xfce4-" "xfdesktop" "xfwm4" "dbus-daemon --session"; do
            pkill -KILL -f "$pat" 2>/dev/null
        done
        rm -f "$PID_FILE" "$XVNC_PID_FILE" "$SESS_PID_FILE" "$DBUS_PID_FILE"
        echo "已停止"
        echo "@@INFO:running=0"
        echo "@@DONE"
        exit 0
        ;;

    status)
        # 每次 status 都重写 serve 脚本：它随 APK 版本变化，也能自愈被误删/旧版残留的情况。
        # Java 的 startDesktopServe() 依赖这一步（先 runDesktopQuiet 再 exec desktop-serve.sh）。
        if has_desktop; then
            write_serve_script
        fi
        if running_pid >/dev/null; then
            echo "@@INFO:running=1"
        else
            echo "@@INFO:running=0"
            rm -f "$PID_FILE" "$XVNC_PID_FILE" "$SESS_PID_FILE" "$DBUS_PID_FILE" 2>/dev/null
        fi
        echo "@@INFO:port=$PORT"
        has_desktop && echo "@@INFO:xvnc=1" || echo "@@INFO:xvnc=0"
        echo "@@DONE"
        exit 0
        ;;

    *)
        echo "@@ERROR:未知 action $ACTION"
        exit 2
        ;;
esac
