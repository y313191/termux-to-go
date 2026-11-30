# Termux To Go 定制版 — 工作目录规范

> 这份文档给接手本目录的 AI / agent 阅读。项目是一个基于 Termux 二次打包的定制 APK，
> 通过 smali 注入方式叠加了服务页、文件页、远程页、工具页和自动点击器。
> 配套的逐日工作日志见 `.workbuddy/memory/2026-11-28.md`，聊天记录见 `CONVERSATION-HISTORY.md`。

---

## 1. 目录结构

```
./
├── AGENTS.md                 本规范文档
├── CONVERSATION-HISTORY.md   完整聊天记录摘要（给其他 AI 理解上下文）
├── cleanup_workspace.py      一次性清理脚本（dry-run / --apply）
├── jdk/                      JDK（编译链依赖）
├── android-sdk/              Android SDK：platform-tools/adb、platforms/android-36、
│                             build-tools/36.0.0（d8.jar、apksigner.jar）
├── termux-app/               原版 Termux 工程，提供签名密钥
│                             app/testkey_untrusted.jks
├── tmpbuild/                 构建期原生二进制
│                             frp/frp_0.72.0_android_arm64/frpc
│                             bore/arm64/bore
└── vnc-lab/                  主工作区
    ├── build-svc.sh          ★ 唯一构建入口（7 步链，最后一步为 adb 安装）
    ├── ai-src/com/termux/app/ux/   ★ Java 源码（28 个业务类：3 个跳广告）
    ├── ai-stubs/             javac 编译期 stub（不进 dex）
    ├── apk-i18n/             ★ 反编译后的 APK 工程（smali + 资源 + Manifest）
    ├── apktool.jar / apktool-framework/   apktool 及框架
    ├── tmp/                  ★ 所有调试/构建垃圾的统一归置目录（见第 6 节）
    │   ├── build/            构建中间目录、unsigned.apk、javac 验证目录
    │   ├── jvm/              JVM scratch（TMPDIR）
    │   ├── screenshots/      真机截图
    │   ├── logs/             构建日志
    │   └── diag/             UI 审计 / VNC 诊断产物
    ├── termux-defaults/      内置 termux.properties / colors / font
    ├── webui/index.html      文件浏览器单页
    ├── pngtool.py            纯 Python PNG 重编码（绕过 Read 图片哈希缓存）
    ├── regrant-a11y.sh       无障碍服务重新授权辅助脚本
    ├── termux-uxsvc-signed.apk    ★ 最终产物
    ├── oss/ avnc-src/ yb-js/ yuanbao-*.js/html   参考源码 / 内置前端
    └── fetch_deps.sh         依赖下载脚本
```

## 2. 构建

```bash
cd vnc-lab
bash build-svc.sh              # 构建 + 签名 + adb 安装到 192.168.10.11:39003
bash build-svc.sh --no-install # 只构建，不安装
```

7 步链：`javac → d8 → baksmali → 拷贝原生二进制/资源 → 注入 smali + 数十项校验 → apktool build + apksigner → adb 安装`。
`--no-install` 只跑前 6 步。所有中间产物落在 `vnc-lab/tmp/`（见第 6 节），不在工作区根目录留垃圾。

**构建脚本里写死了绝对路径**（`ROOT=/home/yi/WorkBuddy/2026-11-26-15-36-06`）、设备地址
（`192.168.10.11:39003`，无线调试端口会变，见第 7 节）、签名口令（`xrj45yWGLbsO7W0v`），
换机器/设备要改开头几行。

**adb 调试**：每条 adb 命令之间 adb server 会被环境回收，手工调试时把「connect + 实际操作」
写在同一条命令里；`vnc-lab/tmp/adbx.sh` 是现成包装器（`start-server → connect → 轮询 devices → exec`），
用法 `bash tmp/adbx.sh shell input tap X Y`，连不上会以 `ADB_UNAVAILABLE` 退出。
无线调试端口失效需重新配对：`adb pair IP:配对端口 配对码`，再 `adb connect IP:连接端口`。
产物：`vnc-lab/termux-uxsvc-signed.apk`（约 44M）。

重建脚本时注意三个坑：
- `apksigner` 包装脚本会重置 PATH 导致找不到 `java`，必须直接
  `java -jar android-sdk/build-tools/36.0.0/lib/apksigner.jar sign ...`；
