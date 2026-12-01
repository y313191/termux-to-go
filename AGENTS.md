# Termux To Go 定制版 — 工作目录规范

> **给接手的 AI**：这是一个基于 Termux 二次打包的定制 APK，通过 smali 注入叠加了
> 首页 / 文件 / 远程 / 服务 / 工具 五个页面、自动点击器、跳开屏广告、终端抽屉卡片和长按「问 AI」。
>
> **读法**：先读第 0 节「当前状态」——那是"现在在哪、哪些是坑、别重复查什么"；
> 要动手时看第 2 节命令；改某个功能再翻第 4 节对应小节。
> 逐日工作日志在 `.workbuddy/memory/YYYY-MM-DD.md`，完整对话时间线在 `CONVERSATION-HISTORY.md`。

---

## 0. 当前状态（v31，2026-12-01）

### 0.1 代码与版本

| 项 | 值 |
|---|---|
| 当前版本 | **v31**（智能录制：按控件录制/回放 + 滑动，工作区干净） |
| 上一个 tag | `v30`（重复类清理）、`v29`（问 AI 去噪音）、`v22`（容器不再自动启动） |
| 工作区 | 干净（`git status` 应无改动；只有 `tmp/` 与 APK 被忽略） |
| 构建产物 | `vnc-lab/termux-uxsvc-signed.apk`，44M，**与当前源码一致**，已装真机验证 |
| 源码类 | `vnc-lab/ai-src/com/termux/app/ux/` 共 37 个 `.java` |

**回滚方式**：`git checkout v22 -- .` 回容器时代，或 `git reset --hard v31` 回到当前。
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
| 工具 | **自动点击器**（单点/多点，点击+滑动）、**智能录制**（按控件录制/回放）、**跳开屏广告** | `UxToolPage`、`UxAutoClickerPanel`、`UxSmartPanel`、`UxSmartFlow`、`UxClickService`、`UxAdSkip*` |
| 终端抽屉 | 左边缘拉手拉开，「AI 工具」分组 + **OpenCode 安装卡片** | `UxAutomationDrawer`、`UxDrawerHandle`、`UxOpenCodeIcon`、`UxSessionLauncher` |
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
   历史上「App 内 Debian 跑不起来」的结论反复过，最终定性见 5.1，别再从 seccomp / `--link2symlink` 重新查。
4. **MIUI 重装 APK 会解绑无障碍服务**：`settings get secure enabled_accessibility_services` 变 `null`，
   自动点击器 / 跳广告 / 智能录制会静默失效，必须走系统 UI 重新打开（或 `vnc-lab/regrant-a11y.sh`）。
   **`am force-stop com.termux` 同样会解绑**（服务在本进程里），测完别直接用 force-stop 清状态，
   要么改用 `regrant-a11y.sh`，要么做完再授权一次。

### 0.5 可能接续的需求（用户提过 / 文档留白处）

- 智能录制的延伸（用户还没提，但结构已经留好）：定时执行（配 automation）、失败重试、
  多任务串跑、把任务导出成 JSON 分享；混合渲染页面（不暴露控件）只能靠「记手势」的坐标步骤，
  再加就得走截图 + 模板匹配，那是另一套东西。
- 抽屉里继续加卡片：`UxAutomationDrawer.tile()` + 主题辅助方法现成，照 OpenCode 卡片抄。
- 问 AI：多轮对话、附加多个文件、把回答写到文件而不是终端。
- 工具页的「条件动作」曾被实现又删除（见 5.2），用户目前不要，别自作主张恢复。

---

## 1. 目录结构

```
./
├── AGENTS.md                 本规范（先读第 0 节）
├── CONVERSATION-HISTORY.md   对话时间线（v1→v29）
├── jdk/                      JDK（编译链）
├── android-sdk/              platform-tools/adb、platforms/android-36、build-tools/36.0.0
├── termux-app/               原版 Termux 工程，提供签名密钥 app/testkey_untrusted.jks
├── tmpbuild/                 内置原生二进制（frpc / bore）
└── vnc-lab/                  主工作区
    ├── build-svc.sh          ★ 唯一构建入口（7 步）
    ├── ai-src/com/termux/app/ux/   ★ Java 源码（37 类，编译后覆盖 smali_classes17）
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
- 坐标录制天然脆：页面慢、按钮挪位、弹窗遮挡就失效。要按控件录制请用 4.10 的智能录制（两者独立）。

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
- 抽屉内容（v28 起）：「自动化」标题 + 「AI 工具」分组 + OpenCode 卡片。
  卡片 = `UxOpenCodeIcon`（自绘 favicon 几何：深底 `#131010` + 白「回」字 + `#5A5858` 内块，
  22% 圆角裁切；ux 代码编译期没有 `R`，只能自绘）+ 名称 + 状态胶囊（安装/已安装）+ 单行副标题。
  徽标放**标题行右侧**，副标题 `setSingleLine`，否则 240dp 抽屉里会折两行。
