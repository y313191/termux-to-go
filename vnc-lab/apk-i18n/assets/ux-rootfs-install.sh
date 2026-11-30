#!/data/data/com.termux/files/usr/bin/bash
# ============================================================
#  UI 驱动的多发行版 proot rootfs 安装器
#  由 UxLinuxActivity 调用，非交互；用 @@ 前缀标记回传状态：
#    @@STAGE:<阶段名>      阶段切换
#    @@INFO:<key>=<value>  附加信息（arch/target/size/start）
#    @@ERROR:<原因>         失败
#    @@DONE                完成
#  用法: bash ux-rootfs-install.sh --distro debian --suite bookworm [--force]
# ============================================================

DISTRO=""
SUITE=""
FORCE=0
MODE_FULL=1   # 0 = 只补配置（--config-only），不下载不解压

while [ $# -gt 0 ]; do
    case "$1" in
        --distro) DISTRO="${2:-}"; shift 2 ;;
        --suite)  SUITE="${2:-}";  shift 2 ;;
        --force)  FORCE=1; shift ;;
        --config-only) MODE_FULL=0; shift ;;
        *) echo "@@ERROR:未知参数 $1"; exit 2 ;;
    esac
done

if [ -z "$DISTRO" ] || [ -z "$SUITE" ]; then
    echo "@@ERROR:缺少 --distro / --suite"
    exit 2
fi

PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
HOME="${HOME:-/data/data/com.termux/files/home}"
export PATH="$PREFIX/bin:$PATH"
export LD_LIBRARY_PATH="$PREFIX/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

echo "@@STAGE:检查运行环境"

ARCH_T=""
ARCH_A=""
case "$(uname -m)" in
    aarch64)       ARCH_T="arm64"; ARCH_A="aarch64" ;;
    armv7l|armv8l) ARCH_T="armhf"; ARCH_A="armv7"   ;;
    x86_64)        ARCH_T="amd64"; ARCH_A="x86_64"  ;;
    *) echo "@@ERROR:不支持的架构 $(uname -m)"; exit 3 ;;
esac
echo "@@INFO:arch=$ARCH_T"
echo "架构: $(uname -m) → $ARCH_T"

case "$DISTRO" in
    debian) LABEL="Debian $SUITE" ;;
    alpine) LABEL="Alpine $SUITE" ;;
    *) echo "@@ERROR:未知发行版 $DISTRO"; exit 3 ;;
esac

# 供 App 取消安装用：记下本进程 pid，它就是 setsid 建出来的进程组组长，
# 杀 -PID 能连带 wget / tar 一起收掉（否则只杀掉父 bash，子进程会被 1 号收养继续跑）。
mkdir -p "$HOME/.suroot"
PID_FILE="$HOME/.suroot/install.pid"
echo $$ > "$PID_FILE"
trap 'rm -f "$PID_FILE"' EXIT INT TERM

ROOTFS_DIR="$HOME/.suroot/${DISTRO}-${SUITE}-${ARCH_T}"
echo "@@INFO:target=$ROOTFS_DIR"
echo "目标目录: $ROOTFS_DIR"

# ---- 依赖检查 ----
echo "@@STAGE:检查依赖"
NEED=""
command -v wget  >/dev/null 2>&1 || NEED="$NEED wget"
command -v tar   >/dev/null 2>&1 || NEED="$NEED tar"
command -v xz    >/dev/null 2>&1 || NEED="$NEED xz-utils"
command -v proot >/dev/null 2>&1 || NEED="$NEED proot"

if [ -n "$NEED" ]; then
    echo "需要安装:$NEED"
    STAMP="$PREFIX/var/lib/apt/periodic/update-success-stamp"
    NEED_UPDATE=1
    if [ -f "$STAMP" ]; then
        STAMP_TS=$(stat -c %Y "$STAMP" 2>/dev/null || echo 0)
        AGE=$(( $(date +%s) - STAMP_TS ))
        if [ "$AGE" -ge 0 ] && [ "$AGE" -lt 43200 ]; then
            NEED_UPDATE=0
            echo "apt 索引在 $((AGE/60)) 分钟前更新过，跳过 pkg update"
        fi
    fi
    if [ "$NEED_UPDATE" -eq 1 ]; then
        echo "正在更新软件源索引..."
        pkg update -y || true
    fi
    # shellcheck disable=SC2086
    pkg install -y $NEED || { echo "@@ERROR:依赖安装失败"; exit 4; }
