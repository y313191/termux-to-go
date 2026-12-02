# Termux To Go 定制版 — 工作目录规范

> **给接手的 AI**：这是一个基于 Termux 二次打包的定制 APK，通过 smali 注入叠加了
> 首页 / 文件 / 远程 / 服务 / 工具 五个页面、自动点击器、跳开屏广告、终端抽屉卡片和长按「问 AI」。
>
> **读法**：先读第 0 节「当前状态」——那是"现在在哪、哪些是坑、别重复查什么"；
> 要动手时看第 2 节命令；改某个功能再翻第 4 节对应小节。
> 逐日工作日志在 `.workbuddy/memory/YYYY-MM-DD.md`，完整对话时间线在 `CONVERSATION-HISTORY.md`。

---

## 0. 当前状态（v35，2026-12-01）

### 0.1 代码与版本

| 项 | 值 |
|---|---|
| 当前版本 | **v35**（移除脚本签到，工具页只剩点击器 + 跳广告，工作区干净） |
| 上一个 tag | `v34`（签到界面）、`v33`（签到框架，**已撤销**）、`v32`（移除智能录制） |
| 工作区 | 干净（`git status` 应无改动；只有 `tmp/` 与 APK 被忽略） |
| 构建产物 | `vnc-lab/termux-uxsvc-signed.apk`，44M，**与当前源码一致**，已装真机验证 |
| 源码类 | `vnc-lab/ai-src/com/termux/app/ux/` 共 34 个 `.java` |

**回滚方式**：`git checkout v22 -- .` 回容器时代，或 `git reset --hard v35` 回到当前。
要动大改之前先 `git tag vXX-试`，用户习惯按 tag 回退。

### 0.2 设备与连接

- Redmi Note 8（ginkgo），**1080×2340，density 440**，Android 17 / SDK 37。
- 无线调试端口**每次开调试都可能变**（历史：38133 → 39003 → 37063 → **41385**）。
  mDNS 名：`adb-aacfcca3-I5oJAZ._adb-tls-connect._tcp`。
- **只用 `vnc-lab/tmp/adbp.sh`**：先用 `D=IP:端口` 连，失败自动退回 mDNS 设备名，
  连上后把 mdns 表里的真实 `ip:port` 回填到 `D=` 行（不再需要手改端口）。
  内部 `start-server → connect（重试 3 次）→ 回退 mDNS → exec`，全失败才 `ADB_UNAVAILABLE`（code 9）。
  ```bash
  cd /home/yi/WorkBuddy/2026-11-26-15-36-06
  ./vnc-lab/tmp/adbp.sh shell 'echo ok'          # 探活
  ./vnc-lab/tmp/adbp.sh install -r vnc-lab/termux-uxsvc-signed.apk
  ./vnc-lab/tmp/adbp.sh shell 'input tap 540 1200'
  cat local.txt | ./vnc-lab/tmp/adbp.sh shell 'run-as com.termux sh -c "cat > files/home/x.sh"'   # 传脚本
  ```
  端口变了不用改文件；只有想走快路径时才顺手把 `D=` 更新成新端口。
  `build-svc.sh` 的 `DEVICE` 也从这里读，不用改两处。
- `run-as com.termux` 是**查文件/跑脚本的主力通道**（比 `adb shell` 权限贴合），
  路径一律相对 `files/`（= `/data/data/com.termux/files`），即 `files/usr`、`files/home`。

### 0.3 功能清单（当前可用）

| 页面 / 入口 | 内容 | 主要实现 |
|---|---|---|
| 首页 | 仪表盘（存储/内存环、快捷入口） | `HomeDashboardView`（ai-src → classes17） |
| 文件 | 文件管理，内置 webui | `UxFilesView` / `UxFilesPage` + `webui/index.html` |
| 远程 | **VNC** 客户端（触摸板/鼠标双模式）+ **SSH** | `UxRemotePage`、`smali_classes9/.../vnc/*`、`UxSshView` |
| 服务 | 内网穿透（frp / bore）、FTP、HTTP 文件服务 | `ServicePanelView`、`FrpClient`、`BoreTunnel`、`FtpServer`、`HttpFileServer` |
| 工具 | **自动点击器**（单点/多点，点击+滑动）、**跳开屏广告** | `UxToolPage`、`UxAutoClickerPanel`、`UxClickService`、`UxAdSkip*` |
| 终端抽屉 | 左边缘拉手拉开，「AI 工具」+「服务面板」两组：**OpenCode 安装卡片**、**青龙面板卡片**（按需部署/启动/打开） | `UxAutomationDrawer`、`UxDrawerHandle`、`UxOpenCodeIcon`、`UxQinglong`、`UxQinglongIcon`、`UxSessionLauncher` |
| 终端长按菜单 | 复制 / 粘贴 / 快捷命令 / 更多 / **问 AI** | `TextSelectionCursorController$1.smali` + `UxAskAi` |
| 启动自愈 | 缺 `libpixman`/`libacl` 时后台补装 | `UxDepSetup` |

> 所有 ux 业务类（含首页 `HomeDashboardView`、`UxPageAnim`、`UxServicesPage`）都在 `smali_classes17`，
> 由 `ai-src` 编译生成并覆盖，**改 Java 就是唯一来源**；
> **唯独 VNC 那批在 `smali_classes9`，是手工改的 smali，构建不会覆盖**（见 4.4）。

### 0.4 已知问题（**别再当 bug 重查**）

