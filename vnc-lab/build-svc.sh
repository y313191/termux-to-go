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
# 设备地址单一来源：tmp/adbp.sh 里那行 D=…（无线调试端口会变，别在两处各写一份）
if [ -z "${DEVICE:-}" ] && [ -f "$L/tmp/adbp.sh" ]; then
    DEVICE=$(sed -n 's/^D=//p' "$L/tmp/adbp.sh" | head -1)
fi
DEVICE=${DEVICE:-192.168.10.11:5555}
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
  # -- 让以 - 开头的模式（如 --agent ask）不被 grep 当成选项
  grep -q -- "$2" "$3" || { echo "!! 校验失败: $1 ($3)"; exit 1; }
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

# Linux 容器功能已整体下线（v26）：页面 / 安装脚本 / 内置 proot / manifest 声明都不许回流。
# 容器改由用户自己跑脚本安装，App 不再负责装 rootfs。
for gone in \
  "$L/ai-src/com/termux/app/ux/UxLinuxActivity.java" \
  "$DST/UxLinuxActivity.smali" \
  "$L/apk-i18n/assets/ux-rootfs-install.sh" \
  "$L/apk-i18n/assets/ux-desktop.sh" \
  "$L/apk-i18n/assets/proot-aarch64" ; do
  if [ -e "$gone" ]; then
    echo "!! 校验失败: Linux 容器残留文件 $gone"
    exit 1
  fi
done
ls "$DST" | grep -q '^UxLinuxActivity' \
  && { echo "!! 校验失败: smali 里还有 UxLinuxActivity 残留"; exit 1; }
grep -q 'UxLinuxActivity' "$L/apk-i18n/AndroidManifest.xml" \
  && { echo "!! 校验失败: manifest 仍声明 UxLinuxActivity"; exit 1; }
grep -rq 'UxLinuxActivity' "$DST/" \
  && { echo "!! 校验失败: 仍有代码引用 UxLinuxActivity"; exit 1; }
grep -rq 'suroot' "$DST/" \
  && { echo "!! 校验失败: 仍有代码引用 ~/.suroot"; exit 1; }

# 侧边栏（自动化抽屉）保留，但内容只剩外壳 —— 后续加功能时在这两个布局变体里加 ChildView
check "自动化抽屉" UxAutomationDrawer "$DST/UxAutomationDrawer.smali"
check "抽屉拉手" UxDrawerHandle "$DST/UxDrawerHandle.smali"
for lay in "$L/apk-i18n/res/layout/activity_termux.xml" \
           "$L/apk-i18n/res/layout-v22/activity_termux.xml"; do
  grep -q 'UxAutomationDrawer' "$lay" \
    || { echo "!! 校验失败: 抽屉面板缺失 ($lay)"; exit 1; }
  grep -q 'UxDrawerHandle' "$lay" \
    || { echo "!! 校验失败: 缺少拉手按钮 ($lay)"; exit 1; }
done

# 抽屉里的 OpenCode 卡片：点一下就在新终端标签里跑用户指定的安装命令
[ -f "$DST/UxOpenCodeIcon.smali" ] \
  || { echo "!! 校验失败: OpenCode 图标类缺失"; exit 1; }
[ -f "$DST/UxSessionLauncher.smali" ] \
  || { echo "!! 校验失败: 终端会话启动器缺失"; exit 1; }
check "OpenCode 图标引用" UxOpenCodeIcon "$DST/UxAutomationDrawer.smali"
check "OpenCode 安装命令" 'hope2333.github.io/repo/install.sh' "$DST/UxAutomationDrawer.smali"
grep -q -- '--install opencode' "$DST/UxAutomationDrawer.smali" \
  || { echo "!! 校验失败: 安装命令参数缺失"; exit 1; }
check "会话走 TermuxService" createTermuxSession "$DST/UxSessionLauncher.smali"
check "安装后停留标签" 'read -r _' "$DST/UxAutomationDrawer.smali"