else
    echo "依赖齐全，跳过安装"
fi

# 一个可用的 rootfs 至少要能起 shell，并且有系统标识文件。
# 注意 -e 会跟随符号链接：容器里的 /bin/sh 通常指向根内绝对路径（/bin/busybox），
# 从宿主看就是断链，所以必须 -e / -L 双判，否则健康的 Alpine 会被误判成半成品。
root_ok() {
    [ -e "$ROOTFS_DIR/bin/sh" ] || [ -L "$ROOTFS_DIR/bin/sh" ] || return 1
    [ -e "$ROOTFS_DIR/usr" ] || [ -L "$ROOTFS_DIR/usr" ] || return 1
    # 必须有一个"真实文件"作为系统标识。-f 会跟随链接，所以骨架里那堆
    # 指向 /bin/busybox 的断链不算数；否则"只剩空 bin/usr/etc"的残骸会被
    # 当成装好的 rootfs，安装器跳过下载，容器永远停在"待修复"。
    [ -f "$ROOTFS_DIR/usr/lib/os-release" ] && return 0
    [ -f "$ROOTFS_DIR/etc/os-release" ] && return 0
    [ -f "$ROOTFS_DIR/etc/apk/world" ] && return 0
    [ -f "$ROOTFS_DIR/etc/debian_version" ] && return 0
    [ -f "$ROOTFS_DIR/etc/alpine-release" ] && return 0
    return 1
}

# ---- 完整安装：清理 → 下载 → 解压 → 校验 ----
do_full_install() {
if [ -d "$ROOTFS_DIR" ]; then
    echo "清理旧目录: $ROOTFS_DIR"
    rm -rf "$ROOTFS_DIR"
fi
mkdir -p "$ROOTFS_DIR" || { echo "@@ERROR:无法创建 $ROOTFS_DIR"; exit 5; }
cd "$ROOTFS_DIR" || { echo "@@ERROR:无法进入 $ROOTFS_DIR"; exit 5; }

# ---- 下载 ----
echo "@@STAGE:下载镜像"
echo "正在从国内镜像获取 $LABEL ($ARCH_T)..."
DOWNLOAD_OK=0

case "$DISTRO" in
    debian)
        MIRRORS="https://mirrors.tuna.tsinghua.edu.cn/lxc-images
https://mirrors.ustc.edu.cn/lxc-images
https://mirror.nju.edu.cn/lxc-images"
        for m in $MIRRORS; do
            BASE="$m/images/debian/$SUITE/$ARCH_T/default"
            DATE_DIR=$(wget -qO- "$BASE/" 2>/dev/null \
                | grep -oE '[0-9]{8}_[0-9]{2}%3A[0-9]{2}' | sort -r | head -n1)
            if [ -z "$DATE_DIR" ]; then
                echo "  $(echo "$m" | cut -d/ -f3) 无 $SUITE/$ARCH_T 索引，跳过"
                continue
            fi
            URL="$BASE/$DATE_DIR/rootfs.tar.xz"
            echo "  尝试: $URL"
            if wget -c -q "$URL" -O rootfs.tar.xz && [ -s rootfs.tar.xz ]; then
                DOWNLOAD_OK=1
                echo "  ✅ 下载完成: $(echo "$m" | cut -d/ -f3) ($(du -h rootfs.tar.xz | cut -f1))"
                break
            fi
            echo "  该镜像下载失败，尝试下一个"
        done
        ;;
    alpine)
        MIRRORS="https://mirrors.tuna.tsinghua.edu.cn/alpine
https://mirrors.ustc.edu.cn/alpine"
        for m in $MIRRORS; do
            BASE="$m/$SUITE/releases/$ARCH_A"
            FILE=$(wget -qO- "$BASE/" 2>/dev/null \
                | grep -oE "alpine-minirootfs-[0-9.]+-${ARCH_A}\.tar\.gz" | sort -rV | head -n1)
            if [ -z "$FILE" ]; then
                echo "  $(echo "$m" | cut -d/ -f3) 无 $SUITE/$ARCH_A 文件，跳过"
                continue
            fi
            URL="$BASE/$FILE"
            echo "  尝试: $URL"
            if wget -c -q "$URL" -O rootfs.tar.gz && [ -s rootfs.tar.gz ]; then
                DOWNLOAD_OK=1
                echo "  ✅ 下载完成: $(echo "$m" | cut -d/ -f3) ($(du -h rootfs.tar.gz | cut -f1))"
                break
            fi
            echo "  该镜像下载失败，尝试下一个"
        done
        ;;