1. **opencode 免费额度有限**（当前模型 `big-pickle`）。额度用尽时它可能 **rc=0 但没有任何输出**，
   问 AI 会打印「AI 没有返回任何内容（可能额度用完或网络异常，重试或换模型）」。
   要恢复得连 provider 或在 opencode 里换模型，不是 APK 的问题。
2. **问 AI 不是逐字流式**：包装脚本为了判断"是否空输出"走了 `tee`，stdout 变管道，
   opencode 就攒完一次性吐。开头那行暗色「询问中…」就是为此加的。想要流式就得放弃空输出检测。
3. **Debian proot 容器**：App 里已无容器功能（v26 删除），用户自己用脚本装。
   历史上「App 内 Debian 跑不起来」的结论反复过，最终定性见 5.1；**v36 为装青龙又试了一次，
   用 Termux 仓库的 proot 仍然一 fork 就死锁，结论见 5.5 —— 现在一律走 Termux 原生**。
4. **apt 源别用清华**：`mirrors.tuna.tsinghua.edu.cn/termux/apt/termux-main` 会返回
   `File has unexpected size (InRelease 与 Packages 不一致)` —— 镜像同步延迟，apt 直接罢工，
   表现是 `Package 'python' has no installation candidate`。换中科大
   （`mirrors.ustc.edu.cn/termux/apt/termux-main`）立刻好。另外 `sources.list.d/` 里
   `hope2333.list` 与 `hope2333-bootstrap.list` 内容重复，会刷 warning，删掉后者。
5. **MIUI 重装 APK 会解绑无障碍服务**：`settings get secure enabled_accessibility_services` 变 `null`，
   自动点击器 / 跳广告会静默失效，必须走系统 UI 重新打开（或 `vnc-lab/regrant-a11y.sh`）。
   **`am force-stop com.termux` 同样会解绑**（服务在本进程里），测完别直接用 force-stop 清状态，
   要么改用 `regrant-a11y.sh`，要么做完再授权一次。

### 0.5 可能接续的需求（用户提过 / 文档留白处）

- 抽屉里继续加卡片：`UxAutomationDrawer.tile()` + 主题辅助方法现成，照 OpenCode / 青龙卡片抄
  （青龙那套「异步探活 + 三态标题」可直接复用，见 4.10）。
- 问 AI：多轮对话、附加多个文件、把回答写到文件而不是终端。
- 条件动作（见 5.2）、智能录制（5.3）、脚本签到（5.4）都实现过又被删，用户目前都不要，别自作主张恢复。

---

## 1. 目录结构

```
./
├── AGENTS.md                 本规范（先读第 0 节）
├── CONVERSATION-HISTORY.md   对话时间线（v1→v35）
├── jdk/                      JDK（编译链）
├── android-sdk/              platform-tools/adb、platforms/android-36、build-tools/36.0.0
├── termux-app/               原版 Termux 工程，提供签名密钥 app/testkey_untrusted.jks
├── tmpbuild/                 内置原生二进制（frpc / bore）
└── vnc-lab/                  主工作区
    ├── build-svc.sh          ★ 唯一构建入口（7 步）
    ├── ai-src/com/termux/app/ux/   ★ Java 源码（34 类，编译后覆盖 smali_classes17）
    ├── ai-stubs/             编译期 stub（绝不进 dex）
    ├── apk-i18n/             ★ 反编译 APK 工程（smali + res + AndroidManifest）
    │   ├── smali_classes2/   原版视图层（长按菜单在这里，手改）
    │   ├── smali_classes7/   原版 app 层（TermuxActivity / TermuxService）
    │   ├── smali_classes9/   页面骨架 + VNC（手改，构建不覆盖）
    │   └── smali_classes17/  ux 业务类（构建时被 ai-src 覆盖）
    ├── apktool.jar / apktool-framework/
    ├── tmp/                  ★ 所有调试垃圾（见第 6 节）：build/ jvm/ screenshots/ logs/ diag/
    ├── termux-defaults/      内置 termux.properties / colors / font
    ├── webui/index.html      文件浏览器单页
    ├── pngtool.py            重编码 PNG（绕过 Read 图片哈希去重）
    ├── regrant-a11y.sh       无障碍服务重新授权
    └── termux-uxsvc-signed.apk   ★ 最终产物（44M）
```

---

## 2. 构建与安装

```bash
cd /home/yi/WorkBuddy/2026-11-26-15-36-06/vnc-lab
bash build-svc.sh              # 构建 + 签名 + 自动 adb 安装
bash build-svc.sh --no-install # 只构建（日常改代码用这个，装的时候走 adbp.sh）
```

7 步链：`javac(stub) → javac(ai-src) → d8 → apktool d（dex→smali）→ 拷 smali/资源 + 数十项校验 →
apktool b + apksigner → adb install`。

- 中间产物全部落 `vnc-lab/tmp/`，根目录不留垃圾。
- 脚本开头的 `ROOT` / 签名口令 `xrj45yWGLbsO7W0v` 是写死的；`DEVICE` 从 `tmp/adbp.sh` 读，可用环境变量覆盖。
- **校验块是安全网**：每个功能都有 1–6 条 `grep` 校验（类是否存在、关键字符串是否在 smali 里、
  已删功能的字符串是否回流）。改动让校验失败 = 说明你漏了某处，**不要绕过校验，去补齐**。

### 2.1 工具链三个必踩坑

1. `apksigner` 包装脚本会重置 `PATH` 导致找不到 `java` → 脚本里直接
   `java -jar android-sdk/build-tools/36.0.0/lib/apksigner.jar sign ...`。