- apktool 构建必须 `-p vnc-lab/apktool-framework`，否则报
  `Could not create framework directory: /root/.local/share/apktool/framework`；
- dex→smali 走 `apktool d` 自带的 baksmali，不要用 cmdline-tools 里的 baksmali
  （JCommander 版本冲突会抛 `NoSuchMethodError`）。

## 3. 注意事项（踩过的坑）

1. **/tmp 只有 10MB tmpfs**：JVM scratch 必须留在项目内，构建脚本已设 `TMPDIR=$L/tmp/jvm`。
2. **安全删除钩子**：一次 `rm` 目标超过 50 个会被拦截，且 `set -e` 下会静默中断。
   构建脚本用 `mktemp -d build-XXXXXX`，清理时按「一个目录算一个目标」删除。
   不要用 `rm -rf` 清 `ai-smali3`，apktool 的 `-f` 会自行重建。
3. **`ls | head` 会触发 SIGPIPE**，配合 `set -o pipefail` 会让构建静默 exit 141。
   脚本里改用 `sed -n '1,40p'`。
4. **编译期 stub 绝不能进 dex**：`UxBasePage` 等 7 个 stub 由白名单排除。
5. **重签名密钥**：`termux-app/app/testkey_untrusted.jks`，口令在 build-svc.sh 第 239 行。
6. **MIUI 无障碍服务**：重装 APK / force-stop 后系统会解绑服务，
   `settings get secure enabled_accessibility_services` 变 `null`，必须走系统 UI 重新打开。
7. **MIUI 右边缘手势**会吞掉从物理边缘起手的拖动，悬浮菜单默认内缩 48dp、`minX=20dp`。
8. **截图坐标**：真机物理分辨率 **1080×2340**，Read 工具展示的是缩放图，
   `adb shell input tap/swipe` 用物理像素，必须换算；优先用 `uiautomator dump` 的真实 bounds。
9. **Read 图片去重**：按内容哈希缓存，同图换路径不会重新展示 —— 用 `pngtool.py` 重编码绕过。
10. **页面标题规范**：所有一级页头统一 `24sp/f + BOLD + 主题主文字色`；XML 页面由
    `styles.xml` 的 `UxPageTitle`（24sp）控制，Java 注入页面写死 24f；副标题统一 12.5sp/f。
    VNC 内部「桌面」是二级标题，布局里单独覆盖为 18sp，远程页一级标题为「远程」。
11. **悬浮菜单规范**：只保留「收起」，无「关闭」、无「已就绪」、无模式切换器；
    菜单宽度常量 132dp（smali 里 float `0x43040000`）。
    **v13 起悬浮按钮由长条改为正方形四宫格图标**：`UxClickOverlay` 内部类 `GridIconView`
    自绘 2×2 圆角方块（左上黄 `#FFBB12`/右上蓝 `#2E77ED`/左下灰 `#7A7A7A`/右下蓝 `#2E77ED`），
    按钮尺寸 48×48dp（`menuLp` 与 `clampMenu` 默认尺寸都改，别再写回 44×72 的「≡」长条）。
    单点模式蓝色圆圈标记可在菜单「点击标记」开关里收起来：`UxClickStore.Settings.showMarker`
    （默认 true）持久化，overlay `setMarkerVisible()` + Host 回调 `onMarkerVisibilityChanged`，
    服务在 `pushSettingsToOverlay()` 里同步。

## 4. 自动点击器关键实现

- `UxTouchGuard.java` 吞掉无障碍服务自注入事件，解决「单点只点一次就停止」。
- 单点/多点循环配置分离：`singleLoopForever/singleLoopCount` vs `loopForever/loopCount`。
- 悬浮菜单位置持久化 `menuX/menuY`；`Gravity.TOP|END` 下 x 是从右边缘向左的内缩量。
- 蓝色标记圆圈只在单点模式显示，多点模式移除，切回单点恢复。
- **横竖屏坐标适配**（`UxClickOverlay.adaptMarkerToScreen`）：坐标存绝对像素，
  竖屏 (1080×2340) 拖到 y≈1587 后再进横屏游戏 (2340×1080)，圆圈会越出屏幕底部
  且注入点击被丢弃，表现为「圆圈消失 + 点击无反应」。修法：坐标一旦超出当前屏幕，
  按宽高互换比例回拉（`nx=x*w/h, ny=y*h/w`），并同步刷新窗口与持久化；
  只在越界时动作，所以反复切换不会漂移。注册 `DisplayManager.DisplayListener`
  保证单点未运行时也能响应旋转。