# 长按选中文本 →「问 AI」：改的是原 APK 的 smali_classes2，不在 ai-src 里，必须盯住
[ -f "$DST/UxAskAi.smali" ] \
  || { echo "!! 校验失败: UxAskAi 类缺失"; exit 1; }
check "问 AI 走 opencode run" 'opencode run' "$DST/UxAskAi.smali"
# 只输出回答：stderr 必须被收进文件（否则终端里会冒出 "> build · <模型>" 横幅）
grep -qF '2>\"$D.err\"' "$DST/UxAskAi.smali" \
  || { echo "!! 校验失败: 问 AI 没把 stderr 收进文件"; exit 1; }
check "问 AI 用只读 agent" '--agent ask' "$DST/UxAskAi.smali"
check "问 AI 可自定义提问" 'setPositiveButton' "$DST/UxAskAi.smali"
TS_SEL="$L/apk-i18n/smali_classes2/com/termux/view/textselection/TextSelectionCursorController\$1.smali"
grep -q 'UxAskAi' "$TS_SEL" \
  || { echo "!! 校验失败: 长按菜单没接入问 AI"; exit 1; }
grep -q '问 AI' "$TS_SEL" \
  || { echo "!! 校验失败: 长按菜单缺少「问 AI」项"; exit 1; }

# 脚本签到（v33 框架 + v34 界面）已下线：cron 跑在 Termux 里、界面在工具页，
# 用户判定用不上，要求整体移除。反向校验：源码/smali/assets/启动钩子都不许回流。
for gone in \
  "$L/ai-src/com/termux/app/ux/UxSigninBoot.java" \
  "$L/ai-src/com/termux/app/ux/UxSigninPanel.java" \
  "$L/ai-src/com/termux/app/ux/UxSigninStore.java" ; do
  [ -e "$gone" ] && { echo "!! 校验失败: 签到残留文件 $gone"; exit 1; }
done
ls "$DST" | grep -q '^UxSignin' \
  && { echo "!! 校验失败: smali 里还有 UxSignin* 残留"; exit 1; }
grep -rq 'UxSignin' "$DST/" \
  && { echo "!! 校验失败: 仍有代码引用 UxSignin"; exit 1; }
[ -e "$L/apk-i18n/assets/ux-signin" ] \
  && { echo "!! 校验失败: assets 里还有 ux-signin"; exit 1; }
grep -q 'ux_tool_signin' "$DST/UxToolPage.smali" \
  && { echo "!! 校验失败: 工具页还挂着签到卡片"; exit 1; }

# 智能录制（v31）已下线：按控件录制不好用，用户要求移除。
# 它与坐标点击器不共享任何存储/浮条，唯一交集是同一个无障碍服务，所以删得干净。
# 反向校验：源码、smali、资源 id 上报都不许回流（回流会让点击器平白多收一份事件）。
for gone in \
  "$L/ai-src/com/termux/app/ux/UxSmartFlow.java" \
  "$L/ai-src/com/termux/app/ux/UxSmartStore.java" \
  "$L/ai-src/com/termux/app/ux/UxSmartPanel.java" ; do
  [ -e "$gone" ] && { echo "!! 校验失败: 智能录制残留文件 $gone"; exit 1; }
done
ls "$DST" | grep -q '^UxSmart' \
  && { echo "!! 校验失败: smali 里还有 UxSmart* 残留"; exit 1; }
grep -rq 'UxSmart' "$DST/" \
  && { echo "!! 校验失败: 仍有代码引用 UxSmart"; exit 1; }
grep -q 'flagReportViewIds' "$L/apk-i18n/res/xml/ux_click_service.xml" \
  && { echo "!! 校验失败: 无障碍配置又打开了 flagReportViewIds（只有智能录制需要）"; exit 1; }

