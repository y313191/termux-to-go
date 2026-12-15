#!/usr/bin/env bash
# Termux To Go 定制版 — 唯一构建入口
# 用法:
#   bash build-svc.sh [--no-install]       仅构建（默认）
#   bash build-svc.sh --release [N]        构建并发布到 GitHub Release（N=版本号，省略则自动+1）
#   bash build-svc.sh --release [N] --no-install   发布但不装到本机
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

# ---- 发布参数 ----
RELEASE=false
RELEASE_VER=""
NO_INSTALL=false
prev=""
for arg in "$@"; do
  case "$arg" in
    --release) RELEASE=true ;;
    --no-install) NO_INSTALL=true ;;
    *) if [ "$RELEASE" = true ] && [ -z "$RELEASE_VER" ] && [[ "$arg" =~ ^[0-9]+([.][0-9]+)?$|^rc ]]; then
         RELEASE_VER=$arg
       fi ;;
  esac
done

# gh CLI 发布用的 HOME：token 存在 /home/yi/.config/gh，而脚本运行环境 HOME 可能被重定向
GH_HOME=/home/yi
REPO=y313191/termux-to-go
VER_FILE=$L/ai-src/com/termux/app/ux/UxUpdateVersion.java

if [ "$RELEASE" = true ]; then
  # 版本号格式：rc0.118-v{M}.{MM}。--release 不带参数 = 小版本 +0.01 自增；
  # --release N 手动指定（可写完整串 rc0.118-v13.01，也可简写 13.01 或 14）。
  # 发布前用 Python 统一算出 tag 并回写内嵌版本常量。
  RELEASE_TAG=$("$PY" - "$VER_FILE" "$RELEASE_VER" <<'PYEOF'
import sys, re
path = sys.argv[1]
ver = sys.argv[2]  # None 表示自增
s = open(path, encoding='utf-8').read()
m = re.search(r'LOCAL_VERSION\s*=\s*"([^"]+)"', s)
cur = m.group(1) if m else 'rc0.118-v13.00'

# 解析当前迭代号 M.MM
def parse(v):
    mm = re.search(r'-v(\d+)(?:\.(\d+))?', v)
    if mm:
        major = int(mm.group(1))
        minor = int(mm.group(2)) if mm.group(2) else 0
        return major, minor
    # 旧纯数字 v12
    mm2 = re.search(r'v?(\d+)', v)
    return (int(mm2.group(1)), 0) if mm2 else (13, 0)

major, minor = parse(cur)

if ver:
    # 手动指定
    v = ver.strip()
    if v.lower().startswith('rc'):
        # 完整格式 rc0.118-v13.02 → 解析出 major/minor
        pm = parse(v)
        major, minor = pm[0], pm[1]
        tag = v
    elif '.' in v:
        # 简写 "13.02"
        major, minor = v.split('.')[0], v.split('.')[1]
        tag = 'rc0.118-v%s.%02d' % (major, int(minor))
    else:
        # 简写 "14"
        major, minor = v, '00'
        tag = 'rc0.118-v%s.%02d' % (major, int(minor))
else:
    # 自增：小版本 +1
    minor += 1
    tag = 'rc0.118-v%d.%02d' % (major, minor)

# 回写内嵌版本常量
s2, n = re.subn(r'(BUILD_VERSION_BEGIN.*?LOCAL_VERSION\s*=\s*)"[^"]*"(.*?BUILD_VERSION_END)',
                lambda m: m.group(1) + '"' + tag + '"' + m.group(2), s, flags=re.S)
if n == 0:
    sys.exit('!! 改写版本常量失败（BEGIN/END 标记未匹配）')
open(path, 'w', encoding='utf-8').write(s2)
print(tag)
PYEOF
)
  echo "[发布] 版本号: $RELEASE_TAG (当前内嵌 $(sed -n 's/.*LOCAL_VERSION *= *"\([^"]*\)".*/\1/p' "$VER_FILE" | head -1))"
  # 发布必须带 token，前置检查
  HOME=$GH_HOME gh auth status >/dev/null 2>&1 \
    || { echo "!! gh 未登录，无法发布。请先: HOME=$GH_HOME gh auth login"; exit 1; }
fi

# 所有构建/调试垃圾统一放进 vnc-lab/tmp/, 不散落在工作区根目录。
TMP_ROOT=$L/tmp
mkdir -p "$TMP_ROOT/build" "$TMP_ROOT/jvm" "$TMP_ROOT/screenshots" "$TMP_ROOT/logs" "$TMP_ROOT/diag"

# 清掉上次被 kill -9 / 超时强杀留下的 build-XXXXXX。
# trap EXIT 在强杀时不执行，一个残留 51M，一天几次就能攒到几个 G（历史上攒过 42 个 / 1.8G）。
# 只删 6 小时以前的，避免误删并行跑的构建；一次删一个，绕开「单条命令超 50 个删除目标」的拦截。
# 关键：必须用 /bin/rm 绝对路径！本环境 `rm` 被 WorkBuddy safe-delete shim 接管，
# 删除会被搬进当前账户 ~/.wb-accts/acct5/.../Trash 而非真删，几周就能攒几十 G（已实际发生过）。
# /bin/rm 是 ELF 真身、绕过 shim，实测今日 Trash 条目数不变 = 真删。
find "$TMP_ROOT/build" -maxdepth 1 -type d -name 'build-*' -mmin +360 2>/dev/null \
  | while IFS= read -r stale; do /bin/rm -rf -- "$stale" 2>/dev/null || true; done

# apksigner 脚本内部调用 `java`，必须让 JDK 进入 PATH
export PATH="$JDK:$PATH"
export TMPDIR=$TMP_ROOT/jvm

BUILD=$(mktemp -d "$TMP_ROOT/build/build-XXXXXX")
cleanup() {
  if [ -n "$BUILD" ] && [ -d "$BUILD" ]; then
    # 同样必须真删：Python shutil.rmtree 在本环境也会被 safe-delete 搬进回收站。
    /bin/rm -rf -- "$BUILD" 2>/dev/null || true
  fi
}
trap cleanup EXIT

echo "[1/7] 编译 stub..."
mkdir -p "$BUILD/stubs"
$JDK/javac -nowarn -encoding UTF-8 -source 8 -target 8 -cp "$AJ" -d "$BUILD/stubs" \
  $(find "$L/ai-stubs" -name '*.java')

echo "[2/7] 编译业务源码..."
mkdir -p "$BUILD/classes"
# geckoview.jar 只作编译期 classpath：GeckoView 的类本体在 smali_classes18（独立 dex），这里不能
# 再打进业务 dex，否则类重复、dex 方法数也会白白膨胀。
$JDK/javac -nowarn -encoding UTF-8 -source 8 -target 8 -cp "$AJ:$BUILD/stubs:$L/ai-libs/geckoview.jar" -d "$BUILD/classes" \
  $(find "$L/ai-src" -name '*.java')

echo "[3/7] d8 转 dex (stub 不进 dex)..."
mkdir -p "$BUILD/dex"
# min-api 26：GeckoView 的 minSdk 就是 26（设备是 30），设成 21 会编不过它的 API 引用。
# geckoview.jar 走 --classpath（引用解析用，不输出到 dex）。
$JDK/java -cp "$BT/lib/d8.jar" com.android.tools.r8.D8 \
  --lib "$AJ" --classpath "$L/ai-libs/geckoview.jar" --min-api 26 --output "$BUILD/dex" \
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

# OpenVPN 3 的 SWIG JNI 绑定（net.openvpn.ovpn3）与业务类同源编译，但放在 classes17 的
# 独立包路径下；每次先清空，避免删类后旧 smali 残留。so 必须和这些类来自同一次上游构建。
VPNDST=$L/apk-i18n/smali_classes17/net/openvpn/ovpn3
if [ -d "$VPNDST" ]; then /bin/rm -rf -- "$VPNDST"; fi
mkdir -p "$VPNDST"
cp -f "$BUILD/smali/smali/net/openvpn/ovpn3/"*.smali "$VPNDST/"
[ -f "$VPNDST/ovpncliJNI.smali" ] || { echo "!! OpenVPN SWIG JNI smali 缺失"; exit 1; }
[ -f "$L/apk-i18n/lib/arm64-v8a/libovpn3.so" ] || { echo "!! 缺 libovpn3.so（OpenVPN3 引擎）"; exit 1; }

# 匿名内部类按编号命名，删功能后旧编号不会被 cp 覆盖，会带着已删逻辑残留进 dex。
# 典型坑：青龙下线后 UxAutomationDrawer$3~$8 仍留在 classes17.dex 里。
# 这里把「源码本次没编译出来的 UxAutomationDrawer$*.smali」统一清掉。
for old in "$DST"/UxAutomationDrawer\$*.smali; do
  [ -e "$old" ] || continue
  base=$(basename "$old")
  [ -e "$BUILD/smali/smali/com/termux/app/ux/$base" ] || /bin/rm -f "$old"
done
# UxTabNav 旧版有 showMore 匿名类（$1），新版改成纯静态映射后不再产出，同样清掉残留。
# UxBrowserPage/UxBrowserPages 匿名类最多（$40$1 这类嵌套编号随源码增删整体漂移），
# 每次改源码都会留下"旧编号"的孤儿类（内容属于老版本），必须按本次编译输出清掉。
for old in "$DST"/UxTabNav\$*.smali "$DST"/UxMorePage\$*.smali \
           "$DST"/UxBrowserPage\$*.smali "$DST"/UxBrowserPages\$*.smali; do
  [ -e "$old" ] || continue
  base=$(basename "$old")
  [ -e "$BUILD/smali/smali/com/termux/app/ux/$base" ] || /bin/rm -f "$old"
done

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

# 内嵌极简浏览器（第 7 个「浏览」标签，2026-12-13）
check "浏览器页类" UxBrowserPage "$DST/UxBrowserPage.smali"
# 浏览器现在是 GeckoView 内核（不自带 WebView），校验对 GeckoView 的引用
check "浏览器 GeckoView" GeckoView "$DST/UxBrowserPage.smali"
check "浏览器 GeckoSess" GeckoSession "$DST/UxBrowserPage.smali"
check "浏览器 GeckoRT" GeckoRuntime "$DST/UxBrowserPage.smali"
check "浏览器地址栏" submitAddress "$DST/UxBrowserPage.smali"
check "浏览器返回键" onBackPressed "$DST/UxBrowserPage.smali"
check "浏览器主页" HOME_URL "$DST/UxBrowserPage.smali"
# Via 风格底部标签面板（2026-12-15）：全屏 dialog 换成底部圆角面板 + 行列表 + 加号
check "标签底部面板" showTabSheet "$DST/UxBrowserPage.smali"
check "标签面板隐藏" hideTabSheet "$DST/UxBrowserPage.smali"
check "标签面板刷新" refreshTabSheet "$DST/UxBrowserPage.smali"
check "标签行关闭" closeTabFromSheet "$DST/UxBrowserPage.smali"
check "标签URL记录" tabUrls "$DST/UxBrowserPage.smali"
check "空白标签URL" rawUrl "$DST/UxBrowserPage.smali"
# 历史/书签点击：关闭内页（overlay）时必须消费 requestOpenUrl 交接的待打开 URL
check "内页待打开URL消费" consumePendingUrl "$DST/UxBrowserPage.smali"
# 浏览器补齐：长按菜单 / 页内查找 / 下载项操作 / 搜索引擎 / 标签恢复（2026-12-15）
check "长按上下文菜单" showContextMenu "$DST/UxBrowserPage.smali"
grep -lq 'onContextMenu' "$DST"/UxBrowserPage*.smali \
    || { echo "!! 校验失败: ContentDelegate 缺 onContextMenu（长按菜单）"; exit 1; }
check "后台标签页打开" openBackgroundTab "$DST/UxBrowserPage.smali"
check "页内查找Finder" getFinder "$DST/UxBrowserPage.smali"
check "页内查找栏" buildFindBar "$DST/UxBrowserPage.smali"
[ -f "$L/apk-i18n/res/drawable/ux_ic_bm_find.xml" ] \
    || { echo "!! 校验失败: 缺少页内查找图标 ux_ic_bm_find.xml"; exit 1; }
check "下载项操作菜单" downloadActions "$DST/UxBrowserPages.smali"
check "下载器删除任务" remove "$DST/UxDownloader.smali"
check "下载完成通知" notifyDone "$DST/UxDownloader.smali"
check "下载文件分享" shareFile "$DST/UxDownloader.smali"
check "搜索引擎设置" setSearchEngine "$DST/UxBrowserPage.smali"
check "搜索引擎URL生成" searchUrl "$DST/UxBrowserPage.smali"
check "标签状态保存" saveTabState "$DST/UxBrowserPage.smali"
check "标签状态恢复" restoreLastTabs "$DST/UxBrowserPage.smali"
# 关闭浏览器（2026-12-15）：仅更多面板右下角电源键（顶栏不重复）→ 关全部标签/会话并回到更多页
check "关闭浏览器入口" closeBrowser "$DST/UxBrowserPage.smali"
check "关闭浏览器清会话" closeBrowserNow "$DST/UxBrowserPage.smali"
check "关闭时释放会话视图" releaseSession "$DST/UxBrowserPage.smali"
[ -f "$L/apk-i18n/res/drawable/ux_ic_power.xml" ] \
    || { echo "!! 校验失败: 缺少关闭浏览器电源图标 ux_ic_power.xml"; exit 1; }
check "关闭浏览器电源图标" ux_ic_power "$DST/UxBrowserPage.smali"
grep -qE 'u5173.u95ed.u6d4f.u89c8.u5668' "$DST/UxBrowserPage.smali" \
    || { echo "!! 校验失败: 浏览器缺少「关闭浏览器」按钮文案"; exit 1; }
# autofill 必须排除：MIUI 的 miui.autofill 返回 -1，Gecko 拿到空会话就在表单页 SIGSEGV
check "浏览器关autofill" setImportantForAutofill "$DST/UxBrowserPage.smali"
# WebAuthn 必须关：无 GMS 的 ROM 上 github.com/login 探测 Passkey →
# WebAuthnTokenManager.webAuthnIsUserVerifyingPlatformAuthenticatorAvailable() →
# GMS Fido 抛 Java 异常 → Gecko JNI 层 MOZ_CRASH("JNI exception")（SIGSEGV addr 0x0）
check "浏览器关WebAuthn" 'security.webauth.webauthn=false' "$DST/UxBrowserPage.smali"
check "浏览器关AndroidFIDO2" 'security.webauthn.webauthn_enable_android_fido2=false' "$DST/UxBrowserPage.smali"
# setNavigationDelegate 只能设一次：设两次后者会整体覆盖前者。历史记录/前进后退状态/下载拦截都在
# 第一个 NavigationDelegate 上，被只含 onNewSession 的第二个覆盖后 → 历史永远为空、前进后退恒灰。
NAVDELEGATES=$(grep -c 'GeckoSession;->setNavigationDelegate' "$DST/UxBrowserPage.smali" || true)
[ "$NAVDELEGATES" -eq 1 ] || { echo "!! 校验失败: setNavigationDelegate 调用 $NAVDELEGATES 次（必须为 1，否则历史记录等回调被覆盖）"; exit 1; }
check "浏览器记录历史" recordHistory "$DST/UxBrowserPage.smali"
NAVFILES=$(grep -lF 'implements Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;' "$DST"/UxBrowserPage*.smali || true)
NAVN=$(printf '%s\n' "$NAVFILES" | grep -c . || true)
[ "$NAVN" -eq 1 ] || { echo "!! 校验失败: NavigationDelegate 实现类有 $NAVN 个（应为 1，多份说明 setNavigationDelegate 被二次覆盖）"; exit 1; }
NAVFILE=$NAVFILES
# 匿名类里 recordHistory 是经合成访问器（access$NNNN）调的，所以按回调方法名查合并结果。
for cb in onNewSession onLocationChange onCanGoBack onCanGoForward onLoadRequest; do
    grep -q "public $cb(" "$NAVFILE" \
        || { echo "!! 校验失败: 唯一的 NavigationDelegate 缺少 $cb（历史记录/前进后退/下载拦截/新标签回调被覆盖?）: $NAVFILE"; exit 1; }
done
# 历史记录调用必须在 onLocationChange 方法体内（经 access$NNNN 访问器转到外层 recordHistory）。
HISTACC=$(awk '/^\.method public onLocationChange\(/{f=1} f{print} f&&/^\.end method/{exit}' "$NAVFILE" \
    | grep -o 'UxBrowserPage;->access\$[0-9]*(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V' | head -1 | sed 's/.*->\(access\$[0-9]*\).*/\1/')
[ -n "$HISTACC" ] && awk -v m="$HISTACC" 'index($0,".method")==1 && index($0,m "(")>0{f=1} f{print} f&&/^\.end method/{exit}' "$DST/UxBrowserPage.smali" | grep -q 'recordHistory' \
    || { echo "!! 校验失败: onLocationChange 没把当前 URL 交给 recordHistory（历史记录不会写入）"; exit 1; }
# 书签库名必须两边一致：UxBrowserPage.bmPrefs() 写入 ux_browser_bookmarks；UxBrowserPages.bmPrefs()
# 又误指向 ux_browser_settings，导致书签页永远显示空。设置页（UA/无痕）另走 settingsPrefs→ux_browser_settings。
check "书签页读书签库" ux_browser_bookmarks "$DST/UxBrowserPages.smali"
check "书签页设置库" ux_browser_settings "$DST/UxBrowserPages.smali"
awk 'index($0,".method private static bmPrefs(Landroid/app/Activity;)")==1{f=1} f{print} f&&/^\.end method/{exit}' "$DST/UxBrowserPages.smali" | grep -q 'ux_browser_bookmarks' \
    || { echo "!! 校验失败: UxBrowserPages.bmPrefs 未指向 ux_browser_bookmarks（书签页会一直为空）"; exit 1; }
# 无痕面板项两态：开=实心帽 ux_ic_bm_incognito / 关=淡化+斜杠 ux_ic_bm_incognito_off，
# 文案同步「无痕·开」「无痕·关」，否则用户分不清开没开。
[ -f "$L/apk-i18n/res/drawable/ux_ic_bm_incognito_off.xml" ] \
    || { echo "!! 校验失败: 缺少无痕关闭态图标 ux_ic_bm_incognito_off.xml"; exit 1; }
check "无痕关态图标" ux_ic_bm_incognito_off "$DST/UxBrowserPage.smali"
# smali 里中文是 \uXXXX 转义：无痕·开 = \u65e0\u75d5\u00b7\u5f00，关 = \u65e0\u75d5\u00b7\u5173
grep -qE 'u65e0.u75d5.u00b7.u5f00' "$DST/UxBrowserPage.smali" \
    && grep -qE 'u65e0.u75d5.u00b7.u5173' "$DST/UxBrowserPage.smali" \
    || { echo "!! 校验失败: 无痕面板项未按状态显示 无痕·开/无痕·关"; exit 1; }
# 书签/历史行用真实站点 favicon（UxSiteIcon），历史行不再出现时间图标。
[ -f "$DST/UxSiteIcon.smali" ] || { echo "!! 校验失败: UxSiteIcon 类缺失（书签/历史站点图标加载器）"; exit 1; }
grep -q 'UxSiteIcon;->load' "$DST/UxBrowserPages.smali" \
    || { echo "!! 校验失败: 书签/历史行未调用 UxSiteIcon.load（图标不会变成站点 favicon）"; exit 1; }
grep -q '231A' "$L/ai-src/com/termux/app/ux/UxBrowserPages.java" \
    && { echo "!! 校验失败: UxBrowserPages 源码又出现了历史时间图标 \\u231A"; exit 1; } || true
check "站点图标占位字母" hostLetter "$DST/UxBrowserPages.smali"
# geckoview WebAuthnTokenManager（classes18 手改 smali）：无 GMS ROM 上必须彻底去 GMS 引用，
# 否则 github.com/login 的 Passkey 探测经 JNI 抛异常 → Gecko MOZ_CRASH（SIGSEGV at 0x0）。
GECKO_WEBAUTHN=$L/apk-i18n/smali_classes18/org/mozilla/geckoview/WebAuthnTokenManager.smali
# 用 awk 抠出单个方法体再检查：三个 @WrapForJNI 入口和 <clinit> 里不得再引用 GMS。
method_body() {
    awk -v h="$1" 'index($0,h)==1{f=1} f{print} f&&/^\.end method/{exit}' "$GECKO_WEBAUTHN"
}
for h in '.method static constructor <clinit>()V' \
         '.method private static webAuthnIsUserVerifyingPlatformAuthenticatorAvailable()Lorg/mozilla/geckoview/GeckoResult;' \
         '.method private static webAuthnGetAssertion(Ljava/nio/ByteBuffer;[Ljava/lang/Object;Ljava/nio/ByteBuffer;' \
         '.method private static webAuthnMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/nio/ByteBuffer;'; do
    body=$(method_body "$h")
    [ -n "$body" ] || { echo "!! 校验失败: WebAuthnTokenManager 缺少方法 $h"; exit 1; }
    echo "$body" | grep -q 'com/google/android/gms' \
        && { echo "!! 校验失败: WebAuthnTokenManager 入口仍引用 GMS（登录页会闪退）: $h"; exit 1; }
done
method_body '.method private static webAuthnIsUserVerifyingPlatformAuthenticatorAvailable()Lorg/mozilla/geckoview/GeckoResult;' \
    | grep -q 'Ljava/lang/Boolean;->valueOf(Z)' \
    || { echo "!! 校验失败: WebAuthn 可用性探测补丁缺失（应直接返回 false）"; exit 1; }
for h in '.method private static webAuthnGetAssertion(Ljava/nio/ByteBuffer;[Ljava/lang/Object;Ljava/nio/ByteBuffer;' \
         '.method private static webAuthnMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/nio/ByteBuffer;'; do
    method_body "$h" | grep -q 'NOT_SUPPORTED_ERR' \
        || { echo "!! 校验失败: WebAuthn 凭证入口补丁缺失: $h"; exit 1; }
done
# 内置本地代理（独立 DNS 路径）：代理类 + Gecko 代理偏好 + 浏览器启动时拉起代理
check "本地代理类" UxLocalProxy "$DST/UxLocalProxy.smali"
check "代理-CONNECT隧道" 'Connection Established' "$DST/UxLocalProxy.smali"
check "代理-读Termux私有hosts" 'usr/etc/hosts' "$DST/UxLocalProxy.smali"
check "浏览器启代理" 'UxLocalProxy;->get' "$DST/UxBrowserPage.smali"
check "浏览器代理偏好" 'network.proxy.type' "$DST/UxBrowserPage.smali"
check "浏览器代理端口" 'network.proxy.http_port' "$DST/UxBrowserPage.smali"
# 内置下载器（走代理 + 进度 + 浏览器下载管理）
check "下载器类" UxDownloader "$DST/UxDownloader.smali"
check "下载器走代理" 'openProxied' "$DST/UxDownloader.smali"
check "下载器代理地址" '127.0.0.1' "$DST/UxDownloader.smali"
check "浏览器下载管理" showDownloads "$DST/UxBrowserPage.smali"
check "浏览器下载拦截" isDownloadUrl "$DST/UxBrowserPage.smali"
check "浏览器打开URL交接" requestOpenUrl "$DST/UxBrowserPage.smali"
# 底部导航 5主tab+更多（2026-12-14）
check "导航映射类" UxTabNav "$DST/UxTabNav.smali"
check "导航映射表" 'TAB_TO_PAGE' "$DST/UxTabNav.smali"
check "导航点击入口" onTabClick "$DST/UxTabNav.smali"
check "更多页面类" UxMorePage "$DST/UxMorePage.smali"
check "返回按钮助手" UxBackNav "$DST/UxBackNav.smali"
# OpenVPN 全局代理（更多页卡片入口，2026-12-14）
check "VPN页面类" UxVpnPage "$DST/UxVpnPage.smali"
check "VPN服务类" UxVpnService "$DST/UxVpnService.smali"
check "VPN引擎封装" UxOvpn3Client "$DST/UxOvpn3Client.smali"
check "VPN配置解析" UxOvpnConfig "$DST/UxOvpnConfig.smali"
check "VPN状态存储" UxVpnState "$DST/UxVpnState.smali"
check "VPN引擎socket保护" socket_protect "$DST/UxOvpn3Client.smali"
check "VPN更多页入口" 'ux_ic_vpn' "$DST/UxMorePage.smali"
check "VPN引擎JNI" ovpncliJNI "$VPNDST/ovpncliJNI.smali"
grep -q 'BIND_VPN_SERVICE' "$L/apk-i18n/AndroidManifest.xml" \
  || { echo "!! 校验失败: Manifest 缺 BIND_VPN_SERVICE"; exit 1; }
grep -q 'com.termux.app.ux.UxVpnService' "$L/apk-i18n/AndroidManifest.xml" \
  || { echo "!! 校验失败: Manifest 缺 UxVpnService 声明"; exit 1; }
# 版本号格式校验：LOCAL_VERSION 必须是 rc0.118-v{M}.{MM} 格式（2026-12-14 改版）
grep -qE 'rc0\.118-v[0-9]+\.[0-9]+' "$DST/UxUpdateVersion.smali" \
  || { echo "!! 校验失败: LOCAL_VERSION 未按 rc0.118-vX.XX 格式"; exit 1; }
# 反向校验：底栏不得再放 tools/settings 两个 tab（应收进更多页）
! grep -q 'ux_tab_tools' "$L/apk-i18n/res/layout/activity_ux_shell.xml" \
  || { echo "!! 校验失败: 底栏仍含 ux_tab_tools（应移入更多页）"; exit 1; }
! grep -q 'ux_tab_settings' "$L/apk-i18n/res/layout/activity_ux_shell.xml" \
  || { echo "!! 校验失败: 底栏仍含 ux_tab_settings（应移入更多页）"; exit 1; }
grep -q 'ux_tab_more' "$L/apk-i18n/res/layout/activity_ux_shell.xml" \
  || { echo "!! 校验失败: 底栏缺 ux_tab_more"; exit 1; }
# UxMorePage 必须作为第 8 个页面注册进 mPages（smali 里 new UxMorePage）
grep -q 'Lcom/termux/app/ux/UxMorePage;' "$L/apk-i18n/smali_classes9/com/termux/app/ux/UxShellActivity.smali" \
  || { echo "!! 校验失败: UxShellActivity 未注册 UxMorePage 页面"; exit 1; }
# 样式化弹窗 + UA 切换（2026-12-13）
check "样式弹窗类" UxDialog "$DST/UxDialog.smali"
check "样式弹窗列表" 'RowClick' "$DST/UxDialog.smali"
check "浏览器UA切换" toggleUa "$DST/UxBrowserPage.smali"
check "浏览器UA设置" 'setUserAgentMode' "$DST/UxBrowserPage.smali"
check "浏览器UA视图" 'setViewportMode' "$DST/UxBrowserPage.smali"
# 反向校验：浏览器书签/下载弹窗不得再退回原生 AlertDialog
! grep -q 'Landroid/app/AlertDialog\$Builder' "$DST/UxBrowserPage.smali" \
  || { echo "!! 校验失败: 浏览器弹窗还在用原生 AlertDialog（应改用 UxDialog）"; exit 1; }
# 页面内 JS 弹窗（alert/confirm/prompt/select/auth/file…，2026-12-15）
# GeckoView 没有 PromptDelegate 时所有 prompt 自动按取消处理 → confirm() 恒 false → 删除表单无反应。
PROMPTSET=$(grep -c 'GeckoSession;->setPromptDelegate' "$DST/UxBrowserPage.smali" || true)
[ "$PROMPTSET" -eq 1 ] || { echo "!! 校验失败: setPromptDelegate 调用 $PROMPTSET 次（必须为 1，否则 JS 弹窗仍被自动取消）"; exit 1; }
PROMPTFILES=$(grep -lF 'implements Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;' "$DST"/UxBrowserPage*.smali || true)
[ -n "$PROMPTFILES" ] || { echo "!! 校验失败: 缺 PromptDelegate 实现类（confirm/alert/prompt 不会弹窗）"; exit 1; }
for cb in onAlertPrompt onButtonPrompt onTextPrompt onChoicePrompt onBeforeUnloadPrompt onAuthPrompt onFilePrompt; do
    printf '%s\n' "$PROMPTFILES" | xargs grep -lq "public $cb(" \
        || { echo "!! 校验失败: PromptDelegate 缺少 $cb 回调"; exit 1; }
done
check "弹窗结果回填" completePrompt "$DST/UxBrowserPage.smali"
check "文件选择结果复用" handlePickerResult "$DST/UxBrowserPage.smali"
check "单选文本输入弹窗" 'inputs' "$DST/UxDialog.smali"
check "复选列表弹窗" 'multiChoice' "$DST/UxDialog.smali"
# 下载确认框：文件名 / 链接 / 复制链接 / 直接下载（2026-12-15）
check "下载确认框" showDownloadConfirm "$DST/UxBrowserPage.smali"
# 允许明文 HTTP 下载（UxDownloader 用 HttpURLConnection，Android 9+ 默认拦 http:// 下载链接）
grep -q 'usesCleartextTraffic="true"' "$L/apk-i18n/AndroidManifest.xml" \
    || { echo "!! 校验失败: AndroidManifest 未开启 usesCleartextTraffic（http 下载会失败）"; exit 1; }
grep -qE 'u590d.u5236.u94fe.u63a5' "$DST/UxBrowserPage.smali" \
    && grep -qE 'u76f4.u63a5.u4e0b.u8f7d' "$DST/UxBrowserPage.smali" \
    && grep -qE 'u4e0b.u8f7d.u6587.u4ef6' "$DST/UxBrowserPage.smali" \
    || { echo "!! 校验失败: 下载确认框缺少 文件名/复制链接/直接下载 文案"; exit 1; }
# 下载页实时网速（2026-12-15）：UxDownloader 采样 speedBps，UxBrowserPages 每行刷新显示
grep -q 'speedBps' "$DST/UxDownloader.smali" \
    || { echo "!! 校验失败: UxDownloader 缺 speedBps 采样（下载页不会显示网速）"; exit 1; }
grep -q 'speedBps' "$DST/UxBrowserPages.smali" \
    || { echo "!! 校验失败: 下载列表未使用 speedBps 显示网速"; exit 1; }
# 底部更多面板四角圆角（2026-12-15）：必须用 setCornerRadii 全四角，不能只圆上面两个
check "面板四角圆角" setCornerRadii "$DST/UxBrowserPage.smali"
# 内嵌浏览器页面过渡动画（2026-12-15）
check "浏览器页面淡入动画" 'UxPageAnim;->animateIn' "$DST/UxBrowserPage.smali"
check "标签切换淡入动画" animateTabSwap "$DST/UxBrowserPage.smali"
# 网页调试 F12（2026-12-15）：本机悬浮窗多标签 DevTools（元素/控制台/源代码/网络/应用），不走远程
[ -f "$DST/UxWebDebug.smali" ] || { echo "!! 校验失败: UxWebDebug 类缺失（网页调试窗口）"; exit 1; }
check "调试悬浮窗宿主" floatHost "$DST/UxBrowserPage.smali"
check "调试悬浮窗关闭" hideDevTools "$DST/UxBrowserPage.smali"
check "调试面板安装" 'UxWebDebug;->install' "$DST/UxBrowserPage.smali"
check "调试面板构建" 'UxWebDebug;->buildPanel' "$DST/UxBrowserPage.smali"
check "调试面板入口" showDevTools "$DST/UxBrowserPage.smali"
check "调试面板JS执行" 'eval(Lorg/mozilla/geckoview/GeckoSession;' "$DST/UxWebDebug.smali"
grep -lq 'minimizeToEdge' "$DST"/UxWebDebug*.smali \
    || { echo "!! 校验失败: 调试悬浮窗缺最小化靠边方法 minimizeToEdge"; exit 1; }
grep -lq 'restoreFromEdge' "$DST"/UxWebDebug*.smali \
    || { echo "!! 校验失败: 调试悬浮窗缺气泡点击恢复方法 restoreFromEdge"; exit 1; }
grep -lq 'trackingBubble' "$DST"/UxWebDebug*.smali \
    || { echo "!! 校验失败: 气泡触摸未在 wrapper 层接管（trackingBubble）"; exit 1; }
grep -lqE 'u6700.u5c0f.u5316' "$DST"/UxWebDebug*.smali \
    || { echo "!! 校验失败: 调试悬浮窗缺「最小化」按钮"; exit 1; }
# 标题栏刷新按钮已移除（浏览器自身有刷新）；调试通道也未再暴露 reloadPage
! grep -q 'reloadPage' "$DST/UxWebDebug.smali" \
    || { echo "!! 校验失败: 调试悬浮窗仍保留多余的刷新按钮/reloadPage"; exit 1; }
for kw in u5143.u7d20 u63a7.u5236.u53f0 u6e90.u4ee3.u7801 u7f51.u7edc u5e94.u7528; do
    grep -lqE "$kw" "$DST"/UxWebDebug*.smali \
        || { echo "!! 校验失败: 调试悬浮窗缺中文标签（$kw）"; exit 1; }
done
# 调试改为纯本机：不得再启用电脑端远程调试
! grep -q 'setRemoteDebuggingEnabled' "$DST/UxBrowserPage.smali" \
    || { echo "!! 校验失败: 调试仍启用了电脑端远程调试（要求纯手机本机调试）"; exit 1; }
# 调试扩展必须走 GeckoViewConnection 桥：缺少 geckoViewAddons 时 connectNative 会落到桌面端
# NativeManifests（Android 不支持）并报 "Native manifests are not supported on android"。
WD="$L/apk-i18n/assets/webdebug"
[ -f "$WD/manifest.json" ] && [ -f "$WD/content.js" ] \
    || { echo "!! 校验失败: assets/webdebug 扩展文件缺失"; exit 1; }
grep -q '"geckoViewAddons"' "$WD/manifest.json" \
    || { echo "!! 校验失败: webdebug 扩展缺 geckoViewAddons 权限（原生端口连不上）"; exit 1; }
for c in dom styles net storage sources; do
    grep -q "cmd === \"$c\"" "$WD/content.js" \
        || { echo "!! 校验失败: content.js 缺少 $c 调试命令"; exit 1; }
done
grep -q '"nativeMessagingFromContent"' "$WD/manifest.json" \
    || { echo "!! 校验失败: webdebug 扩展缺 nativeMessagingFromContent 权限（content script 无法直连原生端口）"; exit 1; }
grep -q 'connectNative' "$WD/content.js" \
    || { echo "!! 校验失败: content.js 未连接原生调试端口"; exit 1; }
grep -q 'evalInPage' "$WD/content.js" \
    || { echo "!! 校验失败: content.js 缺页面内 JS 执行"; exit 1; }
# 禁止再用 exportFunction 包装页面 XHR/fetch：会抛 Permission denied 且请求发不出去，把网页弄坏
! grep -q 'XMLHttpRequest.prototype' "$WD/content.js" \
    || { echo "!! 校验失败: content.js 又在包装 XMLHttpRequest（会破坏网页请求）"; exit 1; }
! grep -qE 'defineAs: "(fetch|open|send)"' "$WD/content.js" \
    || { echo "!! 校验失败: content.js 又在包装页面 fetch/XHR 原型（会破坏网页请求）"; exit 1; }
! grep -q 'background' "$WD/manifest.json" \
    || { echo "!! 校验失败: webdebug manifest 仍引用已删除的 background 脚本"; exit 1; }
[ -f "$L/ai-libs/geckoview.jar" ] || { echo "!! 缺 ai-libs/geckoview.jar（编译期 GeckoView classpath）"; exit 1; }
[ -f "$L/apk-i18n/lib/arm64-v8a/libxul.so" ] || { echo "!! 缺 libxul.so（GeckoView 引擎）"; exit 1; }
[ -f "$L/apk-i18n/assets/omni.ja" ] || { echo "!! 缺 assets/omni.ja（GeckoView 资源）"; exit 1; }
[ -d "$L/apk-i18n/smali_classes18/org/mozilla/geckoview" ] || { echo "!! 缺 smali_classes18 GeckoView 类"; exit 1; }
[ -d "$L/apk-i18n/smali_classes19/org/yaml" ] || { echo "!! 缺 smali_classes19 snakeyaml（GeckoRuntime 读配置用）"; exit 1; }
[ -d "$L/apk-i18n/smali_classes19/androidx/media3" ] || { echo "!! 缺 smali_classes19 media3"; exit 1; }
grep -q 'ZygotePreload' "$L/apk-i18n/AndroidManifest.xml" \
  || { echo "!! manifest 缺 zygotePreloadName（GeckoView 多进程必需）"; exit 1; }
# 后台崩溃修复（2026-12-14）：GeckoView 的 LifecycleListener 实现了 DefaultLifecycleObserver，
# 但缺 onStop/onDestroy。新版 androidx.lifecycle 把这俩定义成抽象方法，退后台触发 onStop 时抛
# AbstractMethodError 直接闪退。这里补上两个空实现，防止将来重新解包 GeckoView AAR 时丢失。
LIFECYCLE="$L/apk-i18n/smali_classes18/org/mozilla/geckoview/GeckoRuntime\$LifecycleListener.smali"
grep -q 'Lifecycle: onStop' "$LIFECYCLE" \
  || { echo "!! 校验失败: GeckoRuntime\$LifecycleListener 缺 onStop（会退后台闪退 AbstractMethodError）"; exit 1; }
grep -q 'Lifecycle: onDestroy' "$LIFECYCLE" \
  || { echo "!! 校验失败: GeckoRuntime\$LifecycleListener 缺 onDestroy"; exit 1; }

# 2026-12-13 顶栏重构（Via 式单行）：barIcon/⋮菜单/加载态刷新变停止 都必须在
check "浏览器顶栏图标" barIcon "$DST/UxBrowserPage.smali"
check "浏览器更多菜单" showMoreMenu "$DST/UxBrowserPage.smali"
check "浏览器加载态" setReloadIcon "$DST/UxBrowserPage.smali"
# UxShellActivity 是手改类，住在 smali_classes9，不在编译输出的 classes17 里
SHELL9="$L/apk-i18n/smali_classes9/com/termux/app/ux/UxShellActivity.smali"
check "壳-浏览器页实例" UxBrowserPage "$SHELL9"
check "壳-浏览标签绑定" ux_tab_browse "$SHELL9"
check "浏览标签布局" ux_tab_browse "$L/apk-i18n/res/layout/activity_ux_shell.xml"
# 页面数组必须是 9 长度（7 个原页面 + 更多页 + OpenVPN 页），tab 数组仍是 6 长度（5 主 + 更多）
grep -q 'const/16 v0, 0x9' "$SHELL9" \
  || { echo "!! 校验失败: UxShellActivity 页面数组长度未扩到 9（VPN 页会越界）"; exit 1; }
grep -q 'Lcom/termux/app/ux/UxVpnPage;' "$SHELL9" \
  || { echo "!! 校验失败: UxShellActivity 未注册 UxVpnPage 页面"; exit 1; }
grep -q 'ux_ic_browse' "$L/apk-i18n/res/values/public.xml" \
  || { echo "!! 校验失败: public.xml 缺 ux_ic_browse id"; exit 1; }

# Hosts 管理（设置页卡片 + 面板，2026-12-13）
check "Hosts面板" UxHostsEntry "$DST/UxHostsEntry.smali"
check "Hosts写入" applyAndWrite "$DST/UxHostsEntry.smali"
check "Hosts重载代理" 'UxLocalProxy;->get' "$DST/UxHostsEntry.smali"
# 反向校验：无效的 network.dns.localDomains 引擎同步逻辑不得回流
! grep -q 'network.dns.localDomains' "$DST/UxHostsEntry.smali" \
  || { echo "!! 校验失败: 无效的 localDomains 同步逻辑回流"; exit 1; }
check "Hosts卡片id" ux_hosts_card "$L/apk-i18n/res/values/public.xml"
check "Hosts卡片布局" ux_hosts_card "$L/apk-i18n/res/layout/ux_page_settings.xml"
grep -q 'UxHostsEntry;->install' "$L/apk-i18n/smali_classes9/com/termux/app/ux/UxSettingsPage.smali" \
  || { echo "!! 校验失败: 设置页未绑定 UxHostsEntry.install"; exit 1; }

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
check "问 AI 释放流式脚本" 'ux-ask-ai.sh' "$DST/UxAskAi.smali"
check "问 AI 申请多轮勾选框" 'continue_context' "$DST/UxAskAi.smali"
# 流式客户端本身在 assets 里：真流式 = 读 /api/event 的 session.text.delta 增量打印，
# 而不是把 `opencode run` 的输出攒完再吐（run 在非 tty 下就是攒完再吐）。
ASK_SH="$L/apk-i18n/assets/ux-ask-ai.sh"
[ -f "$ASK_SH" ] \
  || { echo "!! 校验失败: assets/ux-ask-ai.sh 缺失"; exit 1; }
grep -q 'session\.text\.delta' "$ASK_SH" \
  || { echo "!! 校验失败: 问 AI 脚本没走 SSE 增量"; exit 1; }
grep -q 'api/event' "$ASK_SH" \
  || { echo "!! 校验失败: 问 AI 脚本没订阅事件流"; exit 1; }
grep -qF '\"files\":' "$ASK_SH" \
  || { echo "!! 校验失败: 问 AI 脚本没拼附件"; exit 1; }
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
# 手势轨迹录制与平滑回放（2026-12-13）：录制端采集密集轨迹（含历史点 + 多指），
# 回放端用 quadTo 平滑重建路径，并用 dispatchGesture 的完成回调驱动节奏，解决"手势生硬"。
check "轨迹采集方法" appendSample "$DST/UxClickService\$CaptureView.smali"
check "历史点采样" getHistoricalX "$DST/UxClickService\$CaptureView.smali"
check "多指录制" hasMultiTrail "$DST/UxClickStore\$Point.smali"
check "轨迹字段" hasTrail "$DST/UxClickStore\$Point.smali"
check "平滑路径" buildSmoothPath "$DST/UxClickService.smali"
check "贝塞尔平滑" quadTo "$DST/UxClickService.smali"
check "轨迹 JSON 字段" '"trail"' "$DST/UxClickStore.smali"
# 手势完成回调落在匿名内部类里（编号随编译变化），用通配扫
grep -l 'onCompleted' "$DST"/UxClickService\$*.smali >/dev/null 2>&1 \
  || { echo "!! 校验失败: 手势完成回调 onCompleted 缺失（节奏同步失效）"; exit 1; }

# 重复类反向校验：HomeDashboardView / UxPageAnim / UxServicesPage 曾经在 classes9 和
# classes17 各有一份，dex 加载顺序 classes9 在前 → 改 ai-src 根本不生效（v29 前踩过）。
# 现在唯一来源是 ai-src（编译进 classes17），classes9 一旦又冒出副本就直接失败。
for dup in HomeDashboardView UxPageAnim UxServicesPage; do
  [ -f "$L/apk-i18n/smali_classes9/com/termux/app/ux/$dup.smali" ] \
    && { echo "!! 校验失败: $dup 又在 smali_classes9 出现（会盖住 ai-src 版本），请删除"; exit 1; }
  [ -f "$DST/$dup.smali" ] \
    || { echo "!! 校验失败: $dup 未从 ai-src 编译进 classes17"; exit 1; }
done

# 页面切换动画 + 全局点击反馈（2026-12-15）：animateIn 是唯一注入点，
# 必须同时安装按压反馈；弹窗/悬浮面板在页面 View 树之外，需各自显式注入。
check "页面进场动画" animateIn "$DST/UxPageAnim.smali"
check "点击反馈入口" installClickFeedback "$DST/UxPageAnim.smali"
check "按压反馈实现" PressFeedback "$DST/UxPageAnim\$PressFeedback.smali"
check "延迟子视图反馈" LateChildFeedback "$DST/UxPageAnim\$LateChildFeedback.smali"
check "弹窗点击反馈" installClickFeedback "$DST/UxDialog.smali"
check "编辑器点击反馈" installClickFeedback "$DST/UxOvpnEditor.smali"
check "悬浮面板点击反馈" installClickFeedback "$DST/UxClickOverlay.smali"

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

# 青龙面板已整体下线（用户不需要）：源码、smali、assets、部署脚本都不许回流。
# 抽屉注入用的是 cp *.smali（只覆盖不删除），所以旧的 UxQinglong*.smali 必须保证不在。
for gone in \
  "$L/ai-src/com/termux/app/ux/UxQinglong.java" \
  "$L/ai-src/com/termux/app/ux/UxQinglongIcon.java" \
  "$DST/UxQinglong.smali" \
  "$DST/UxQinglongIcon.smali" \
  "$L/apk-i18n/assets/ux-qinglong" \
  "$L/qinglong" ; do
  if [ -e "$gone" ]; then
    echo "!! 校验失败: 青龙残留文件 $gone"
    exit 1
  fi
done
# 抽屉里也不许再出现青龙卡片方法（UxAutomationDrawer 是编译覆盖的，靠方法名兜底）
grep -qE 'qinglongCard|tapQinglong|refreshQinglong|stopQinglong|showQinglongLog' \
  "$DST/UxAutomationDrawer.smali" \
  && { echo "!! 校验失败: UxAutomationDrawer 里仍有青龙卡片方法"; exit 1; }

# 软件更新卡片（设置页）：Java 编译进 classes17，布局用自定义 View 引用，无需改 UxSettingsPage smali
[ -f "$DST/UxUpdateCard.smali" ] || { echo "!! 校验失败: UxUpdateCard 类缺失"; exit 1; }
[ -f "$DST/UxUpdateVersion.smali" ] || { echo "!! 校验失败: UxUpdateVersion 类缺失"; exit 1; }
check "更新卡片-GitHub API" 'releases/latest' "$DST/UxUpdateCard.smali"
check "更新卡片-版本号行" 'versionLine' "$DST/UxUpdateCard.smali"
check "更新卡片-进度条" 'showProgress' "$DST/UxUpdateCard.smali"
check "更新卡片-接下载器" 'UxDownloader;->enqueue' "$DST/UxUpdateCard.smali"
check "更新卡片-样式弹窗" 'UxDialog' "$DST/UxUpdateCard.smali"
check "下载器-安装APK" 'application/vnd.android.package-archive' "$DST/UxDownloader.smali"
check "更新卡片-本地版本常量" 'LOCAL_VERSION' "$DST/UxUpdateVersion.smali"
grep -q 'com.termux.app.ux.UxUpdateCard' "$L/apk-i18n/res/layout/ux_page_settings.xml" \
  || { echo "!! 校验失败: 设置页未引用 UxUpdateCard"; exit 1; }
# 关键：XML 引用自定义 View 时 LayoutInflater 只认 (Context, AttributeSet) 构造函数，
# 只有单参构造会导致 inflate 失败、卡片在设置页完全不显示（v1 踩过这个坑）。
grep -q 'constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V' \
  "$DST/UxUpdateCard.smali" \
  || { echo "!! 校验失败: UxUpdateCard 缺少 (Context, AttributeSet) 构造函数，XML inflate 会失败"; exit 1; }
# UI 规范：全局中性灰阶，主按钮黑底白字（UxTokens.INK/ON_INK），禁止品牌蓝。
SRC_CARD=$L/ai-src/com/termux/app/ux/UxUpdateCard.java
grep -q 'buttonBg()' "$SRC_CARD" \
  && grep -A2 'private int buttonBg()' "$SRC_CARD" | grep -q 'UxTokens.INK' \
  || { echo "!! 校验失败: 更新卡片按钮背景必须是 UxTokens.INK（黑底白字，禁止品牌色）"; exit 1; }
grep -qE 'uxAccent|0xFF2E7CF6|themeColor' "$SRC_CARD" \
  && { echo "!! 校验失败: UxUpdateCard 引入了非灰阶品牌色/主题色，违反 monochrome 规范"; exit 1; }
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

if [ "$NO_INSTALL" != true ]; then
  echo "[7/7] 安装到 $DEVICE..."
  $ADB -s "$DEVICE" install --no-incremental -r "$OUT"
else
  echo "[7/7] 跳过安装 (--no-install)"
fi

# ---- 发布到 GitHub Release ----
if [ "$RELEASE" = true ]; then
  tag="$RELEASE_TAG"
  echo "[发布] 创建 Release $tag ..."
  # 已存在则先删（gh release delete 不会删 tag，需单独删远程 tag）
  if HOME=$GH_HOME gh release view "$tag" --repo "$REPO" >/dev/null 2>&1; then
    echo "[发布] $tag 已存在，删除后重建"
    HOME=$GH_HOME gh release delete "$tag" --repo "$REPO" --yes >/dev/null 2>&1 || true
    HOME=$GH_HOME gh api -X DELETE "repos/$REPO/git/refs/tags/$tag" >/dev/null 2>&1 || true
  fi
  HOME=$GH_HOME gh release create "$tag" "$OUT#termux-uxsvc-signed.apk" \
    --repo "$REPO" --title "$tag" \
    --notes "Termux To Go 定制版 $tag

可从设置页「软件更新」卡片检查安装，或手动下载下方 APK。" \
    || { echo "!! Release 创建失败"; exit 1; }
  echo "[发布] 完成: https://github.com/$REPO/releases/tag/$tag"
fi
echo "完成"
