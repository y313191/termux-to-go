#!/usr/bin/env bash
# Termux To Go 定制版 — 唯一构建入口
# 用法: bash build-svc.sh [--no-install]
set -e
set -o pipefail

ROOT=/home/yi/WorkBuddy/2026-11-26-15-36-06
L=$ROOT/vnc-lab
JDK=$ROOT/jdk/bin
AJ=$ROOT/android-sdk/platforms/android-36/android.jar
BT=$ROOT/android-sdk/build-tools/36.0.0
ADB=$ROOT/android-sdk/platform-tools/adb
KS=$ROOT/termux-app/app/testkey_untrusted.jks
KSPASS=xrj45yWGLbsO7W0v
DEVICE=192.168.10.11:39003
OUT=$L/termux-uxsvc-signed.apk
PY=/home/yi/.workbuddy/binaries/python/versions/3.13.12/bin/python3

# 所有构建/调试垃圾统一放进 vnc-lab/tmp/, 不散落在工作区根目录。
TMP_ROOT=$L/tmp
mkdir -p "$TMP_ROOT/build" "$TMP_ROOT/jvm" "$TMP_ROOT/screenshots" "$TMP_ROOT/logs" "$TMP_ROOT/diag"

# apksigner 脚本内部调用 `java`，必须让 JDK 进入 PATH
export PATH="$JDK:$PATH"
export TMPDIR=$TMP_ROOT/jvm

BUILD=$(mktemp -d "$TMP_ROOT/build/build-XXXXXX")
cleanup() {
  if [ -n "$BUILD" ] && [ -d "$BUILD" ]; then
    "$PY" -c "import shutil,sys; shutil.rmtree(sys.argv[1], ignore_errors=True)" "$BUILD" 2>/dev/null || true
  fi
}
trap cleanup EXIT

echo "[1/7] 编译 stub..."
mkdir -p "$BUILD/stubs"
$JDK/javac -nowarn -encoding UTF-8 -source 8 -target 8 -cp "$AJ" -d "$BUILD/stubs" \
  $(find "$L/ai-stubs" -name '*.java')

echo "[2/7] 编译业务源码..."
mkdir -p "$BUILD/classes"
$JDK/javac -nowarn -encoding UTF-8 -source 8 -target 8 -cp "$AJ:$BUILD/stubs" -d "$BUILD/classes" \
  $(find "$L/ai-src" -name '*.java')

echo "[3/7] d8 转 dex (stub 不进 dex)..."
mkdir -p "$BUILD/dex"
$JDK/java -cp "$BT/lib/d8.jar" com.android.tools.r8.D8 \
  --lib "$AJ" --min-api 21 --output "$BUILD/dex" \
  $(find "$BUILD/classes" -name '*.class') >/dev/null 2>&1
[ -f "$BUILD/dex/classes.dex" ] || { echo "!! dex 生成失败"; exit 1; }

echo "[4/7] apktool 解码 dex 为 smali..."
(cd "$BUILD/dex" && zip -q "$BUILD/classes.apk" classes.dex)
$JDK/java -jar "$L/apktool.jar" d "$BUILD/classes.apk" -o "$BUILD/smali" -f -p "$L/apktool-framework" >/dev/null 2>&1
[ -d "$BUILD/smali/smali/com/termux/app/ux" ] || { echo "!! smali 解码失败"; exit 1; }

echo "[5/7] 注入 smali + 校验..."
DST=$L/apk-i18n/smali_classes17/com/termux/app/ux
mkdir -p "$DST"
cp -f "$BUILD/smali/smali/com/termux/app/ux/"*.smali "$DST/"

check() {
  grep -q "$2" "$3" || { echo "!! 校验失败: $1 ($3)"; exit 1; }
}
check "横屏坐标适配" adaptMarkerToScreen "$DST/UxClickOverlay.smali"
check "注入事件过滤" isInjectedEvent "$DST/UxClickService.smali"
check "单点循环配置" singleLoopForever "$DST/UxClickService.smali"
check "单点循环入口" applySingleLoop "$DST/UxClickService.smali"
check "菜单位置持久化" menuX "$DST/UxClickStore.smali"
check "菜单移动回调" onMenuMoved "$DST/UxClickService\$1.smali"
check "菜单图标宫格" GridIconView "$DST/UxClickOverlay.smali"
check "圆圈开关" setMarkerVisible "$DST/UxClickOverlay.smali"
check "圆圈开关持久化" showMarker "$DST/UxClickStore.smali"
check "权限项无障碍" accessOk "$DST/UxPermissionGuide.smali"
[ -f "$DST/UxTouchGuard.smali" ] || { echo "!! UxTouchGuard.smali 缺失"; exit 1; }