2. `apktool` 必须 `-p vnc-lab/apktool-framework`，否则报
   `Could not create framework directory: /root/.local/share/apktool/framework`。
3. dex→smali 用 `apktool d` 自带 baksmali，**不要**用 cmdline-tools 的 baksmali（JCommander 版本冲突）。

### 2.2 改了源码之后要同步什么

- 改 `ai-src/*.java` → 直接构建，新的 `smali_classes17` 会被覆盖。
  **删类时必须手工删对应的 `.smali`**：构建只 `cp` 不清理，旧文件会残留（`UxAutomationDrawer$1..$6` 就是这样清的）。
- 改 `smali_classes2/7/9` 里的原版类 → 直接改 smali，构建不会覆盖。
- 改 `AndroidManifest.xml` / `res/` → 直接改，apktool 会带上。

> ⚠️ **重复类已清理（v30）**：`HomeDashboardView`、`UxPageAnim`、`UxServicesPage` 以前在
> `smali_classes9/`（手改目录）和 `ai-src/`（编译成 `smali_classes17/`）各有一份，
> dex 加载顺序 `classes9` 在前 → 改 `ai-src` 完全不生效，极难排查。
> v30 已删掉 `classes9` 副本，**现在唯一来源是 `ai-src/*.java`**；`build-svc.sh` 里改成
> 反向硬校验（`classes9` 一旦又出现这三个类，或 `classes17` 缺了，直接构建失败）。
> 所以：**别再往 `smali_classes9` 里放这三个类**，改 UI 就改 Java，构建后截图核对。

---

## 3. 通用踩坑

1. **`/tmp` 只有 10MB tmpfs**：JVM scratch 必须留在项目内（脚本已设 `TMPDIR=$L/tmp/jvm`）。
2. **安全删除钩子**：一次 `rm` 目标超过 50 个会被拦截，`set -e` 下会静默中断。
   构建用 `mktemp -d build-XXXXXX`，清理按「一个目录算一个目标」。
3. **`ls | head` 触发 SIGPIPE**，配 `set -o pipefail` 会让构建静默 exit 141 → 用 `sed -n '1,40p'`。
4. **编译期 stub 绝不能进 dex**：`UxBasePage`、`TermuxActivity`、`TermuxService` 等由白名单排除。
   stub 只用于让 `javac` 通过（例如 `TermuxActivity extends android.app.Activity` 只为
   `AlertDialog.Builder(activity)` 能编译；真机上它本来就是 Activity）。
   `Activity.runOnUiThread` 是 **final**，stub 里不能覆盖它。
5. **Read 工具按内容哈希去重**：同一张截图换路径也不会重新展示 → 用 `pngtool.py` 重编码。
6. **`input` 命令**：中文打不进去；空格要写 `%s`；长命令不可靠 → 改用 `cat | adbp.sh` 写脚本再执行。

---

## 4. 功能模块

### 4.1 页面骨架

底部五个 Tab，页面类继承 `UxBasePage`；`UxShellActivity`（smali_classes9）负责切换。
**所有一级页标题统一 24sp / 粗体 / 主题主文字色**（XML 走 `styles.xml` 的 `UxPageTitle`，
Java 自绘页面写死 `24f`），副标题 12.5sp。VNC 内部「桌面」是二级标题 18sp。

### 4.2 服务页 `ServicePanelView`

内网穿透（frp / bore 双引擎）、FTP、HTTP 文件服务。配置存 SharedPreferences，
穿透在 `BoreTunnel` / `FrpClient` 里管进程，页面 1.5s ticker 只在可见时注册。

### 4.3 文件页

`UxFilesView`（列表）+ `webui/index.html`（内置浏览器页）+ `UxFileProvider`。
CSV/文本预览、压缩包等都在 Java 侧判断，别把逻辑塞进 HTML。

### 4.4 远程页（VNC + SSH）—— **改 smali 前必读**

VNC 客户端在 `apk-i18n/smali_classes9/com/termux/app/ux/vnc/`，**原版反编译类，手改，构建不覆盖**
（`build-svc.sh` 对这组有独立校验：`setMouseMode` / `handleMouseTouch` / `mMouseButton` /
`toggleMouseMode` / `setVncFullscreen`，删了会构建失败）。

- 触摸板模式：整屏当触摸板，单指滑动按**相对位移**移动指针，双击=左键，第二指=右键，
  指针是三圆准星（`drawMousePointer`）。
- 界面按钮（键盘/鼠标/全屏/断开）默认隐藏，右上角「菜单」按钮切换显示；
  `buildOverlay` 用 `FrameLayout` 动态 `new Button()`。
- **三条铁律**（违反一条就闪退或没反应）：
  1. 分支方向：`if-eqz`=等于 0 跳、`if-nez`=不等于 0 跳、`if-eq`=相等跳、`if-ne`=不等跳。
     写反会让所有触摸都进 DOWN 分支，指针纹丝不动。
  2. ART verifier 类型严格：boolean 字段必须 `iget-boolean`/`iput-boolean`（裸 `iget` 报
     "expected ... type I but found Z"）；同一寄存器别混 int/float/boolean。
  3. `.locals N` 的本地寄存器是 v0..v(N-1)，**p0 = vN**。方法用到 v13 就写 `.locals 14`，
     否则 "Invalid register"。
- **apktool 构建成功 ≠ 运行通过**（不跑 verifier）。闪退先 `adb logcat -d | grep VerifyError`。
  VNC 页是懒加载，只有真正打开 VNC 才触发 verifier。
