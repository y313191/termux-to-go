#!/data/data/com.termux/files/usr/bin/bash
# 青龙面板 · Termux 原生部署（无 root、无容器）
#
# 为什么不用 proot 容器：本机实测容器里第一次 fork 就挂死（dpkg/apt 必然死锁，
# 只装 ca-certificates 也一样，RC=137），四次复现，proot 这条路在这台机器上不通。
# 原生路线踩过的坑都已在这里处理掉：
#   1) process.execPath 在 Termux 返回 /apex/.../linker64，青龙 fork 子进程时拿它当
#      解释器 → bad ELF magic。用 nodefix.js 预加载改回真 node；
#   2) sqlite3 官方不发 Android bionic 预编译包，node-pre-gyp 下载失败。安装时跳过
#      所有 postinstall，再塞入随 APK 分发的预编译 N-API 绑定（node_sqlite3.node）；
#   3) 青龙 shell/start.sh 只认 alpine/debian/ubuntu，改用 node 直跑 static/build/app.js；
#   4) 前端由 Express 自带托管，不需要 nginx。
#
# 用法：bash install.sh        可重复执行，已装好的部分会跳过。
set -o pipefail

QL="$HOME/.ql"                                  # 部署目录（数据、启动脚本、日志都在这）
DATA="$QL/data"
MARK="$QL/.provisioned"
QL_VERSION="2.24.0"
PORT=5700

step() { printf '\n\033[1;36m==> %s\033[0m\n' "$1"; }
info() { printf '    %s\n' "$1"; }
warn() { printf '\033[1;33m[注意] %s\033[0m\n' "$1"; }
die()  { printf '\n\033[1;31m[失败] %s\033[0m\n' "$1"; exit 1; }
have() { command -v "$1" >/dev/null 2>&1; }

[ -n "$PREFIX" ] || PREFIX=/data/data/com.termux/files/usr
[ -d "$PREFIX" ] || die "找不到 Termux 的 \$PREFIX（$PREFIX）"
export PREFIX
export PATH="$PREFIX/bin:$PATH"
mkdir -p "$QL" "$DATA" || die "无法创建 $QL"
cd "$QL" || die "无法进入 $QL"

Q="$PREFIX/lib/node_modules/@whyour/qinglong"   # 青龙装到 npm 全局目录
HERE=$(cd "$(dirname "$0")" && pwd)             # 本脚本与 node_sqlite3.node 同目录

printf '\033[1m青龙面板部署\033[0m  版本 %s · 端口 %s\n' "$QL_VERSION" "$PORT"

# ------------------------------------------------------------------ 1. 基础环境
step "[1/7] 检查基础环境"
if ! have node; then
    info "安装 Node.js（首包较大，请耐心等）…"
    pkg install -y nodejs || die "nodejs 安装失败"
fi
have node || die "node 仍不可用，先在终端里执行 pkg install nodejs"
NODE_V=$(node -v)
info "node $NODE_V"

# 青龙用 openssl 命令行生成随机串，pkg 里的 openssl 只有库
if ! have openssl; then
    info "安装 openssl-tool …"
    pkg install -y openssl-tool || warn "openssl 安装失败，面板部分功能可能报错"
fi
have npm || die "npm 不可用（pkg install nodejs 应自带 npm）"

# ------------------------------------------------------------------ 2. 下载青龙
step "[2/7] 下载青龙 $QL_VERSION"
if [ -f "$Q/static/build/app.js" ] && [ "$(node -p "require('$Q/package.json').version" 2>/dev/null)" = "$QL_VERSION" ]; then
    info "已是最新，跳过"
else
    # --ignore-scripts 是关键：sqlite3 的 postinstall 会调 node-pre-gyp 下载
    # android-arm64 根本不存在的预编译包，必然失败并中断整个安装
    npm install -g "@whyour/qinglong@$QL_VERSION" \
        --ignore-scripts --no-fund --no-audit --loglevel=error \
        || die "npm 安装失败（检查网络 / npm 源）"
fi
[ -f "$Q/static/build/app.js" ] || die "青龙没装完整：缺 static/build/app.js"