esac

if [ "$DOWNLOAD_OK" -ne 1 ]; then
    echo "@@ERROR:所有镜像均下载失败，检查网络后重试"
    cd "$HOME" || true
    exit 6
fi

# ---- 解压 ----
# 直接在宿主解压：目标目录在私有 ext4 上，硬链接可用，不需要 proot。
# proot 的 ptrace 会把每个系统调用都拦一次，实测解压同一个 Debian 镜像 7 分钟还没写出文件，
# 而宿主 tar 只要几十秒。
echo "@@STAGE:解压 rootfs"
echo "解压 rootfs（宿主 tar，不经 proot）..."
EXTRACT_RC=0
if [ -s rootfs.tar.xz ]; then
    "$PREFIX/bin/xz" -dc "$ROOTFS_DIR/rootfs.tar.xz" \
        | "$PREFIX/bin/tar" xf - -C "$ROOTFS_DIR"
    EXTRACT_RC=$?
elif [ -s rootfs.tar.gz ]; then
    "$PREFIX/bin/tar" xzf "$ROOTFS_DIR/rootfs.tar.gz" -C "$ROOTFS_DIR"
    EXTRACT_RC=$?
else
    echo "@@ERROR:找不到 rootfs 归档文件"
    cd "$HOME" || true
    exit 7
fi

echo "解压退出码: $EXTRACT_RC"
if [ "$EXTRACT_RC" -ne 0 ]; then
    echo "⚠️ 解压返回 $EXTRACT_RC（设备节点/属主无法创建时会这样，继续检查完整性）"
fi

# 归档留到校验通过之后再删，失败时可以重试解压
rm -f rootfs.tar.xz rootfs.tar.gz
echo "✅ 解压完成"
}

# ---- 已有 rootfs ----
if [ "$MODE_FULL" -eq 0 ]; then
    # --config-only：复用已解压的 rootfs，只补 resolv.conf / 镜像源 / 启动脚本。
    # 用于上次安装被中断（rootfs 在了但没有 start-*.sh）的修复。
    echo "@@STAGE:检查已有 rootfs"
    if ! root_ok; then
        echo "@@ERROR:已有 rootfs 不完整，请重新安装"
        cd "$HOME" || true
        exit 9
    fi
    echo "复用已有 rootfs，跳过下载与解压"
    rm -f "$ROOTFS_DIR/rootfs.tar.xz" "$ROOTFS_DIR/rootfs.tar.gz"
elif root_ok && [ "$FORCE" -eq 0 ] && [ -f "$ROOTFS_DIR/start-${DISTRO}.sh" ]; then
    echo "@@STAGE:已存在"
    echo "检测到已有的 $LABEL，跳过下载"
    echo "@@INFO:start=$ROOTFS_DIR/start-${DISTRO}.sh"
    echo "@@DONE"
    exit 0
else
    do_full_install
    root_ok || { echo "@@ERROR:rootfs 不完整（校验未通过），请重试或换镜像"; exit 7; }
fi


# ---- 配置 ----
echo "@@STAGE:配置系统"
cd "$ROOTFS_DIR" || { echo "@@ERROR:无法进入 $ROOTFS_DIR"; exit 5; }

for d in etc usr bin lib sbin; do
    [ -e "$d" ] || echo "⚠️ 缺少顶层目录: $d（继续尝试配置）"
done

if [ ! -s etc/resolv.conf ] || ! grep -q '^nameserver' etc/resolv.conf 2>/dev/null; then
    mkdir -p etc
    rm -f etc/resolv.conf
    printf 'nameserver 223.5.5.5\nnameserver 119.29.29.29\n' > etc/resolv.conf
    echo "已写入 DNS 配置"
fi

case "$DISTRO" in
    debian)
        mkdir -p etc/apt
        rm -f etc/apt/sources.list
        cat > etc/apt/sources.list <<EOF