# 经典点击器：录制层抬手判定 + 滑动回放
check "经典录制滑动" onCapturedSwipe "$DST/UxClickService.smali"
check "滑动点模型" isSwipe "$DST/UxClickStore\$Point.smali"
check "滑动 JSON 字段" '"dur"' "$DST/UxClickStore.smali"

# 重复类反向校验：HomeDashboardView / UxPageAnim / UxServicesPage 曾经在 classes9 和
# classes17 各有一份，dex 加载顺序 classes9 在前 → 改 ai-src 根本不生效（v29 前踩过）。
# 现在唯一来源是 ai-src（编译进 classes17），classes9 一旦又冒出副本就直接失败。
for dup in HomeDashboardView UxPageAnim UxServicesPage; do
  [ -f "$L/apk-i18n/smali_classes9/com/termux/app/ux/$dup.smali" ] \
    && { echo "!! 校验失败: $dup 又在 smali_classes9 出现（会盖住 ai-src 版本），请删除"; exit 1; }
  [ -f "$DST/$dup.smali" ] \
    || { echo "!! 校验失败: $dup 未从 ai-src 编译进 classes17"; exit 1; }
done

# 拉手可上下拖动：位置按比例持久化，否则换个屏幕/旋转就飘走
grep -q 'KEY_FRAC' "$DST/UxDrawerHandle.smali" \
  || { echo "!! 校验失败: 拉手缺少位置持久化"; exit 1; }
grep -q 'onTouchEvent' "$DST/UxDrawerHandle.smali" \
  || { echo "!! 校验失败: 拉手没有拖动逻辑"; exit 1; }

# 初始化自愈：Termux 上游 vim(9.2.1400-1) 的二进制链接了 libpixman-1 / libacl 却没声明依赖，
# 新环境解压完要自动补装，否则用户装完 vim 直接 CANNOT LINK EXECUTABLE。
check "依赖补齐类" UxDepSetup "$DST/UxDepSetup.smali"
check "缺库清单" libpixman "$DST/UxDepSetup.smali"
check "bootstrap 后就绪触发" UxDepSetup "$DST/UxBootstrapGate.smali"
check "进程启动触发" UxDepSetup "$DST/DefaultTermuxConfig.smali"

# VNC 鼠标拖动模式 + 真全屏（smali_classes9 是原 APK 的 VNC 客户端实现）
grep -q 'setMouseMode' "$L/apk-i18n/smali_classes9/com/termux/app/ux/vnc/VncSurfaceView.smali" \
  || { echo "!! 校验失败: VNC 缺少鼠标模式开关"; exit 1; }
grep -q 'handleMouseTouch' "$L/apk-i18n/smali_classes9/com/termux/app/ux/vnc/VncSurfaceView.smali" \
  || { echo "!! 校验失败: VNC 缺少鼠标拖动处理"; exit 1; }
grep -q 'mMouseButton' "$L/apk-i18n/smali_classes9/com/termux/app/ux/UxVncPage.smali" \
  || { echo "!! 校验失败: VNC 缺少鼠标模式按钮"; exit 1; }
grep -q 'toggleMouseMode' "$L/apk-i18n/smali_classes9/com/termux/app/ux/UxVncPage.smali" \
  || { echo "!! 校验失败: VNC 缺少鼠标模式切换"; exit 1; }
grep -q 'setVncFullscreen' "$L/apk-i18n/smali_classes9/com/termux/app/ux/UxShellActivity.smali" \
  || { echo "!! 校验失败: 全屏未联动隐藏远程页头部"; exit 1; }

# 青龙面板（抽屉 → 服务面板）：部署脚本单一来源是 vnc-lab/qinglong/，构建时同步进 assets
mkdir -p "$L/apk-i18n/assets/ux-qinglong"
cp -f "$L/qinglong/install.sh" "$L/apk-i18n/assets/ux-qinglong/install.sh"
cp -f "$L/qinglong/node_sqlite3.node" "$L/apk-i18n/assets/ux-qinglong/node_sqlite3.node"
[ -s "$L/apk-i18n/assets/ux-qinglong/install.sh" ] \
  || { echo "!! 同步青龙部署脚本失败"; exit 1; }