- **性能**：`redraw()` 是整屏软件重绘（lockCanvas + 全屏 drawBitmap），不能在 MOVE 事件里调，
  否则堆帧卡顿；画面靠服务端回帧驱动，只发指针事件。

### 4.5 工具页：自动点击器

- `UxClickService`（无障碍服务 + 循环执行）+ `UxClickOverlay`（悬浮控制器）+ `UxClickStore`（配置持久化）。
- 悬浮按钮是 **48×48dp 四宫格图标**（`GridIconView` 自绘：左上黄 `#FFBB12`、右上蓝 `#2E77ED`、
  左下灰 `#7A7A7A`、右下蓝 `#2E77ED`），菜单宽 **132dp**，只保留「‹ 收起」。
- 蓝色圆圈标记只在单点模式显示，可在菜单「点击标记」里关掉（`Settings.showMarker`）。
- `UxTouchGuard` 在 `dispatchTouchEvent` 里吞掉无障碍自注入事件 ——
  这是「单点只点一次就停」的根因修复（注入点击落回自己的按钮会触发 `stopRun`）。
- 单点/多点循环配置分离：`singleLoopForever/singleLoopCount` vs `loopForever/loopCount`。
- 横竖屏坐标适配：`adaptMarkerToScreen` 越界时按宽高互换比例回拉，只在越界时动作。
- **滑动**：录制层在 `ACTION_UP` 才判定（按下不立即记），位移 > 24dp 记为 `Point.TYPE_SWIPE`，
  存 `ex/ey/dur`；回放走 `inject()` 生成两点路径。抬手判定是必须的 —— 按下就记会把每次滑动变成一次误点。
- 坐标录制天然脆：页面慢、按钮挪位、弹窗遮挡就失效。v31 曾加过「按控件录制」（见 5.3），
  用户实测判定不好用，v32 已整体删除；**不要再自作主张加回来**，除非用户明确要。

### 4.6 工具页：跳开屏广告

同用 `UxClickService`，不新增授权。三件套：`UxAdSkipStore`（`ux_adskip.xml`）、
`UxAdSkipEngine`（识别+注入）、`UxAdSkipPanel`（UI）。默认关闭，窗口 8000ms，间隔 400ms。

**改动前必须读这 11 条约束，否则立刻回到"点掉应用内取消按钮"的老 bug：**

1. **只认明确的跳过词**：`SKIP_WORDS` 只有 `跳过/skip/btn_skip/splash_skip/tt_splash_skip_btn` 等。
   **严禁加 `close`/`关闭`/`×`/`dismiss`/`取消`/`cancel`**（应用内对话框会被误点）。
2. **只在跨包进入时开窗一次**：`onEvent` 的重启条件**只允许 `!pkg.equals(windowPkg)`**。
   曾写 `|| now >= scanUntil`，结果 App 内弹个对话框就重启扫描，直接点掉「取消」。
3. **轮询必须无条件续期**：`scanRunnable` 结尾直接 `arm(interval, true)`，不能走带节流的 `arm()`，
   否则扫描只跑一次就死，延迟渲染的跳过按钮全漏。
4. **位置约束**：顶部 45% 或右侧 38% 区域；宽 < 35% 屏宽、高 < 18% 屏高；
   另有左下/右下角极小控件（cy>70%、cx<25% 或 >75%、宽<18%、高<10%）——酷安 Pangle 实测在左下。
5. 窗口期 550ms 首扫（避开 MIUI 启动快照），内容变化 80ms 加速，每窗最多点一次。
6. 自动点击器运行时引擎完全让路（共用手势通道）。
7. **交互熔断只认 `TYPE_VIEW_CLICKED`**（`SCROLLED`/`LONG_CLICKED` 已从 xml 和
   `applyServiceInfo()` 移除：开屏页自动滚动会误触熔断，把窗口关掉）。
   自己注入点击前设 `selfClickUntil = now + 1200ms` 防自触。
8. **同包 Activity 切换不动作**（SplashActivity → AdActivity 是正常开屏，别 `stopWindow`）。
9. **负向词只匹配可见文本，不匹配 resource-id**（否则 `btn_close_ad` 这类合法跳过按钮被杀）。
10. 只点 `isVisibleToUser()`；text 长度 > 20 不点。
11. **Activity 名软过滤**：含 setting/file/remote/manager/detail 不开窗；含 splash/launch/welcome 始终开窗。

- 多窗口扫描：每次遍历 `windowPkg` 名下全部交互窗口（酷安广告在副窗口），active root 只兜底。
- `canStealWindow()` 拒绝后台包抢窗（Google 搜索栏曾在酷安开屏 2 秒后劫持 `windowPkg`）。
- 诊断日志（tag `UxAdSkip`）：`OPEN → SEE → MATCH → HIT → PRESS → TAP`，断在哪一步查哪道防线。
- 面板 UI：统计卡「已跳过次数」30sp 大数字；「最近跳过」独占整卡分三行（应用名/包名/时间），
  **不要把 label 和长值放同一行**（长包名会把 label 挤换行）；底部不放说明卡。

### 4.7 终端抽屉 + 拉手

- 布局 `res/layout/activity_termux.xml` **和 `layout-v22/` 必须同改**（真机加载 v22 那份）。
  `left_drawer` 里的会话列表被 `UxAutomationDrawer` 取代，`ListView` 保留但 `visibility=gone`
  （`TermuxActivity` 仍 `findViewById` + `setAdapter`，**不能删**）。