# 跳开屏广告功能
check "跳广告引擎" UxAdSkipEngine "$DST/UxAdSkipEngine.smali"
check "跳广告面板" UxAdSkipPanel "$DST/UxAdSkipPanel.smali"
check "跳广告存储" UxAdSkipStore "$DST/UxAdSkipStore.smali"
check "工具页入口" ux_tool_adskip "$DST/UxToolPage.smali"
check "服务事件接入" reloadAdSkip "$DST/UxClickService.smali"

grep -q 'canRetrieveWindowContent="true"' "$L/apk-i18n/res/xml/ux_click_service.xml" \
  || { echo "!! 校验失败: 无障碍窗口内容读取未开启"; exit 1; }

# Linux 容器（自动化侧边栏）
check "容器安装脚本" unpackInstaller "$DST/UxLinuxActivity.smali"
check "容器会话入口" createTermuxSession "$DST/UxLinuxActivity.smali"
grep -rq 'config-only' "$DST" \
  || { echo "!! 校验失败: 修复安装(--config-only) 未进 dex"; exit 1; }
check "自动化抽屉" UxAutomationDrawer "$DST/UxAutomationDrawer.smali"
for lay in "$L/apk-i18n/res/layout/activity_termux.xml" \
           "$L/apk-i18n/res/layout-v22/activity_termux.xml"; do
  grep -q 'UxAutomationDrawer' "$lay" \
    || { echo "!! 校验失败: 抽屉未替换为自动化面板 ($lay)"; exit 1; }
  grep -q 'UxDrawerHandle' "$lay" \
    || { echo "!! 校验失败: 缺少拉手按钮 ($lay)"; exit 1; }
done
check "抽屉拉手" UxDrawerHandle "$DST/UxDrawerHandle.smali"
grep -q 'UxLinuxActivity' "$L/apk-i18n/AndroidManifest.xml" \
  || { echo "!! 校验失败: UxLinuxActivity 未注册"; exit 1; }
[ -f "$L/apk-i18n/assets/ux-rootfs-install.sh" ] \
  || { echo "!! 校验失败: 安装脚本资产缺失"; exit 1; }
[ -f "$L/apk-i18n/assets/proot-aarch64" ] \
  || { echo "!! 校验失败: 内置 proot 缺失"; exit 1; }
[ "$(stat -c%s "$L/apk-i18n/assets/proot-aarch64")" -gt 1000000 ] \
  || { echo "!! 校验失败: 内置 proot 体积异常"; exit 1; }
grep -q 'proot-aarch64' "$DST/UxLinuxActivity.smali" \
  || { echo "!! 校验失败: 未引用内置 proot"; exit 1; }
grep -q 'PROOT_TMP_DIR' "$DST/UxLinuxActivity.smali" \
  || { echo "!! 校验失败: 旧启动脚本升级逻辑缺失"; exit 1; }
check "断链删除" isSymlink "$DST/UxLinuxActivity.smali"
grep -q 'usr/lib/os-release' "$DST/UxLinuxActivity.smali" \
  || { echo "!! 校验失败: rootfs 完整性判定未收紧"; exit 1; }
grep -q 'usr/lib/os-release' "$L/apk-i18n/assets/ux-rootfs-install.sh" \
  || { echo "!! 校验失败: 安装脚本完整性判定未收紧"; exit 1; }
grep -q 'PROOT_TMP_DIR' "$L/apk-i18n/assets/ux-rootfs-install.sh" \
  || { echo "!! 校验失败: 启动脚本模板未指向内置 proot"; exit 1; }
grep -q -- '--link2symlink' "$L/apk-i18n/assets/ux-rootfs-install.sh" \
  && { echo "!! 校验失败: 静态 proot 不支持 --link2symlink"; exit 1; }

# 拉手可上下拖动：位置按比例持久化，否则换个屏幕/旋转就飘走
grep -q 'KEY_FRAC' "$DST/UxDrawerHandle.smali" \
  || { echo "!! 校验失败: 拉手缺少位置持久化"; exit 1; }
grep -q 'onTouchEvent' "$DST/UxDrawerHandle.smali" \
  || { echo "!! 校验失败: 拉手没有拖动逻辑"; exit 1; }

# 远程桌面：Termux 原生（不进 proot）。Android 不让应用建硬链接、proot 又挡住 dbus
# 凭据传递，桌面只能跑在 Termux 侧，容器保持命令行用途。
[ -f "$L/apk-i18n/assets/ux-desktop.sh" ] \
  || { echo "!! 校验失败: 桌面安装脚本资产缺失"; exit 1; }