- 首次权限引导 `UxPermissionGuide` 共 5 项，第 5 项「自动点击 · 可选」走无障碍服务。

> **已移除：条件动作规则（原 v10，后于 v12 删除）。** 曾为自动点击器页「条件动作 → 设置」
> 子页面（`UxRuleStore`/`UxRuleEngine`/`UxRulePanel`，识别文字/控件后点击/滑动/长按）。
> 用户最终决定不要该功能，v12 已彻底移除三个类及其在 `UxClickService`（`reloadRules`/
> `swipeAt`/`longPressAt`）、`UxAutoClickerPanel`、`UxToolPage` 和 `build-svc.sh` 中的全部接入。

## 5. 跳开屏广告（工具页第四张卡片）

新增于 2026-11-29，沿用自动点击器同一个无障碍服务，不新增授权项。三个类：

- `UxAdSkipStore.java` — 独立 `shared_prefs/ux_adskip.xml`（JSON 单键），配置 `enabled/scanWindowMs/scanIntervalMs/blacklist` 与统计 `skippedCount/lastSkipPkg/lastSkipAt`。默认关闭、窗口 8000ms、间隔 400ms。与点击器配置完全隔离。
- `UxAdSkipEngine.java` — 识别+注入引擎，由 `UxClickService.onAccessibilityEvent` 喂事件。
- `UxAdSkipPanel.java` — 工具页详情面板，卡片入口在 `UxToolPage`。

**面板 UI 约定（v5，2026-11-29）**：统计卡片中「已跳过次数」为 30sp 大数字；
「最近跳过」独占整卡宽度，分三行显示应用名（`getApplicationLabel`，缓存按包名）、
完整包名（单行 MIDDLE 省略 + 长按 Toast）和时间胶囊。**不要把标签与长值放在同一行**
（`label weight=1 + value wrap_content` 会被长包名挤压换行）。所有可能过长的值
（如排除名单）统一用 `singleLine + ellipsize + maxWidth`，不要用 `substring` 手截。
「识别设置」卡里的三行必须留 8dp 间距（`addSettingRow`），不要紧贴。
页面底部**不放说明/介绍卡**（用户明确要求，v5 曾加过 ⓘ 信息卡后已移除）；
需要解释时只放在「开关」卡的描述文案里。

无障碍配置：`ux_click_service.xml` 打开 `canRetrieveWindowContent=true` + `TYPE_WINDOW_CONTENT_CHANGED`，
`applyServiceInfo()` 在运行时再设一次（APK 热更新时系统不重读 xml）。`capabilities` 应为 33
（窗口读取 32 + 手势 1），用 `dumpsys accessibility | grep -A12 UxClickService` 核对。

**检测策略的核心约束（改动前务必读懂，否则会重新引入误触）：**

1. **只认明确的跳过词**：`SKIP_WORDS` 仅含 `跳过/skip/btn_skip/splash_skip` 等。
   **严禁加入 `close`/`关闭`/`×`/`dismiss`/`取消`/`cancel`** —— 应用内对话框的取消按钮会被误点，
   且 view 的 `resource-id`（如 `btn_close`、`dialog_dismiss`）也拼进匹配文本，加了就出事。
2. **只在跨包进入时激活一次**：`onEvent` 里窗口重启条件**只允许 `!pkg.equals(windowPkg)`**。
   曾因写入 `|| now >= scanUntil` 导致 App 内随便弹个对话框都重启完整扫描窗口，
   这是「点掉软件里面取消按钮」的直接元凶。同包内的 Activity/对话框切换一律忽略。
3. **轮询必须无条件续期**：`scanRunnable` 结尾直接 `arm(interval, true)`，不能走带节流的
   `arm()` 分支。早期版本节流看到刚写入的 `lastScanAt` 直接 return，`postDelayed` 永不执行，
   扫描只跑一次就死，延迟渲染的跳过按钮永远漏掉。
4. **位置约束**：目标须在顶部 45% 或右侧 38% 区域，且宽 < 35% 屏宽、高 < 18% 屏高；
   v7 追加**左下/右下角的极小控件**（cy>70%屏高、cx<25%或>75%屏宽、宽<18%屏宽、
   高<10%屏高）——酷安 Pangle 跳过按钮实测在左下 `[36,1769][102,1819]`（1080×2340）。
   底部中央的对话框按钮仍然被排除。