- 拉手 `UxDrawerHandle`：左边缘 18×92dp 竖条，空闲 2.5s 淡到 0.5；可上下拖动，位置存 `y_frac`
  （`ux_drawer_handle`），旋转/换分辨率不飘。点 `(25, 675)` 可拉开（1080×2340 竖屏）。
  它靠反射 `openDrawer(View)` 打开，**不能**加 `layout_gravity="start"` 当 DrawerLayout 直接子 View，
  否则会被当成抽屉面板；布局里用 `FrameLayout` 包住 TerminalView + 拉手。
- 抽屉内容（v28 起）：「自动化」标题 + 「AI 工具」分组 + OpenCode 卡片；
  v36 起再加「服务面板」分组 + 青龙面板卡片（挑选逻辑见 4.10）。
  卡片 = `UxOpenCodeIcon`（自绘 favicon 几何：深底 `#131010` + 白「回」字 + `#5A5858` 内块，
  22% 圆角裁切；ux 代码编译期没有 `R`，只能自绘）+ 名称 + 状态胶囊（安装/已安装）+ 单行副标题。
  徽标放**标题行右侧**，副标题 `setSingleLine`，否则 240dp 抽屉里会折两行。
- 点卡片 → 关抽屉 → `UxSessionLauncher.start()` 新开标签跑
  `curl -fsSL https://hope2333.github.io/repo/install.sh | sh -s -- --install opencode`，
  尾部 `read -r _` 停留看日志；状态只看 `$PREFIX/bin/opencode` 是否存在。

### 4.10 青龙面板（抽屉卡片，按需部署）

**这版是 Termux 原生跑，不是容器**。原因见 5.5：proot 在本机 fork 死锁，dpkg 必然挂。
装完 `http://127.0.0.1:5700`，数据在 `~/.ql/data`。

- 卡片三态（`UxAutomationDrawer.tapQinglong()` / `paintQinglong()`）
  - **部署**：`UxQinglong.extractInstaller()` 从 `assets/ux-qinglong/` 解出 `install.sh` +
    `node_sqlite3.node` 到 `~/.ql/`，再新开标签跑 `bash ~/.ql/install.sh`；
  - **启动**：`bash ~/.ql/run.sh`（前台，关标签 = 停面板）；
  - **运行中**：直接 `openPanel()` 打开 `127.0.0.1:5700`。
- **状态判定不能只看文件**（踩过三次）：
  `/proc/net/tcp*` 在 App 域里被过滤、跨进程 `/proc/<pid>` 也未必 stat 得到。
  最终方案 = **后台线程连一次 127.0.0.1:5700**（`UxQinglong.httpAlive()`，350ms 超时，
  必须离开主线程），探到结果再回主线程刷新；文件判定只当兜底。
- 部署脚本单一来源 `vnc-lab/qinglong/install.sh`，`build-svc.sh` 每次同步进 assets 并校验
  （不许出现 proot/rootfs、必须有 `ignore-scripts`、`nodefix.js`、`static/build/app.js`）。
- 安装脚本里三个**必须**的兼容处理（少一个就跑不起来）：
  1. `npm install -g @whyour/qinglong@2.24.0 --ignore-scripts` —— postinstall 会去下载
     android-arm64 根本不存在的 sqlite3 预编译包，直接失败；
  2. 塞 `node_sqlite3.node`（N-API，随 APK 分发，2MB）：青龙有**两份** sqlite3
     （主 1.1.4 找 `napi-v6-android-arm64/`，`@keyv/sqlite` 内嵌 5.1.7 找
     `node-v<ABI>-android-arm64/`），两个目录都要写；覆盖用 `mv` 不用 `cp`（面板可能在跑）；
  3. `sed` 把 `static/build/**` 里 5 处 `shell: '/bin/bash'` 改成 `$PREFIX/bin/bash`
     —— Android 没有 `/bin`，任务一执行就 `spawn ENOENT`（退出码 -2）。
     `nodefix.js` 里也包了 `child_process` 一层，但对没带 `-r` 的子进程无效，只能双保险。
- `nodefix.js`（`-r` 预加载）修 `process.execPath`：Termux 返回 `/apex/.../linker64`，
  青龙 fork 子进程会 `bad ELF magic`。
- `run.sh` 自带**单实例**判断（连 5700，通了就提示已在运行并退出）：重复启动会让 gRPC
  子服务抢 5500，刷一屏 `EADDRINUSE`；同时把 `$$` 写进 `~/.ql/panel.pid` 给抽屉兜底。
- **脚本依赖预装（v36 后半）**：青龙「依赖管理」里点安装，在 Termux 里**多数装不了**——
  Linux 依赖走 `apt`/`apk`（Termux 是 `pkg`）、node.js 依赖走 `pnpm`（没装）。所以
  `install.sh` 的 `[4/7]` 步骤改成手动预装，三组都「已装则跳过」、失败只 warn 不中断：
  1. **Linux 编译库**：`pkg install libxslt libjpeg-turbo libpng freetype`（lxml/Pillow
     编译时的底层库；`gcc`→`clang-21`、`make`、`python` 头文件已由基础环境覆盖）；
  2. **node.js**：`npm install -g axios crypto-js png-js jsdom moment date-fns qs
     tough-cookie json5 ws@7.4.3 jieba` —— 但 npm 全局包 `require` 不到，必须 `run.sh`
     里给面板 `env` 加 `NODE_PATH=$PREFIX/lib/node_modules`（任务经 bash spawn 会继承）；
  3. **python**：`pip3 install requests httpx pycryptodome Pillow lxml beautifulsoup4
     pyquery rsa pyaes ping3 canvas PyExecJS`。青龙默认用系统 `python3`+`pip3` 装系统
     site-packages，装完就能 import。带 C 扩展的（lxml/Pillow/canvas）现场编译，
     单个 4-5 分钟，`--no-cache-dir` 避免 Android 下缓存路径报错。