# sqlite3 预编译绑定约 2MB，少了它设备上必然要现编（node-addon-api 会撞 clang 报错）
[ -s "$L/apk-i18n/assets/ux-qinglong/node_sqlite3.node" ] \
  || { echo "!! 同步青龙 sqlite3 绑定失败"; exit 1; }
[ -f "$DST/UxQinglong.smali" ] || { echo "!! 校验失败: UxQinglong 类缺失"; exit 1; }
[ -f "$DST/UxQinglongIcon.smali" ] || { echo "!! 校验失败: UxQinglongIcon 类缺失"; exit 1; }
# 注意：smali 里中文是 \uXXXX 转义，校验只认方法名/路径这类 ASCII 特征
check "青龙卡片构建" qinglongCard "$DST/UxAutomationDrawer.smali"
check "青龙卡片点击" tapQinglong "$DST/UxAutomationDrawer.smali"
check "青龙状态刷新" refreshQinglong "$DST/UxAutomationDrawer.smali"
check "青龙解包路径" 'ux-qinglong' "$DST/UxQinglong.smali"
check "青龙绑定解包" 'node_sqlite3.node' "$DST/UxQinglong.smali"
check "青龙运行判定" '/proc/net/tcp' "$DST/UxQinglong.smali"
# 青龙监听 :::5700（IPv6），只在 tcp6 表里；Android 还可能过滤 /proc/net，需进程表兜底
check "青龙 IPv6 判定" '/proc/net/tcp6' "$DST/UxQinglong.smali"
check "青龙进程兜底" 'build/app.js' "$DST/UxQinglong.smali"
check "青龙 pid 判定" 'panel.pid' "$DST/UxQinglong.smali"
check "青龙部署目录" '\.ql' "$DST/UxQinglong.smali"
check "青龙停止命令" 'stop.sh' "$DST/UxQinglong.smali"
check "青龙日志命令" 'log.sh' "$DST/UxQinglong.smali"
check "青龙停止动作" stopQinglong "$DST/UxAutomationDrawer.smali"
check "青龙日志动作" showQinglongLog "$DST/UxAutomationDrawer.smali"
# 路线是 Termux 原生：脚本里不许再出现容器调用（容器在本机第一次 fork 就挂死，
# 结论见 AGENTS.md 5.5）。只认真正的命令行调用，避开注释里的踩坑记录。
grep -Eq '^[^#]*(proot|rootfs|unshare)' "$L/apk-i18n/assets/ux-qinglong/install.sh" \
  && { echo "!! 校验失败: 青龙安装脚本还在走容器路线"; exit 1; }
check "青龙跳过 postinstall" 'ignore-scripts' "$L/apk-i18n/assets/ux-qinglong/install.sh"
check "青龙 execPath 修正" 'nodefix.js' "$L/apk-i18n/assets/ux-qinglong/install.sh"
check "青龙启动入口" 'static/build/app.js' "$L/apk-i18n/assets/ux-qinglong/install.sh"
# 依赖预装（v36 后半）：三组都要在，缺失任一说明清单被误删
check "青龙依赖-Linux库" 'libxslt libjpeg-turbo libpng freetype' "$L/apk-i18n/assets/ux-qinglong/install.sh"
check "青龙依赖-node" 'axios crypto-js png-js jsdom' "$L/apk-i18n/assets/ux-qinglong/install.sh"
check "青龙依赖-python" 'requests httpx pycryptodome Pillow' "$L/apk-i18n/assets/ux-qinglong/install.sh"
check "青龙依赖-NODE_PATH" 'NODE_PATH=' "$L/apk-i18n/assets/ux-qinglong/install.sh"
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