5. 窗口期 550ms 首扫（避开 MIUI 启动快照），内容变化事件 80ms 加速扫描，每窗最多点一次。
6. 自动点击器 `isRunning()` 时引擎完全让路，两者互斥共用手势通道。
7. **用户交互熔断**（v3 新增、v4 收敛、v9 精简事件）：只认 `TYPE_VIEW_CLICKED`；
   `SCROLLED/LONG_CLICKED` 已从 xml 与 `applyServiceInfo()` 移除（v9），避免全系统滚动
   都唤醒服务。用户在目标包内点击 → `stopWindow()` 永久结束本窗扫描。
   `press()` 里先设 `selfClickUntil = now + 1200ms`，避免自己注入的
   `dispatchGesture` 产生的 VIEW_CLICKED 误触熔断。
8. **同包 Activity 切换不动作**（v4 修正）：v3 曾写成 `stopWindow()`，会误杀
   SplashActivity→AdActivity 同包开屏；现为忽略，靠交互熔断防误触。
9. **负向词表 `BLOCK_WORDS`**（v3 新增）：含 `取消/关闭/cancel/close/dismiss/返回` 等词的节点
   一律跳过，即使同时命中 skip 词。注意 smali 里出现这些词是**排除表**，不是触发词，勿误删。
10. **可见性与长度**：只点 `isVisibleToUser()==true` 的节点；text 长度 > 20 字符不点。
11. **Activity 名软过滤**（v3 新增）：`looksLikeInAppActivity()` 对明确含
    setting/file/remote/manager/detail 等词的 Activity 不开扫描窗口；含 splash/launch/welcome
    等词则始终视为开屏。混淆短名仍扫描，靠交互熔断兜底。

**为什么不用 GKD 式按 App 规则库**：检索确认 GKD 靠 13000+ 条「包名+Activity+选择器」订阅规则
做到低误触（https://devpress.csdn.net/v1/article/detail/161093687）。
本项目无规则库，只能用「跨包进入 + 交互熔断 + 负向词 + 位置 + 可见性」多重通用约束逼近，
代价是混淆的包名/自绘控件可能漏跳。**漏跳可接受，误点应用内按钮不可接受。**

**v4 修复「跳广告完全失效」的 5 个致命 bug（2026-11-29，务必勿回退）**：
1. **`looksLikeInAppActivity()` 条件写反**：v3 写成 `if (!looksLikeInAppActivity()) { scanUntil=0 }`，
   把开屏页窗口关掉、却给应用内页开窗——等于禁用跳广告。已改为 `if (looksLikeInAppActivity())`。
2. **`getRootInActiveWindow()` 在 MIUI 开屏期返回 null**：已加 `getWindows()` 多窗口遍历兜底，
   只扫描 packageName == windowPkg 的窗口 root（跳过输入法窗口）。
3. **同包 Activity 切换即 `stopWindow()`**：很多 App 开屏是 SplashActivity → AdActivity 同包切换，
   一刀切会杀死广告。已移除，改为对同包切换不动作（交互熔断负责防误触）。
4. **交互熔断包含 `VIEW_SCROLLED`**：开屏页 RecyclerView 自动滚动会产生 SCROLLED 事件，
   直接关掉扫描窗口，按钮还没扫描到就没了。已改为**只认 `TYPE_VIEW_CLICKED`**。
5. **`BLOCK_WORDS` 含裸 `close`**：误杀 id 为 `btn_close_ad` / `ad_skip_close` 的合法跳过按钮。
   已改为**负向词只匹配可见文本，不匹配 resource-id**。

**Coolapk / 穿山甲（Pangle）适配（v6，2026-11-29）**：酷安开屏广告的跳过控件来自
`com.byted.pangle.m:id/tt_splash_skip_btn`，常位于**副窗口**，
`getRootInActiveWindow()` 仍指向主页面树，旧版只在 active root 为 null 时才遍历
`getWindows()`，所以 QQ 音乐（广告在主窗口）能跳、酷安漏跳。现改为每次扫描都遍历
`windowPkg` 拥有的全部交互窗口（酷安额外允许 Pangle 宿主窗口），active root 仅作兜底；
`SKIP_WORDS` 显式加入 `tt_splash_skip_btn`。
**v8 窗口劫持守卫**：Google 搜索栏（`com.google.android.googlequicksearchbox`）会在别的 App
开窗时发 `WINDOW_STATE_CHANGED`，2 秒内把 `windowPkg` 从酷安抢走，导致后续扫描全打在
搜索栏/桌面上。已把该包加入 `IGNORED`，并加 `canStealWindow()`：前台另有非系统 App 时
拒绝后台包抢窗；active root 为 null（MIUI 开屏常见）时仍放行，避免漏掉酷安自己的 OPEN。