- 已知无害报错：`[setSystemTimezone error] Invalid timezone` —— 它要求
  `/usr/share/zoneinfo/<tz>` 存在（glibc 路径），Android 没有；`run.sh` 已显式 `TZ=Asia/Shanghai`。
- **停止 / 看日志（v36 后半）**：运行中时卡片胶囊下方多一行操作区（`actionChip()`），
  两个按钮 —— 「停止」`UxQinglong.stopCommand()` 跑 `~/.ql/stop.sh`，「看日志」
  `UxQinglong.logCommand()` 跑 `~/.ql/log.sh`（前台 `tail -f`）。
  - `stop.sh` 核心 = **只 `kill panel.pid` 主进程 + 兜底清它「提前记录」的直接子进程**。
    青龙 worker 是主进程子进程，主进程 SIGTERM 会优雅清理，但 worker 可能变孤儿继续占 5700，
    所以要在 kill 前先 `CHILDREN=$(pgrep -P $ROOT)` 记下 pid，再逐个 kill。
  - **别用 `pgrep -f` 匹配命令行**：App 终端（TermuxActivity fork 的 shell）里 procps 对
    `/proc` 的可见性与 sshd 不同，`pgrep -f "build/app.js"` 匹配不到；而且 SSH 里
    `pgrep -f` 还会匹配到「含该字符串的查询命令自身」造成误判。
  - 面板通过卡片「启动」时是**前台**跑在终端会话里（父进程是终端，不是 1）；`setsid`
    启动的面板（父进程是 1）走 App 的 `kill` 反而可能因进程组隔离送不到信号 ——
    真实链路「卡片启动 → 卡片停止」已经验证通过，别再用 SSH `setsid` 起面板来测停止。

### 4.8 长按「问 AI」

菜单改动在**原版 smali**（不在 ai-src）：
`smali_classes2/com/termux/view/textselection/TextSelectionCursorController$1.smali`
—— `onCreateActionMode` 末尾加 itemId=`0x5`「问 AI」；`onActionItemClicked` 的
`packed-switch 0x1` 扩到 `0x5`（补 `:pswitch_4`），分支调 `UxAskAi.ask(getSelectedText())`。

`UxAskAi`（v29 版）流程：
1. 弹 `AlertDialog`：`EditText` 预填上次提问（`SharedPreferences: ux_ask_ai`）+ 选中摘录
   + 4 个快捷话术（解释/找问题/优化/翻译）；
2. 点「发送」→ 写 `$HOME/.ux-ask-ai.in`（选中内容）、`.ux-ask-ai.q`（提问）、`.ux-ask-ai.sh`（包装脚本）；
3. 终端只敲一条 `sh ~/.ux-ask-ai.sh`。

包装脚本干三件事：
- `opencode run [--agent ask] --file .in "$(cat .q)"` —— **提问也走文件**，引号/换行/`$` 都不用转义；
- **stderr 收进 `.err`**，正常退出即丢弃（`> build · big-pickle` 横幅就在 stderr，不重定向就露出来）；
  失败才翻出尾部；
- `| tee .out` 落盘以便判断"一个字都没回"，空则提示「AI 没有返回任何内容」。
  退出码经 `.rc` 传递 —— **`$PREFIX/bin/sh` 是 dash，没有 `PIPESTATUS`**。

`--agent ask` 来自 `~/.config/opencode/opencode.json`（`tools` 全关 + `prompt` 约束只依据附加内容）。
默认 `build` agent 会自己 grep/ls 目录刷一屏工具输出、慢几十秒 —— 这是"噪音"的主要来源。
该文件只在**不存在**（或还是实验版 `"*": false`）时由 App 写入，**不覆盖用户自己的配置**；
没有它就自动退回不带 `--agent`。

### 4.9 初始化自愈 `UxDepSetup`

Termux 上游 `vim 9.2.1400-1`（2026-11-29 构建）的 ELF `DT_NEEDED` 里有 `libpixman-1.so` / `libacl.so`，
但 deb 的 `Depends` 只写 `libiconv, libsodium, ncurses` —— 装完就 `CANNOT LINK EXECUTABLE`。
（已核实：官方 deb sha256 与设备 md5 都和 dpkg 记录一致，**是上游漏声明，不是本 APK**。）

`UxDepSetup` 挂在两个**既有**钩子上（不需要改 smali）：`UxBootstrapGate.ensure()`（bootstrap 就绪 /
刚解压完）和 `DefaultTermuxConfig.installIfNeeded()`（进程启动）。缺库才后台
`apt-get install -y libpixman libacl`（索引空先 `apt-get update`），日志 `files/ux-dep-setup.log`，
节流戳 `$PREFIX/var/lib/ux-dep-setup.stamp`（随「重建环境」一起被清，所以重建后会立刻重试）。
库齐时只多一次 `File.exists`，不联网。

---

## 5. 已下线功能（只留教训，代码已删）

### 5.1 Linux 容器 + XFCE 桌面（v26 彻底删除）