deb https://mirrors.tuna.tsinghua.edu.cn/debian/ ${SUITE} main contrib non-free non-free-firmware
EOF
        rm -f etc/apt/sources.list.d/debian.sources 2>/dev/null || true
        echo "已配置 Debian apt 源 ($SUITE)"
        if [ -f etc/locale.gen ] && [ ! -L etc/locale.gen ]; then
            grep -qx 'zh_CN.UTF-8 UTF-8' etc/locale.gen 2>/dev/null \
                || echo "zh_CN.UTF-8 UTF-8" >> etc/locale.gen
            echo "已启用 zh_CN.UTF-8 locale"
        fi
        ;;
    alpine)
        mkdir -p etc/apk
        rm -f etc/apk/repositories
        cat > etc/apk/repositories <<EOF
https://mirrors.tuna.tsinghua.edu.cn/alpine/${SUITE}/main
https://mirrors.tuna.tsinghua.edu.cn/alpine/${SUITE}/community
EOF
        echo "已配置 Alpine apk 源 ($SUITE)"
        ;;
esac

# ---- 启动脚本 ----
echo "@@STAGE:生成启动脚本"
START_SH="$ROOTFS_DIR/start-${DISTRO}.sh"
if [ "$DISTRO" = "debian" ]; then
    LOGIN_CMD="/bin/bash --login"
else
    LOGIN_CMD="/bin/sh --login"
fi

cat > "$START_SH" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
# ${LABEL} (${ARCH_T}) proot 启动脚本
#   \$0            → 进入交互式 shell
#   \$0 <命令...>  → 在容器内执行命令（如 \$0 apt update）

# 清除 termux-exec 的 LD_PRELOAD，避免 /usr/bin/env 路径被改写
unset LD_PRELOAD

# 从 App 进程（而不是终端会话）调用时 HOME 可能为空 / 为 "/"：SUROOT 会退化成 /.suroot，
# proot 接着去读只读的 / 建临时目录，报 "can't create glue rootfs"。这里钉死一次。
if [ -z "\$HOME" ] || [ ! -d "\$HOME" ]; then
    HOME=/data/data/com.termux/files/home
    export HOME
fi

# 自带的 proot-me 5.3.0 静态版。Termux 的 proot 5.1.107.102 在某些内核上 fork 会
# 死循环（clone 反复返回 -513），容器里执行任何外部命令都会永久挂起，所以不走它。
SUROOT="\$HOME/.suroot"
PROOT="\$SUROOT/bin/proot"
[ -x "\$PROOT" ] || PROOT="proot"
export PROOT_TMP_DIR="\$SUROOT/tmp/$DISTRO-$SUITE-$ARCH_T"
mkdir -p "\$PROOT_TMP_DIR"

if command -v pulseaudio >/dev/null 2>&1; then
    pulseaudio --kill  2>/dev/null
    pulseaudio --start 2>/dev/null
fi

ROOTFS_DIR="$ROOTFS_DIR"
TERMUX_PREFIX="\${PREFIX:-/data/data/com.termux/files/usr}"

COMMAND="\$PROOT"
COMMAND+=" -0"
COMMAND+=" -r \$ROOTFS_DIR"
COMMAND+=" -b /dev"
COMMAND+=" -b /proc"
COMMAND+=" -b /sys"
COMMAND+=" -b \$ROOTFS_DIR/root:/dev/shm"
# 应用没有存储权限时绑定会失败（proot 打印 warning 后继续），先探测再绑
if [ -r /sdcard ]; then
    COMMAND+=" -b /sdcard/:/mnt/sdcard/"
fi
COMMAND+=" -b \$TERMUX_PREFIX:/mnt/termux/"
COMMAND+=" -b /data/data/com.termux/files/home"
COMMAND+=" -w /root"
COMMAND+=" /usr/bin/env -i"
COMMAND+=" HOME=/root"
COMMAND+=" PATH=/usr/local/sbin:/usr/local/bin:/bin:/usr/bin:/sbin:/usr/sbin:/usr/games:/usr/local/games"
COMMAND+=" TERM=xterm-256color"
COMMAND+=" LANG=zh_CN.UTF-8"
COMMAND+=" $LOGIN_CMD"

if [ -z "\$1" ]; then
    exec \$COMMAND
else
    exec \$COMMAND -c "\$*"
fi
EOF
chmod +x "$START_SH"

SIZE=$(du -sh "$ROOTFS_DIR" 2>/dev/null | cut -f1)
echo "✅ 启动脚本: $START_SH"
echo "@@INFO:size=$SIZE"
echo "@@INFO:start=$START_SH"
cd "$HOME" || true
echo "@@STAGE:完成"
echo "@@DONE"