**后台资源开销（v9 实测，2026-11-29）**：跳广告开启、服务常驻时，空闲 20 秒 Termux 进程
CPU 时间仅 +0.01s（约 0.05% 单核），PSS ≈ 67MB / RSS ≈ 180MB（含 Termux 主页面，不是跳广告
单独占用）。轮询只在跨包开窗后的 `scanWindowMs`（当前 10000ms）内以 400ms 间隔运行，
窗口结束即 `removeCallbacks`，空闲时**没有任何定时任务**。面板 1.5s 刷新只在页面可见时注册，
`onHide()` 即移除。v9 把事件类型从 5 种精简为 3 种（去掉 SCROLLED / LONG_CLICKED），
进一步减少全系统滚动时的服务唤醒。`notificationTimeout=100` 做事件合批。

**运行时诊断日志**：保留 `OPEN / SEE / MATCH / HIT / PRESS / TAP / CUT / SCAN / scan error` 九个 tag（`UxAdSkip`），
`SCAN target=... active=... wins=N` 每 2.5s 最多一条，用来确认实际扫的是哪棵树。
低频且清晰。跳广告失效时用 `adb logcat -s UxAdSkip:D` 看链路：正常开屏应为
`OPEN → SEE(text=跳过) → MATCH(zone=true) → HIT`。哪一步断掉就查对应防线。

**真机验证（14:08）**：QQ 音乐开屏广告（跳过按钮在启动后 ~3 秒才出现，右上角
bounds=[901,108][1039,177]）完整命中并点击，`skippedCount` 正确增长、`lastSkipPkg` 更新。
设备连接：配对后实际端口 `192.168.10.11:39003`（旧 38133 失效），connect 与 install
必须写在同一条命令（adb daemon 跨命令重启会掉线）。

**验证边界**：真机无带开屏广告的 App，正向跳广告依赖用户实测。已验证项：构建/安装、
卡片与面板 UI、开关持久化、`capabilities=33`、普通界面误触计数保持 0、扫描每 400ms 持续运行
（logcat 打点验证过，打点已移除）。复测方法见 `CONVERSATION-HISTORY.md` 时间线末段。

## 6. 调试产物与文档维护规范

**所有调试垃圾统一放 `vnc-lab/tmp/`**，禁止在 `vnc-lab/` 根目录新建临时文件/目录：

| 类型 | 路径 | 例子 |
|---|---|---|
| 构建中间目录 / unsigned APK | `tmp/build/` | `build-XXXXXX/`、`termux-uxsvc-unsigned.apk`、`termux-uxsvc-signed.apk.idsig`（apksigner 生成，`build-svc.sh` 自动归位） |
| javac 静态验证 | `tmp/build/verify-XXXXXX/` | 编译产物、javac.log |
| JVM scratch | `tmp/jvm/` | `TMPDIR` 指向这里 |
| 真机截图 | `tmp/screenshots/` | `adskip-panel.png`、`tool-list-adskip.png` |
| 构建/运行日志 | `tmp/logs/` | `build-adskip-final.log` |
| UI 审计 / VNC 诊断 | `tmp/diag/` | `ui-audit/`、`vnc-diag-*/` |

`build-svc.sh` 已按此改造（`mktemp -d "$L/tmp/build/build-XXXXXX"`）。手工调试产生的文件也要
主动归位，**移交前根目录不应出现散落的 `build-??????/`、`*.png`、`vnc-diag-*`、`tmpjvm/`**。

**每个项目阶段结束后必须写文档**，供下一个 AI 无缝接手，三处缺一不可：

1. `AGENTS.md` — 更新规范/约定/踩坑（本文件）。
2. `CONVERSATION-HISTORY.md` — 追加时间线：日期 → 用户诉求 → 根因 → 改动 → 验证 → 遗留问题。
3. `.workbuddy/memory/YYYY-MM-DD.md` — 追加当日工作日志（append-only，不覆盖）。

## 7. 真机调试