用户决定**不再由 App 管容器**，改自己用脚本装。已删除：`UxLinuxActivity.java` + 31 个 smali、
`assets/ux-rootfs-install.sh`、`assets/ux-desktop.sh`、`assets/proot-aarch64`（1.4MB）、manifest `<activity>`。
`build-svc.sh` 已改成**反向校验**（这些文件/字符串一旦回流就构建失败）。VNC 远程客户端与此无关，未动。

留给以后做脚本安装的结论（**别重复踩**）：

- 解压 rootfs **必须用宿主 tar**（`xz -dc | tar xf -`），proot 里跑 tar 慢到不可用。
- rootfs 完整性判定要 `-e` / `-L` 双判：Alpine 的 `/bin/sh -> /bin/busybox` 在宿主看是断链。
- `du -sh` 会把 `cannot read directory` 告警混进 stdout，只取「首个数字开头的行」。
- **容器内命令卡死 = proot fork 死锁**：Termux 仓库的 proot 5.1.107.102 在本机内核上
  `clone()` 反复返回 `-513`。换 **proot-me 5.3.0 静态版**后正常。与 `-0` / `--link2symlink` /
  `PROOT_NO_SECCOMP` / job control 都无关。
- 生成启动脚本的 heredoc **必须转义运行时变量**（`\$HOME`），否则写盘时就展开成空值。
- Alpine 必须固定 **3.22**（3.24 的 apk-tools 3.0 用 `O_TMPFILE + linkat` 原子写，proot 不支持）。
- Debian 的结论反复过，最终定性：**不是 seccomp、不是 `--link2symlink`、不是设备硬限制**，
  是当时损坏的 rootfs / 临时配置状态；干净重装 + 默认参数即可跑。之前记的
  「Android 17 拦截 glibc」是**误判**，别再照着查。

### 5.2 条件动作规则（v10 加、v12 删）

曾做过「识别界面文字/控件 → 点击/滑动/长按」的规则功能（`UxRuleStore/Engine/Panel`），
用户试用后明确不要，已彻底移除。**现在没有这套代码，也不在功能清单里**；用户若再提，从零做。

### 5.3 智能录制 / 按控件录制（v31 加、v32 删）

用户最初的诉求是真问题：淘宝签到这类操作「页面慢、按钮挪位、弹窗遮挡」，坐标录制必挂。
v31 做了一套按控件录制的模块（`UxSmartStore` / `UxSmartFlow` / `UxSmartPanel`，约 2400 行 Java）：
被动监听 `TYPE_VIEW_CLICKED` 记 `viewId/text/desc/窗口键`，回放时等窗口 + 轮询找控件 + `ACTION_CLICK`，
滑动用一次性全屏层采样，坐标只作兜底。技术上是通的（真机录「设置→存储空间」回放点中，日志里
控件 bounds 与录制点不同），**但用户实测后判定不好用，要求整体移除**，v32 已删干净。

**别急着再写一套。** 复盘下来，"不好用"不在匹配算法，在交互本身：

- **录制期要用户配合**：滑动得点浮条「记手势」再画一笔，返回得点「返回」，等页面加载没有自动兜底；
  用户心里的模型是「我操作一遍，它全记下来」，实际是「操作 + 额外点三四个按钮」。
- **回放是黑盒**：等 6 秒找不到控件就落坐标，用户看不出"它在等什么/为什么点到别处"，
  只能看 logcat（还要连电脑）。没有可视化的步骤树、没有单步重放、没有高亮当前在点哪。
- **录错了只能重录**：不能删单步、不能插一步、不能改选择器。
- **跨 App 任务不可靠**：一个任务绑一个包，多 App 串联、页面栈回退都要手工补「返回」步骤。

如果以后还要碰这个方向，先解决"看得见 + 改得动"（步骤树 UI、单步调试、改选择器），
再谈匹配算法。**当前仓库里没有任何 `UxSmart*` 代码**，`build-svc.sh` 有反向校验防止回流。

---

### 5.4 脚本签到（v33 框架 + v34 界面、v35 移除）

用户先说「青龙面板这种脚本签到更可靠一点」，做完框架又要求加 GUI（「我希望有 gui 放工具页面」），
v34 两个都做完、真机六条链路全通过。**两天后用户直接说「算了，清理掉」**，v35 整体移除：
3 个 Java 类、`vnc-lab/signin/` 源码目录、`assets/ux-signin`、工具页第三张卡、两处启动钩子，
`~/.signin` 与 crontab 也从手机上清掉（备份在 `vnc-lab/tmp/removed/signin-backup.tar`）。

**为什么用不上（真正的死因，不是实现问题）**：签到目标是 App，而 App 的签到入口靠 UI 才有
（汽水音乐要登录、要进「我的/VIP天天送」、还会弹窗）；纯接口这条路由 App 侧签名挡死
（qishui-api 需要 `x-helios`/`x-medusa` 头，sessionid 还得抓包），cron 跑脚本点不了屏幕。
所以这个框架只能签「有公开 HTTP 接口」的站点，而用户真正想签的恰恰是一个 App。

**留下来还能用的经验**：

- 青龙那套的核心是「定时 + 脚本 + 日志 + 失败通知」，Web 面板只是壳；Android 上跑不起 Docker，
  真要重做就照这个内核做，别搬青龙。
- Termux cron：`cronie` 的 `crond` **没有 `-b`**（打了就 usage），默认即后台，用 `-P` 继承 PATH；
  `termux-job-scheduler` 在精简 bootstrap 里**不存在**，别找。