grep -q 'x11-repo' "$L/apk-i18n/assets/ux-desktop.sh" \
  || { echo "!! 校验失败: 桌面脚本未添加 x11 仓库"; exit 1; }
grep -q 'pkg install -y xfce4' "$L/apk-i18n/assets/ux-desktop.sh" \
  || { echo "!! 校验失败: 桌面脚本未安装 xfce4"; exit 1; }
grep -q 'bin/Xvnc' "$L/apk-i18n/assets/ux-desktop.sh" \
  || { echo "!! 校验失败: 桌面脚本未直接起 Xvnc"; exit 1; }
grep -q 'SecurityTypes None' "$L/apk-i18n/assets/ux-desktop.sh" \
  || { echo "!! 校验失败: 桌面脚本缺少无密码 VNC 参数"; exit 1; }
grep -q 'rfbport' "$L/apk-i18n/assets/ux-desktop.sh" \
  || { echo "!! 校验失败: 桌面脚本缺少监听端口"; exit 1; }
grep -q 'dbus-launch' "$L/apk-i18n/assets/ux-desktop.sh" \
  || { echo "!! 校验失败: 桌面脚本缺少 dbus 会话"; exit 1; }
grep -q -- '--link2symlink' "$L/apk-i18n/assets/ux-desktop.sh" \
  && { echo "!! 校验失败: 桌面脚本不应再用 proot"; exit 1; }
grep -q 'ux-desktop.sh' "$DST/UxLinuxActivity.smali" \
  || { echo "!! 校验失败: Java 未调用桌面脚本"; exit 1; }
# desktop-serve.sh 字符串在匿名类 UxLinuxActivity$18.smali 里（startDesktopServe 的线程体），
# 主文件 UxLinuxActivity.smali 里只有 "/.suroot/" 片段，所以这里 grep 整个 ux 目录。
grep -rq 'desktop-serve.sh' "$DST/" \
  || { echo "!! 校验失败: Java 未把桌面挂到 Termux 会话"; exit 1; }
grep -q 'XFCE4' "$DST/UxLinuxActivity.smali" \
  || { echo "!! 校验失败: 桌面卡片 UI 缺失"; exit 1; }

# 容器生命周期：只有点「进入容器」才起 proot；exit 之后清理容器残留并自动关掉标签页，
# 不能让用户以为容器还在后台跑，也不能残留 sshd/cron 之类的进程。
grep -q 'enter-' "$DST/UxLinuxActivity.smali" \
  || { echo "!! 校验失败: 容器入口包装脚本未生成"; exit 1; }
grep -q 'readlink' "$DST/UxLinuxActivity.smali" \
  || { echo "!! 校验失败: 容器退出后没有清理残留进程"; exit 1; }
# 会话看护跑在匿名类里（UxLinuxActivity$N$1.smali），所以这几个标记按整个 ux 目录 grep。
grep -rq 'removeFinishedSession' "$DST/" \
  || { echo "!! 校验失败: 容器会话结束不会自动关闭标签页"; exit 1; }
grep -rq 'pidsInRootfs' "$DST/" \
  || { echo "!! 校验失败: 缺少容器运行状态探测"; exit 1; }
true

echo "[6/7] apktool 构建 + apksigner 签名..."
$JDK/java -jar "$L/apktool.jar" b "$L/apk-i18n" -o "$BUILD/unsigned.apk" -f -p "$L/apktool-framework" 2>&1 | tail -20 | tee "$TMP_ROOT/logs/apktool-build.log"
[ -f "$BUILD/unsigned.apk" ] || { echo "!! apktool build 失败"; exit 1; }
$JDK/java -jar "$BT/lib/apksigner.jar" sign --ks "$KS" --ks-key-alias alias \
  --ks-pass pass:$KSPASS --key-pass pass:$KSPASS --out "$OUT" "$BUILD/unsigned.apk" 2>&1 | tail -20
[ -f "$OUT" ] || { echo "!! 签名失败"; exit 1; }
# apksigner 会在产物旁留下 .idsig，统一收进 tmp，根目录只保留最终 APK
if [ -f "$OUT.idsig" ]; then
  mv -f "$OUT.idsig" "$TMP_ROOT/build/termux-uxsvc-signed.apk.idsig"
fi
echo "产物: $OUT ($(du -h "$OUT" | cut -f1))"

if [ "$1" != "--no-install" ]; then
  echo "[7/7] 安装到 $DEVICE..."
  $ADB -s "$DEVICE" install --no-incremental -r "$OUT"
else
  echo "[7/7] 跳过安装 (--no-install)"
fi
echo "完成"