**2026-11-29 更新：无线调试端口会变，旧地址 `192.168.10.11:38133` 可能失效。**
连接前先向用户确认当前端口；配对流程：
```
adb pair 192.168.10.11:<配对端口> <配对码>   # 配对成功一次即可
adb connect 192.168.10.11:<当前调试端口>      # 实测为 39003
```
**坑**：adb daemon 在每条 Bash 命令间会重启导致跨命令掉线 —— 把 `connect` 和后续操作
（`shell` / `install`）写在**同一条命令**里，否则报 `device not found`。
Redmi Note 8 (ginkgo)。若 TCP 端口可达但 adb `failed to connect`，说明端口不是 adb 或转发断了，
需用户在设备端确认无线调试开关。截图存 `tmp/screenshots/`，坐标以 `uiautomator dump`
的 bounds 为准（物理 1080×2340）。

## 8. 终端侧边栏（自动化抽屉）与 Linux 容器

**抽屉换内容**：`res/layout*/activity_termux.xml` 里 `left_drawer` 的会话列表
`@id/terminal_sessions_list` 被 `com.termux.app.ux.UxAutomationDrawer` 取代（ListView 保留但
`visibility=gone` —— `TermuxActivity` 仍会 `findViewById` 并 `setAdapter`，不能删）。
**两个变体 `res/layout/` 与 `res/layout-v22/` 必须同时改**，机器实际加载的是 v22 那份。

**打开方式（v18 起）**：左边缘竖条拉手 `UxDrawerHandle`（18×92dp，空闲 2.5s 后淡到 0.5 透明度）。
之前只靠边缘侧滑，在手势导航下会被系统「返回」抢走，所以改成显式按钮：
- 拉手是自包含 View：`performClick` 里向上找 `DrawerLayout` 祖先，反射 `openDrawer(View)` 打开
  `@id/left_drawer`。**不要**给拉手加 `layout_gravity="start"` 当作 DrawerLayout 的直接子 View，
  否则 DrawerLayout 会把它当抽屉面板；布局里用一层 `FrameLayout` 包住 TerminalView + 拉手，
  抽屉展开时 DrawerLayout 会把它盖住（自动隐藏，不需要监听开关状态）。
- **拉手可上下拖动（v20 起）**：`onTouchEvent` 里超过 `touchSlop` 的纵向位移进入拖拽态，
  位置存成 0..1 的 `y_frac`（`SharedPreferences` `ux_drawer_handle`），`onLayout`/`onConfigurationChanged`
  时按「父高 − 拉手高」的行程 `applyFraction()`，所以旋转、改分辨率都不漂移。拖动时用
  `startTrans + dy` 并 clamp 到 `[-base, +base]`；tap（未拖动）仍走 `performClick()` 开抽屉。
  拉手上画了上下两个小圆点提示可拖。
- 调试时点 `(25, 675)`（1080×2340 竖屏）即可拉开抽屉，不必再和系统手势打架。
- 注意 `input keyevent 111` 收起键盘后**第一次点击常被吃掉**，脚本里连点两次更稳。

**Linux 容器页 `UxLinuxActivity`**（`getrootfs.sh` 的图形化版）：选发行版 → 安装（实时日志）
→ 进入容器 / 重新安装 / 删除。要点：
- 安装脚本是 `assets/ux-rootfs-install.sh`，运行时解包到 `~/.suroot/`，靠 `@@STAGE:` /
  `@@INFO:` / `@@ERROR:` / `@@DONE` 标记回传状态。
- 解压必须用**宿主 tar**（`xz -dc | tar xf -`），proot 的 ptrace 让同样的解压慢到不可用。
- **rootfs 完整性判定要 `-e` / `-L` 双判**（Java 侧 `existsNoFollow`/`hasRootfs`）：Alpine 的
  `/bin/sh -> /bin/busybox` 是根内绝对路径，从宿主看是断链，只判 `exists()` 会把健康 rootfs
  误报成「缺少 bin/sh」。
- **`du -sh` 会把 `cannot read directory mnt/` 之类告警混进 stdout**，解析大小只能取「首个以数字
  开头的行」（`UxLinuxActivity.duSize` / `UxAutomationDrawer.duSize` 都已按此处理）。
- 半成品（rootfs 在、`start-<distro>.sh` 缺）显示「待修复」，主按钮变「修复安装」→ 以
  `--config-only` 重跑脚本，复用已解压目录、不重新下载。