- crontab 落在 `$PREFIX/var/spool/cron/crontabs/<user>`，**App 读不到也不该读** —— 若还要让界面
  显示定时，必须另存一份自己格式的文件（v34 存在 `~/.signin/schedule`），且保存仍走同一个
  `setup.sh`，保证界面和命令行是同一条路。
- 判断能不能脚本化：请求头有没有 `sign/x-sign`、时间戳是否参与签名、**同一请求重放两次报不报签名错**。
  三条里中一条就别做（大厂 App 基本全中）。
- 两个 UI 坑可复用：小窗对话框 + 键盘会把标题顶出屏幕 → **全屏对话框 + `SOFT_INPUT_ADJUST_RESIZE`**；
  固定高度的输出框内容少时留一大片白 → 高度按行数长、给上限。
- 反向校验的写法（v35 起）照 `UxSmart*` 那套抄：源码文件不许存在、smali 不许有 `UxSignin*`、
  `grep -r UxSignin` 必须为空、assets 目录不许存在、工具页不许有 `ux_tool_signin`。

### 5.5 proot 容器（v36 为装青龙又试了一次，仍不通）

不是功能下线，是**别再选的路线**。为了跑青龙（它自带安装脚本只认 alpine/debian/ubuntu，
还要写 `/etc/nginx`、跑 nginx），这次拿 Termux 仓库的 proot + 清华 LXC 的 Debian bookworm rootfs
重新试，结论比 v26 更硬：

- 宿主侧 `timeout -s KILL proot ... /bin/bash -c 'echo A'` 能过；**进去再 fork 任何东西就挂**
  （`/bin/true` 都不返回，40s 后 KILL，RC=137），外部看是父进程 `D` 态、子进程 `t (tracing stop)`。
- `--link2symlink` / `--kill-on-exit` / run-as vs ssh / pty vs 管道，**四种组合结果一致**；
  `dpkg` 四次死锁（连只装 `ca-certificates` 也一样）。
- proot 专属坑还有两个：`bash -s < script` 会挂，只能 `-b script:/provision.sh` 单文件 bind；
  `/etc/resolv.conf` 在 Debian 镜像里是指向 systemd stub 的符号链接，必须先 `rm -f` 再写。
- Android 侧：`tar -xJf --hard-dereference`（`fs.protected_hardlinks` 会让还原符号链接返回 EPERM）；
  `env -u LD_PRELOAD` 再进 proot，否则 termux-exec 的预加载库会干扰。

**没有再去试 proot-me 5.3.0**（5.1 说它能跑）：青龙在 Termux 原生已经跑通，没必要为容器再花时间。
真要再碰容器，先按 5.1 换 proot-me 5.3.0 验证 fork 是否恢复，再谈装什么。

---

## 6. 调试产物与文档维护

**所有调试垃圾放 `vnc-lab/tmp/`**，禁止在 `vnc-lab/` 根目录留临时文件：

| 类型 | 路径 |
|---|---|
| 构建中间目录 / unsigned APK / `.idsig` | `tmp/build/` |
| JVM scratch | `tmp/jvm/` |
| 真机截图 | `tmp/screenshots/` |
| 构建/运行日志 | `tmp/logs/` |
| UI 审计 / 诊断产物 | `tmp/diag/` |

**每个阶段结束必须更新三处**（缺一不可）：

1. `AGENTS.md` — 第 0 节状态 + 对应功能小节 + 新踩的坑；
2. `CONVERSATION-HISTORY.md` — 追加时间线（日期 → 用户原话 → 根因 → 改动 → 验证 → 遗留）；
3. `.workbuddy/memory/YYYY-MM-DD.md` — 当日工作日志（append-only）。

---

## 7. 真机调试速查

```bash
# 探活
./vnc-lab/tmp/adbp.sh shell 'echo ok'
# 装包
./vnc-lab/tmp/adbp.sh install --no-incremental -r vnc-lab/termux-uxsvc-signed.apk
# 冷启动 + 截图
./vnc-lab/tmp/adbp.sh shell 'am force-stop com.termux; am start -n com.termux/com.termux.app.TermuxActivity >/dev/null; sleep 5; screencap -p /data/local/tmp/s.png'
./vnc-lab/tmp/adbp.sh pull /data/local/tmp/s.png vnc-lab/tmp/screenshots/x.png
# 看应用私有文件
./vnc-lab/tmp/adbp.sh shell 'run-as com.termux sh -c "ls -la files/home"'
```

**输入与手势的坑（1080×2340）：**

- `input keyevent 4` 在 Termux 里**等于退出 Activity**（直接掉桌面），别用它收键盘。
- `input keyevent 111`（ESC）会把 `^[` 写进终端，还会打断正在跑的 `opencode run`（表现为 `^C`）。
- `input keyevent 82`（MENU）会同时拉开抽屉和上下文菜单 —— 截图验证抽屉最省事。
- 长按用 `input swipe x y x y 1200`；松手位置压在浮动菜单上会误触菜单项。
- 坐标按**物理像素**算：Read 展示的是缩放图（500×1080），换算系数 ≈ 2.166。
- 关闭软键盘后**第一次点击常被吃掉**，脚本里连点两次更稳。

**无障碍服务**：重装 APK / `force-stop` 后 MIUI 会解绑，需重新打开；
`capabilities` 应为 33（窗口读取 32 + 手势 1），用 `dumpsys accessibility | grep -A12 UxClickService` 核对。