# ------------------------------------------------------------------ 3. sqlite3 原生绑定
step "[3/7] 写入 sqlite3 原生绑定"
[ -f "$HERE/node_sqlite3.node" ] || die "缺少 node_sqlite3.node（应与 install.sh 同目录）"
# 青龙有两份 sqlite3：主依赖 1.1.4 和 @keyv/sqlite 内嵌的 5.x，N-API 二进制通用。
# 但两者找文件的目录名不一样：1.1.4 认 napi-v6-android-arm64，5.x 认 node-v<ABI>-android-arm64，
# 所以两个目录都建，loader 才不用猜。
ARCH=$(node -p 'process.arch' 2>/dev/null || echo arm64)
ABI=$(node -p 'process.versions.modules' 2>/dev/null || echo 0)
COUNT=0
put_bin() {  # $1 = 目标目录；先写临时文件再 rename，避免覆盖正在被面板 mmap 的文件
    mkdir -p "$1" || return 0
    cp -f "$HERE/node_sqlite3.node" "$1/.node.tmp" && chmod 755 "$1/.node.tmp" \
        && mv -f "$1/.node.tmp" "$1/node_sqlite3.node"
}
while IFS= read -r d; do
    [ -d "$d/lib" ] || continue
    # 已有的 binding 子目录（arch 目录名随 node / sqlite3 版本变）逐一覆盖
    for b in "$d"/lib/binding/*/; do
        [ -d "$b" ] && put_bin "${b%/}"
    done
    put_bin "$d/lib/binding/napi-v6-android-$ARCH"
    put_bin "$d/lib/binding/node-v$ABI-android-$ARCH"
    COUNT=$((COUNT + 1))
    info "已写入 ${d#$PREFIX/lib/node_modules/}"
done <<EOF
$(find "$Q/node_modules" -maxdepth 4 -type d -name sqlite3 2>/dev/null)
EOF
[ "$COUNT" -gt 0 ] || die "没找到 sqlite3 模块，安装可能被中断了"

# 真的打开一次内存库，确认绑定能加载（不能只判断文件存在）
check_mod() {  # $1 = 模块目录，$2 = 显示名
    node -e "const s=require('$1');const db=new s.Database(':memory:');db.run('create table t(a)');db.close()" >/dev/null 2>&1 \
        || die "$2 的 sqlite3 绑定加载失败，请把终端里的报错发出来"
}
check_mod "$Q/node_modules/sqlite3" "青龙主依赖"
[ -d "$Q/node_modules/@keyv/sqlite/node_modules/sqlite3" ] \
    && check_mod "$Q/node_modules/@keyv/sqlite/node_modules/sqlite3" "@keyv/sqlite"
info "sqlite3 加载正常"

# ------------------------------------------------------------------ 4. 依赖预装
step "[4/7] 预装脚本依赖（Linux / node.js / python）"

# 4.1 Linux 编译库：青龙的「Linux 依赖」用 apt/apk，Termux 没有，只能手动映射成 pkg 包。
#     下面这些是 python 组装 lxml/Pillow 等带 C 扩展的包时编译所需的底层库。
#     gcc(→clang-21)/make/python(含头文件)/libxml2/libmagic/openssl/zlib 已在基础环境里。
info "安装编译依赖库（lxml / Pillow 等需要）…"
pkg install -y libxslt libjpeg-turbo libpng freetype 2>&1 | tail -1 || warn "编译库安装失败（不影响纯 Python 包）"

# 4.2 node.js 依赖：青龙默认用 pnpm 装，Termux 里没有 pnpm，改用 npm 全局装。
#     青龙跑 node 脚本时用 bash spawn，会继承面板的 NODE_PATH（run.sh 里已设置），
#     所以全局装的包能被 require 到。全部「已装则跳过」，可重复执行。
NODE_DEPS="axios crypto-js png-js jsdom moment date-fns qs tough-cookie json5 ws@7.4.3 jieba"
info "安装 node.js 依赖（npm 全局）…"
for dep in $NODE_DEPS; do
    pkg_name=${dep%@*}
    if [ -d "$PREFIX/lib/node_modules/$pkg_name" ]; then
        info "  ✓ $pkg_name 已装"
    else
        npm install -g "$dep" --no-fund --no-audit --loglevel=error \
            || warn "  ✗ $dep 安装失败"
    fi
done

# 4.3 python 依赖：青龙默认用系统 python3 + pip3，装到系统 site-packages 即可 import。
#     带 C 扩展的包（lxml/Pillow/canvas）会现场编译，clang 已有，较慢（单个几分钟）。
#     注：canvas 在本机装不上——它新版依赖 cryptography（构建期需要 Rust），Termux 没装 rust；
#     失败只 warn 不中断，绝大多数青龙脚本用不到 canvas（仅「生成验证码图」类场景需要）。
PY_DEPS="requests httpx pycryptodome Pillow lxml beautifulsoup4 pyquery rsa pyaes ping3 canvas PyExecJS"
info "安装 python 依赖（pip3，带 C 扩展的会编译，较慢）…"
for dep in $PY_DEPS; do
    if python3 -c "import importlib.util; exit(0 if importlib.util.find_spec('${dep%%[<=>!~]*}'.replace('-','_')) else 1)" 2>/dev/null; then
        info "  ✓ ${dep%%[<=>!~]*} 已装"
    else
        pip3 install --no-cache-dir "$dep" 2>&1 | tail -1 \
            || warn "  ✗ $dep 安装失败"
    fi
done

# ------------------------------------------------------------------ 5. 启动脚本
step "[5/7] 生成启动脚本"

# 青龙所有定时任务都写死 shell: '/bin/bash'，Android 没有 /bin 目录。nodefix.js 里虽然
# 也包了一层 child_process，但它对「没带 -r 预加载的子进程」无效（实测任务进程偶尔会这样），
# 所以这里直接把源码里的字面量改成 Termux 的 bash —— 一劳永逸，升级青龙后重跑本脚本即可。
BASH_BIN="$PREFIX/bin/bash"
PATCHED=0
for f in $(grep -rl "shell: '/bin/bash'" "$Q/static/build" 2>/dev/null); do
    sed -i "s#shell: '/bin/bash'#shell: '$BASH_BIN'#g" "$f" && PATCHED=$((PATCHED + 1))
done
info "任务 shell 已指向 $BASH_BIN（$PATCHED 个文件）"

# Termux 与 Linux 的两处硬差异，都在进程层抹平（不改青龙源码，升级不会被冲掉）
cat > "$QL/nodefix.js" <<'EOS'
// 由 install.sh 生成：抹平 Termux 与常规 Linux 的差异
//
// 1) process.execPath 是 /apex/.../linker64，青龙 fork 子进程时拿它当解释器 → bad ELF magic；
// 2) 所有定时任务都经 cross-spawn(..., { shell: "/bin/bash" }) 起子进程，Android 根本没有
//    /bin 目录 → spawn ENOENT（表现为任务一执行就 exit code 2）。
const REAL_NODE = "/data/data/com.termux/files/usr/bin/node";
const REAL_BASH = "/data/data/com.termux/files/usr/bin/bash";

if (process.execPath !== REAL_NODE) {
    try {
        Object.defineProperty(process, "execPath", {
            value: REAL_NODE, writable: true, configurable: true,
        });
    } catch (e) {}
}

const cp = require("child_process");
for (const fn of ["spawn", "spawnSync", "execFile", "execFileSync"]) {
    const orig = cp[fn];
    if (typeof orig !== "function") continue;
    cp[fn] = function (cmd) {
        if (cmd === "/bin/bash" || cmd === "/bin/sh") {
            cmd = REAL_BASH;
        }
        return orig.apply(this, arguments.length > 1
            ? [cmd].concat(Array.prototype.slice.call(arguments, 1))
            : [cmd]);
    };
}
EOS

cat > "$QL/run.sh" <<'EOS'
#!/data/data/com.termux/files/usr/bin/bash
# 由 install.sh 生成：前台启动青龙面板（关掉终端 = 面板停止）
PREFIX=${PREFIX:-/data/data/com.termux/files/usr}
Q="$PREFIX/lib/node_modules/@whyour/qinglong"
D="$HOME/.ql"
export PATH="$PREFIX/bin:$PATH"

# 单实例：重复启动会让 gRPC 子服务（5500）抢占端口，刷一屏 EADDRINUSE 报错
if (exec 3<>/dev/tcp/127.0.0.1/5700) 2>/dev/null; then
    exec 3>&- 2>/dev/null
    echo "青龙面板已在运行：http://127.0.0.1:5700（本标签可以直接关掉）"
    exit 0
fi

mkdir -p "$D/data"
cd "$Q" || { echo "青龙没装好：$Q"; exit 1; }
# 抽屉靠这个 pid 判断「运行中」（Android 会过滤 /proc/net，端口不一定看得见）
echo $$ > "$D/panel.pid"
echo "青龙面板启动中 … http://127.0.0.1:5700"
# NODE_PATH 让任务脚本 require 到 npm 全局装的包（青龙默认 pnpm 装，Termux 改 npm -g）
exec env TZ=Asia/Shanghai \
    NODE_PATH="$PREFIX/lib/node_modules" \
    QL_DIR="$Q" QL_DATA_DIR="$D/data" \
    node -r "$D/nodefix.js" static/build/app.js
EOS

chmod 755 "$QL/run.sh"

# 停止脚本：kill panel.pid 主进程，并兜底清掉它的直接子进程（worker）。
# 不依赖 pgrep -f（App 终端里 procps 对 /proc 可见性与 sshd 不同，匹配不到）。
cat > "$QL/stop.sh" <<'EOS'
#!/data/data/com.termux/files/usr/bin/bash
# 由 install.sh 生成：停止青龙面板（杀主进程 + 兜底清 worker 子进程）
D="$HOME/.ql"
if [ ! -s "$D/panel.pid" ]; then
    echo "青龙面板没在运行（没有 panel.pid）"
    exit 0
fi
ROOT=$(cat "$D/panel.pid")
# 先记下主进程的直接子进程，主进程退出后它们可能变孤儿，得提前拿 pid
CHILDREN=$(pgrep -P "$ROOT" 2>/dev/null)
# 优雅停止：SIGTERM 让青龙主进程自行清理
if kill -0 "$ROOT" 2>/dev/null; then
    kill "$ROOT" 2>/dev/null
fi
sleep 2
# 主进程没退干净就 SIGKILL
if kill -0 "$ROOT" 2>/dev/null; then
    kill -9 "$ROOT" 2>/dev/null
fi
# 兜底：worker 可能变成孤儿继续占着 5700，逐个清掉（再递归清它们的子进程）
for c in $CHILDREN; do
    [ -n "$c" ] && kill "$c" 2>/dev/null
done
sleep 1
for c in $CHILDREN; do
    [ -n "$c" ] && kill -9 "$c" 2>/dev/null
done
rm -f "$D/panel.pid"
echo "青龙面板已停止"
EOS
chmod 755 "$QL/stop.sh"

# 日志脚本：前台 tail -f 面板日志，Ctrl-C 退出不影响面板本身
cat > "$QL/log.sh" <<'EOS'
#!/data/data/com.termux/files/usr/bin/bash
# 由 install.sh 生成：实时查看青龙面板日志（Ctrl-C 退出，不影响面板）
LOG="$HOME/.ql/panel.log"
[ -f "$LOG" ] || { echo "还没有日志（面板尚未用后台方式启动过）：$LOG"; exit 1; }
echo "实时日志：$LOG（Ctrl-C 退出）"
tail -n 50 -f "$LOG"
EOS
chmod 755 "$QL/log.sh"

info "run.sh / stop.sh / log.sh / nodefix.js 就绪"

# ------------------------------------------------------------------ 6. 自检
step "[6/7] 自检"
info "安装目录：$QL"
info "数据目录：$DATA"
[ -d "$DATA/db" ] && info "已有数据库，登录信息会保留" || info "首次启动会引导创建管理员账号"

# ------------------------------------------------------------------ 7. 完成
step "[7/7] 完成"
touch "$MARK"
printf '\n  \033[1;32m青龙面板已部署\033[0m\n\n'
printf '  启动：  bash ~/.ql/run.sh   （或点抽屉里的「青龙面板」卡片）\n'
printf '  停止：  bash ~/.ql/stop.sh\n'
printf '  日志：  bash ~/.ql/log.sh\n'
printf '  地址：  http://127.0.0.1:5700\n'
printf '  数据：  ~/.ql/data\n\n'
printf '  提示：面板默认只监听本机；要局域网访问请自行改端口转发，并务必设置强密码。\n\n'