- **取消安装**必须杀进程组：脚本启动时把 `$$` 写进 `~/.suroot/install.pid`，Java 侧
  `kill -TERM/-KILL -<pid>`。只 `destroy()` 那个 `setsid` 包装进程不够，wget/tar 会被 1 号收养继续跑。
  取消后若 rootfs 不完整，顺手删掉残留目录。
- **容器里任何命令卡死 = fork 死锁（v19 修复）**：Termux 仓库里的 proot 5.1.107.102 在本机内核上
  `clone()` 反复返回 `-513`，进入 shell 后敲任何外部命令都不返回（`-v 4` 日志可见 6 秒重试 6000+ 次）。
  与 `-0`、`--link2symlink`、`PROOT_NO_SECCOMP`、job control 都无关。解法：随 APK 内置
  **proot-me 5.3.0 静态版** `assets/proot-aarch64`（~1.4MB），由 `UxLinuxActivity.ensureProot()`
  铺到 `~/.suroot/bin/proot`（>1MB 就复用），启动脚本改成显式调用它。
  **该二进制不能进 gitignore，也不要用 `pkg install proot` 的版本替代。**
- **生成 `start-*.sh` 的 heredoc 必须转义运行时变量**（`\$HOME` / `\$SUROOT` / `\$PROOT`）：
  `assets/ux-rootfs-install.sh` 里那段是不带引号的 `<<EOF`，写盘时就展开了自己的空变量，曾生成过
  `PROOT="/bin/proot"` + `[ -x "" ]` + `COMMAND=""` 的残废脚本 —— 容器于是回退到系统 proot，
  再次卡死。`UxLinuxActivity.repairStartScript()` 会在「进入容器 / 安装」时按行修好这类老脚本。
- **进入容器**：`TermuxService.createTermuxSession(prefix + "/bin/bash", {start-<distro>.sh}, ...)`
  让会话直接 exec 进 proot；**传 `null` 可执行文件只会得到一个没有 pty 进程的会话**（pid 恒为 0）。
  `TermuxActivity` 没有 `onNewIntent`，所以「已存在实例」时 intent extra 无效：要先
  `ctx.startActivity(intent)`，再延迟 ~450ms 用
  `getTermuxTerminalSessionClient().setCurrentSession(ts)` 切标签（提前切会被 resume 流程覆盖），
  顺便反射 `getDrawer().closeDrawers()` 收起抽屉。
- 相关 stub：`ai-stubs/com/termux/app/TermuxActivity.java`（注意方法名是
  `getTermuxTerminalSessionClient`，不是 `...ActivityClient`）、
  `ai-stubs/com/termux/app/terminal/TermuxTerminalSessionActivityClient.java`。

**远程桌面（XFCE4 + TigerVNC，v20 起）**：`assets/ux-desktop.sh`，跑在 **Termux 原生侧、不进 proot**。
容器页顶部「远程桌面」卡片提供安装 / 启动 / 停止。关键结论（为什么不在容器里装）：
- Android SELinux 禁止 `untrusted_app` 建**硬链接**，proot 里 apk/dpkg 会报
  `unable to make backup link ... Permission denied`；`Xvnc` 起不来也因 `-nolock` 之外还试建锁文件。
- proot 还挡住 **dbus 的 `SCM_CREDENTIALS`**（EPERM），XFCE 的 `xfconf` 设置服务强依赖 dbus。
- 所以桌面跑 Termux 侧（同一内核、无 ptrace、dbus 正常）：`pkg install -y x11-repo` →
  `pkg install -y xfce4 xfce4-terminal tigervnc`，脚本生成 `~/.suroot/desktop-serve.sh` 起
  `Xvnc :1 -nolock -SecurityTypes None -AlwaysShared` + `dbus-launch` + `startxfce4`，端口 5901。
- 两个坑：① `[ -x ]` 在 Termux 的 app 私有目录上被 SELinux 判 EACCES（能 execve 却 access 失败），
  判「是否装好」只能用 `[ -f ]`；② 应用读不到 `/proc/net/tcp`（EACCES），VNC 就绪判定以 Xvnc 日志里
  `Created VNC server` 为准，别用 `port_listening`。
- 中文字体复用系统 `/system/fonts/NotoSansCJK*.ttc` 拷进 `~/.fonts`，省几十 MB 下载。
- 别的设备用任意 VNC 客户端连 `设备局域网IP:5901` 即可（无密码，已实测 192.168.10.13 成功连接）。