- 点卡片 → 关抽屉 → `UxSessionLauncher.start()` 新开标签跑
  `curl -fsSL https://hope2333.github.io/repo/install.sh | sh -s -- --install opencode`，
  尾部 `read -r _` 停留看日志；状态只看 `$PREFIX/bin/opencode` 是否存在。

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

### 4.10 工具页：智能录制（v31）

解决的是「在某 App 里点一次签到」这种要**反复做、但页面会变**的活。和 4.5 的坐标点击器**完全独立**：
自己的存储（`uxsmart` prefs）、自己的浮条、自己的运行状态；唯一共用的是 `UxClickService` 这个无障碍连接
（一台设备只能有一个 a11y 服务，这是硬约束，不是设计选择）。

- **文件**：`UxSmartStore`（模型+JSON）、`UxSmartFlow`（录制/回放/浮条/快照）、`UxSmartPanel`（UI）。
- **一个步骤（Step）存什么**：`viewId`（`pkg:id/name`）、`text`、`desc`、`cls`、`pkg`、
  `win`（`pkg/窗口类名`）、`x/y`（录制点，仅作兜底）、滑动再加 `x2/y2/dur`、`delay`（前一步到这一步的间隔）、`timeout`。
- **录制是"被动"的**：不加全屏层，用户照常用手点，服务从 `TYPE_VIEW_CLICKED` 事件里抓控件指纹。
  所以录制不会吃触摸、不会挡屏幕；这也是「一边截图一边录」可行、而坐标录制不可行的原因。
- **回放顺序**：等窗口（`win` 对上）→ 轮询找控件（`viewId` → `text` → `desc` → 全树扫描，250ms 一次）
  → `ACTION_CLICK`（不可点就向上找可点父节点，再不行才点 bounds 中心）→ 都不行才回退录制坐标。
  `timeout` 默认 6s，任务菜单可调 3/6/10/15s；`fallbackCoord` 可关，关了就是找不到即停。
- **功率点：click 事件比页面切换晚**。用户点「存储空间」后，事件到达时新页面已经铺好了，
  这时按坐标回查会拿到**新页面**上的控件（实测取到了「音频」）。所以录制期间在
  `TYPE_WINDOW_CONTENT_CHANGED` 上节流 150ms 拍**界面快照**（只存有名字的控件 + bounds），
  点击时用「点击前」的快照解析标签，而不是点击后现查。
- **快照选哪个控件**：按「控件中心到手指的距离」排序，但对 id 结尾是 `title` 的加分、
  `summary/description` 的减分 —— 列表行的副标题常带会变的数字（"已使用 85% - 还剩 9.70 GB"），
  拿它当选择器回放必挂。
- **`viewId` 要 `flagReportViewIds`**：`UxAdSkipEngine.applyServiceInfo()` 里已加上
  （`0x40|0x10 = 0x50`），XML 也同步；漏了这个 flag，`getViewIdResourceName()` 返回 null，
  就只能靠文字匹配。
- **自己的窗口不算"当前窗口"**：浮条 / 手势层也是 window，`TYPE_WINDOW_STATE_CHANGED` 里必须
  过滤掉本包，否则录滑动那一步会被盖成 `com.termux/...`，回放永远等不到这个窗口。
- **回放前先拉起目标 App**：`play()` 里比对前台包名，不一致就 `getLaunchIntentForPackage`。
  没有这一步，任务会在 Termux 里空转 6 秒后按坐标点击，把**我们自己的界面**点走（踩过：
  一点任务就跳到「服务」页）。
- **滑动**：浮条「记手势」→ 一次性全屏层画一笔，位移 > 24dp 记为 swipe，否则记为坐标点击。
  为什么不用"用户自己划一下就自动记"：a11y 拿不到别的 App 的原始触摸，只能靠一次性层去采样。
- **浮条**：录制条 = `步数 / 记手势 / 返回 / 等 2s / 完成 / 取消`，可上下拖动（避免压住要点的按钮）；
  运行条 = `▶ 运行 n/m · 动作` + 停止。
- **日志**：`adb logcat -s UxSmart` 能看到每一步「click by widget ... @ Rect」或
  「widget not found, fallback to x,y」——排查回放只信这个，不要靠猜。

**真机验证过的链路**（Redmi Note 8，设置 App）：录制「点存储空间 → 划一下」→ 存成 2 步 →
回放时自动拉起设置 → 按 `android:id/title · "存储空间"` 点中（日志里 bounds 与录制点不同，
说明确实没走坐标）→ 滑动把存储页滚到底。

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