**启停（v21 修复，之前点「启动」起不来 / 关不掉）**：
- **启动不能用 `createTermuxSession`**：桌面要长期后台跑，绑在终端会话上会被切走/回收连带杀进程组。
  改用 `ProcessBuilder("/system/bin/setsid", bash, desktop-serve.sh)` 起独立进程（serve 自己写 `desktop.pid`）。
- **`status` 动作要顺带 `write_serve_script`**：serve 脚本随版本变、也可能被误删，Java 的
  `startDesktopServe()` 是先 `runDesktopQuiet()`（status）再 exec serve，status 若不生成它，启动就落空。
- **`stop` 必须 pkill 兜底**：`dbus-launch --fork` 让 dbus-daemon ppid=1 脱离进程组，Xvnc/xfce 若 setsid 另起
  同理，单靠 pid 文件 `kill -KILL -$pid` 杀不干净。stop 里按 `Xvnc :1`/`xfce4-`/`dbus-daemon` 等 pattern
  再 `pkill -TERM` 后 `pkill -KILL` 一遍。**注意 pkill -f 是正则匹配整条 cmdline，pattern 要能覆盖实际参数**
  （如 `dbus-daemon --syslog --fork ... --session`，写 `dbus-daemon` 即可，别写 `dbus-daemon --session`）。
- 实测闭环：启动 → 按钮变「停止 VNC 服务」+「运行中」；停止 → 按钮变「启动」+ 进程全清 + 端口 CLOSED。

**容器生命周期（v22：只在点「进入容器」时启动，exit 就关干净）**：
- **App 启动不会起 proot**。冷启动实测：`am force-stop` → 打开 → 终端是普通 `$`，`ps` 里没有 proot。
  抽屉里容器行的绿点是「已装好、可进入」，不是「正在运行」；容器页状态卡现在显示「运行中 / 未运行」。
- 进入容器的会话命令不再是 `start-<distro>.sh`，而是 Java 每次生成的
  `~/.suroot/enter-<distro>-<suite>-<arch>.sh`（`UxLinuxActivity.writeEnterWrapper`）：
  它在**后台**起 proot（先把会话 tty 存成 fd 9 再 `0<&9` 接回去 —— 非交互 shell 的后台作业默认把
  stdin 接到 `/dev/null`，容器 shell 会立刻 EOF 退出，这是个很隐蔽的坑），然后**盯容器里的登录 shell**
  （proot 的直接子进程），只有它退出才算「退出容器」。不能只等 proot 返回：容器里还有后台进程时
  proot 会一直等它们，`exit` 之后容器就留在后台跑了。
- 收尾两件事：① 扫 `/proc/*/exe` 杀残留（proot **不 chroot**，guest 进程在宿主机上是普通进程）；
  ② 仍然活着的 proot 先 TERM 再 KILL。`UxLinuxActivity.watchContainerSession` 再把这个已结束的
  会话从列表里摘掉（`removeFinishedSession`），否则 Termux 会停在 `[Process completed — press Enter]`。
- **匹配容器进程要同时认三种路径**：`/data/user/0/...`、`/data/data/...`（同一目录的两种写法，
  bind mount 不会互相解析），以及 **`~/.suroot/tmp/<容器名>/prooted-*`** —— proot 会把 guest 二进制
  **复制到自己的临时目录再 exec**，所以 `/proc/<pid>/exe` 根本不指向 rootfs。为此 start 脚本的
  `PROOT_TMP_DIR` 改成按容器分目录（`upgradeStartScripts` 会把老脚本自动改掉）。
- 页面交互：运行中时「进入容器」只弹提示（一个发行版只跑一个 proot），另给「停止容器」（TERM→KILL，
  先确认）；删除 rootfs 前会先杀掉容器进程。启动即秒退（<3 秒）视为失败：摘掉标签并 Toast 提示。
- **已知问题（Android 17 / SDK 37 ROM）**：Debian bookworm 的 glibc 二进制在内置静态 proot 下会被系统
  seccomp 用 SIGSYS 打死（`proot info: vpid 1: terminated with signal 31`），Alpine 的 musl 正常；
  Termux 自带 proot 则能跑 glibc，但在这台机器上 `fork` 会卡死（v19 的老问题）。所以在当前 ROM 上
  **Debian 容器进不去，Alpine 可用**；要修只能换/重编 proot，别再用 `--link2symlink` 那套。
