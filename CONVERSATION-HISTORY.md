# 聊天记录摘要（供其他 AI 理解上下文）

> 由本工作目录的会话整理而来。按时间线记录用户原话、处理动作与结果。
> 更细的技术过程见 `AGENTS.md` 与 `.workbuddy/memory/2026-11-28.md`。

---

## 用户协作偏好（重要）

- **放手型协作**：希望 AI 直接执行任务、操控环境，不要停留在口头指导或分步说明。
- **先分析根因、再动手修改**：故障或变更场景下，先解释清楚原因再改，避免凭直觉改。
- **中文沟通**，反馈简洁并附错误输出。
- 长时操作（备份、迁移、构建）希望以**脚本形式**呈现，带实时进度/清晰状态输出。
- 本项目的连续需求都是「真机验证后确认」，每次改动都要构建安装并在 Redmi Note 8 上截图核对。

---

## 时间线

### 0. 真机接入
> `我把note8的调试打开了192.168.10.11:38133`

接入无线 adb，作为后续所有改动的验证设备。

### 1. 工具页拆分 + 悬浮菜单收窄
需求：工具页参考 MIUI Auto Clicker 拆成「单点模式」「多点模式」双卡片；悬浮菜单按模式显示不同内容；菜单太宽要收窄；删掉「✕ 关闭」只留「‹ 收起」。
处理：删掉菜单内模式切换器，模式改由工具页卡片驱动；菜单 186dp → 150dp → 最终 132dp；修复「播放次数」文案和单位按钮截断。
结果：真机截图确认。

### 2. 单点只点击一次就停止
> `我已经测试了。只能点击一次 就停止了不知道问题出在什么地方，然后悬浮菜单的收起按钮太挤了，不需要里面的"已就绪" 把收起按钮稍微做成胶囊的样式`

**根因**：单点标记圆圈压在工具页自身按钮上，注入的第一次点击又落回按钮，触发 `toggleSingleMode() → stopRun()`。
处理：
- 新建 `UxTouchGuard.java`，在 `dispatchTouchEvent` 里吞掉无障碍服务注入事件（`FLAG_ACCESSIBILITY_EVENT` 优先 + 坐标/时间兜底）。
- `UxToolPage.rootView` 换成 `UxTouchGuard`。
- 单点循环配置 `singleLoopForever/singleLoopCount` 与多点彻底分离。
- 删「已就绪」，收起按钮改胶囊样式。
结果：连续 30 秒单点运行不再自停。

> `已更换网络请继续`（中途网络中断后恢复）

### 3. 悬浮菜单全屏拖动
> `悬浮菜单好像只能靠右边缘上下移动，我想要的是全屏幕都可以`

**根因**：原逻辑只改 `y`；首版把 `Gravity.TOP|END` 下 x 语义理解反了；MIUI 右边缘返回手势吞掉从边缘起手的拖动。
处理：同时处理 x/y 拖动，`menuPosX = startX - dx`；`clampMenu` 设 `minX=20dp`；首次默认内缩 48dp；位置持久化 `menuX/menuY`。
结果：中部/左下/右上自由拖动，重启后位置保留。

### 4. 拖动热区加大
> `拖动按钮太小了不方便点`

处理：折叠条 34×52dp → 44×72dp；展开态整个标题栏都可拖动。
结果：真机确认热区明显变大。

### 5. 多点隐藏圆圈 + 页面精简 + 返回图标
> `多点模式不要显示蓝色的那个圆圈，单点模式才会用到`
> `然后优化一下自动点击器页面的布局，返回按钮，太奇怪了，不符合风格，模式选择界面杂乱，太大了，占屏面积过大，最后就是底部不要显示那些介绍什么的，o太啰唆了`

处理：
- `show()` / `applyMode()` 按模式控制 marker，多点移除、切回单点恢复。
- 删除副标题、底部提示、权限说明、悬浮说明、模式 hint、多点「管理配置」行。
- 缩小卡片/按钮间距，页面一屏显示。

> `返回按钮用这（<svg ...>）放在"自动点击器"标题左边，这样应该好看点`

处理：用户 SVG 转 `res/drawable/ux_ic_back_circle.xml`（VectorDrawable），Java 里 `getIdentifier` 动态取 ID + `setTint(accent)`，放在标题左侧。
结果：真机截图确认。

### 6. 服务页标题 + 统一字号
> `首页，文件，远程，这些页面都有主标题，但是服务页面这边没有，不合群，我希望你帮我加上标题，然后确认一下所有页面标题字号要统一`

处理：`ServicePanelView` 加「服务」标题；`UxFilesView`、`UxSshView` 22f → 24f；其余页面原本就是 24f。
结果：四张真机截图逐页核对，全站标题统一 24f 粗体。

### 7. 首次权限申请查漏
> `termux to go 在首次打开时会有权限申请，由于自动点击器功能是后面做的，所以需要你确认一下权限申请有没有遗漏`

**结论**：Manifest 声明完整；首次引导原本只有 4 项（文件/通知/后台/悬浮窗），**漏了无障碍服务**。
处理：`UxPermissionGuide` 加第 5 项「自动点击 · 可选」，状态走 `UxClickService.isEnabled()`，点击跳系统无障碍页；图标用靶心+指针；同步文案；构建脚本加 `accessOk` smali 校验。
结果：真机重置引导后显示 4/5，点「去开启」正确跳转，开启后服务绑定成功。

### 8. 工作目录整理
> `帮我整理一下当前项目的工作目录下的文件，（删除不必要残留截图和日志）保留核心依赖，和软件源码，我要打包工作目录给其他agents工具使用，在规范文档里要描述注意事项，以及我们聊天的记录给其他ai理解i使用，最后你告诉我你都做了什么`

处理：见本文件与 `AGENTS.md`；共清理 606 项残留，保留源码/依赖/构建链，并生成本文档与规范文档后打包。

### 9. 新增「跳开屏广告」功能（2026-11-29）
> `我还想在工具页面里加一个功能，自动跳软件开屏广告，页面设计需要符合软件UI，项目代码逻辑可以到GitHub参考，每次调试的生成垃圾都要规范放在tmp文件夹里，每次做完一个项目都要把时间线和过程总结记录到文档md里，方便其他ai明白项目进度，还要把更新规范写进AGENTS.md`

**调研**：GitHub 真实项目 `zfdang/Android-Touch-Helper`（Java，关键字/控件/坐标三策略）、
`gkd-kit/gkd`、`GuoXiCheng/SKIP`、`madeye/ad-skipper`。提炼出：窗口期轮询兜底（广告延迟渲染
不发无障碍事件）、递归限深、`performAction` + `dispatchGesture` 双通道、只点可点击节点、
跳过自身 App。

**实现**：新增 `UxAdSkipStore`（配置持久化）、`UxAdSkipEngine`（识别+注入）、
`UxAdSkipPanel`（功能页 UI）三个类；工具页加第四张卡片；复用 `UxClickService` 无障碍服务
（`ux_click_service.xml` 打开窗口内容读取，运行时 `applyServiceInfo()` 再设一次），
避免 MIUI 二次授权；服务文案改为「Termux 自动化服务」。

**tmp 规范落地**：建 `vnc-lab/tmp/{build,jvm,screenshots,logs,diag}`，把散落的 10 个
`build-??????/`、4 张截图、2 个诊断目录、unsigned APK 归类移入；`build-svc.sh` 改为
`mktemp -d "$L/tmp/build/build-XXXXXX"`、`TMPDIR=$L/tmp/jvm`，并新增新类的 smali 校验。

**验证**：编译通过；完整构建产出 44M 签名 APK；真机确认卡片与功能页 UI 符合现有风格、
开关与持久化正常、`capabilities=33`（窗口读取+手势）、普通界面误触计数保持 0。
**遗留**：真机无带开屏广告的 App，正向跳广告未能自测；开关留在开启状态（用户手动设过扫描时长 10s）。

### 10. 修复「跳不过去」——轮询断链（2026-11-29）
> `我手动测试了，发现并不能迅速的跳过，有时候可能根本没点跳过，我都看见广告跳过按钮显示好久了`

**根因**：`scanRunnable.run()` 扫描后调用 `schedule(interval)` 续期，但节流判断看到刚写入的
`lastScanAt` 直接 `return`，`postDelayed` 永不执行——轮询只跑一次就死。按钮若晚于首扫渲染就全漏。

**修复**：扫描后无条件 `arm(interval, true)` 续期，节流只用于事件触发；内容变化事件把扫描
提前到 80ms；强匹配节点即使 `clickable=false` 也用手势点中心兜底；用自建 `scanQueued` 布尔
替代 `Handler.hasCallbacks`（API 24+，本项目 min 21）。

**验证**：临时 logcat 打点确认扫描每 400ms 持续运行（时间戳 35.815→36.229→36.638→37.046
→37.454→37.866→38.274），修复前仅一条；打点已移除并重新构建安装。

### 11. 修复「误点应用内取消按钮」（本次，2026-11-29）
> `测试发现，软件里面如果有"取消"这些字会直接点，我们只需要软件开屏时跳过，不要点软件里面的按钮`

**两个独立误触源**：
1. `WEAK` 关键词含 `close/dismiss/关闭/×`，且 view 的 `resource-id`（`btn_close`、
   `dialog_dismiss`）也被拼进匹配文本，应用内取消按钮因此命中。
2. 窗口激活条件写成 `!pkg.equals(windowPkg) || now >= scanUntil`——过了窗口期后，
   同一 App 内随便弹个对话框都会重启一个完整扫描窗口。

**修复**（`UxAdSkipEngine.java` 整体重写检测策略，原则「宁可漏跳，绝不误触」）：
- 删掉整个 `WEAK` 数组与双轮匹配，只保留 `SKIP_WORDS`（`跳过/skip/btn_skip/splash_skip` 等）。
- 窗口重启条件只剩 `!pkg.equals(windowPkg)`，同包内 Activity/对话框切换一律不激活。
- 新增 `splashZoneBounds()`：目标须在顶部 45% 或右侧 38%，宽 < 35% 屏宽、高 < 18% 屏高。
- 面板提示文案同步更新为「不会点应用内的取消、关闭、× 等按钮」。

**验证**：javac 编译通过；构建成功；APK 内 smali 校验无 `close/dismiss/取消/关闭/×`
字面量；源码 `grep` 确认危险词仅在注释中。
**遗留**：真机 adb 报 `No route to host`（设备休眠/Wi-Fi 断），**新版本尚未安装到手机**，
需用户恢复设备连接后重跑 `bash build-svc.sh` 或手工 `adb install -r termux-uxsvc-signed.apk`。
正向跳广告仍依赖用户在有开屏广告的 App 上实测。

### 12. 误触仍未解决 → v3 通用防误触重构（2026-11-29）
> `问题还是在的，我打开mt文件管理器，点击远程管理 里面有个取消，我们做的跳过广告会去点击，这个不属于开屏广告，包括但不限于这个软件，别的软件会不会也有这种情况，识别到取消，关闭，等等关键词都会导致识别点击，你可以看看其他GitHub的相关o跳过开屏广告是怎么弄的？再优化我们这个bug`

**GitHub 调研（WebSearch 实证）**：
- GKD 靠「包名 + Activity + 精确选择器（text/id/结构）」订阅规则，社区 13000+ 条规则按 App 定制；
  只有规则明确列出的 App 才会被匹配，所以不会误点 MT 管理器。出处：
  https://devpress.csdn.net/v1/article/detail/161093687 、
  https://github.com/FireFlyZjy/eassy/blob/main/GKD规则/GKD自动化脚本规则编写指南.md
- 规则三层次匹配：文本 → ID → 结构；`max_fails` 防误操作；`@` 指定点击落点（可点击父容器）。
- 结论：本项目无规则库，纯通用关键词必然误触，须用多重通用约束逼近。

**v3 五道防线**（`UxAdSkipEngine.java`）：
1. **用户交互熔断**：xml + `applyServiceInfo()` 新增 `TYPE_VIEW_CLICKED/SCROLLED/LONG_CLICKED`；
   目标包内用户点击/滑动即 `stopWindow()`。MT 场景：点「远程管理」→ 熔断 → 后续「取消」不再被点。
   `press()` 先设 `selfClickUntil = now+1200ms`，避免自注入手势的 VIEW_CLICKED 误触熔断。
2. **同包 Activity 切换即结束**：`WINDOW_STATE_CHANGED` 同包时由「忽略」改为 `stopWindow()`。
3. **负向词表 `BLOCK_WORDS`**：`取消/关闭/cancel/close/dismiss/返回` 等命中即不点，
   即使同时含 skip 词（防「取消跳过」「btn_cancel_skip」这类复合命名）。
4. **可见性 + 长度**：只点 `isVisibleToUser()` 节点；text > 20 字符不点（GKD 用 <10）。
5. **Activity 名软过滤**：`looksLikeInAppActivity()` 对 setting/file/remote/manager/detail 等
   明确应用内 Activity 不开窗；splash/launch/welcome 始终视为开屏；混淆短名仍扫描靠熔断兜底。

**验证**：javac 编译通过；`bash build-svc.sh --no-install` 构建成功（44M）；smali 校验 `close/cancel`
仅出现在 `BLOCK_WORDS` 排除表；xml 三项新事件类型已注入。
**遗留**：设备仍 `No route to host`，v3 未安装到真机，需用户恢复连接后安装验证。

### 13. v3 导致跳广告完全失效 → v4 修复（2026-11-29）
> `我尝试了一下，跳广告功能直接失效了`

**连接**：用户给出无线调试配对信息（配对端口 43449 / 配对码 222560），`adb pair` 成功后
发现实际连接端口是 `39003`（旧 38133 已失效）。adb daemon 在 Bash 命令间会重启导致跨命令
掉线，connect 与 install 必须写在同一条命令。

**诊断**：加 logcat 打点后用酷安/QQ 音乐实测，定位到 v3 引入的 5 个致命 bug：
1. `looksLikeInAppActivity()` 条件写反 —— 开屏页窗口被关、应用内页反而开窗，等于禁用跳广告。
2. `getRootInActiveWindow()` 在 MIUI 开屏期持续返回 null（`SCAN root=null`）—— 加 `getWindows()` 多窗口兜底。
3. 同包 Activity 切换即 `stopWindow()` —— 开屏 SplashActivity→AdActivity 同包切换被误杀。
4. 交互熔断含 `VIEW_SCROLLED` —— 开屏页 RecyclerView 自动滚动触发（`CUT type=4096`），窗口被关。
5. `BLOCK_WORDS` 含裸 `close` —— 误杀 `btn_close_ad` 类合法跳过按钮。

**修复**：全部改正；熔断只认 `TYPE_VIEW_CLICKED`；负向词只匹配可见文本不匹配 resource-id；
保留 `OPEN/SEE/MATCH/HIT/CUT/scan error` 六个诊断 tag 供后续验证。

**真机验证（14:08，QQ 音乐）**：日志链
`OPEN → SEE(text=跳过) → MATCH(zone=true, bounds=[901,108][1039,177]) → HIT`，
跳过按钮在启动后约 3 秒才出现也能命中。`skippedCount` 20→25，`lastSkipPkg` 更新为
`com.tencent.qqmusic`，无 scan error / 误触。

---

### 14. 跳开屏广告页面 UI 优化（2026-11-29 14:20）
> `嗯，测试好了，确实不错，但是跳开屏广告页面UI需要优化，已知在统计卡片里最近跳过 软件显示com.xxx.xx 过长会导致挤压到下一行，帮我优化页面ui以及显示的问题`

**根因**：统计卡片用「左标签权重 1 + 右值 wrap_content」的同一行布局（`statRow`），
`com.xxx.xx · MM-dd HH:mm` 拼成一个字符串塞进右值，长包名把左侧「最近跳过」挤压换行。

**改动**（全部在 `UxAdSkipPanel.java`，不涉及引擎逻辑）：
- 统计卡片重做：次数改为 30sp 大数字主视觉；「最近跳过」独占整卡宽度，不再与值同行。
  三行信息：应用名（15sp，`PackageManager.getApplicationLabel()`，单行 END 省略）、
  完整包名（11.5sp，单行 MIDDLE 省略，长按 Toast 看全文）、时间小胶囊（右上角）。
  包名查到的应用名按包名缓存，避免 1.5s 轮询反复查 PM。
- 权限点改为绿/红，与自动点击器一致。
- 用户追加反馈：`识别设置三个小卡片黏一起`、`最底部不需要有介绍` →
  三行加 8dp 间距（`addSettingRow`），底部 ⓘ 信息卡整块删除。
- 排除应用值改为 `singleLine + MIDDLE ellipsize + maxWidth 120dp`，去掉粗暴 `substring(0,12)`。
- `build-svc.sh` 与 `AGENTS.md` 设备地址统一为 `192.168.10.11:39003`；
  apksigner 生成的 `.idsig` 也自动移入 `tmp/build/`，根目录只留最终 APK。

**踩坑**：本仓库 android.jar 的 `PackageManager` 没有 `loadLabel(ApplicationInfo)`，
编译报「找不到符号」；改用 `getApplicationLabel(info)` 后通过。

**构建/验证**：v5 / v5b 构建签名成功（44M），adb connect 39003 + install 成功；真机截图确认
统计卡片显示 `25 次` / `QQ音乐` / `com.tencent.qqmusic` / `11-29 14:08`，三行完全不挤压；
识别设置三行间距清晰、底部无介绍卡；无障碍服务重装后仍为已开启。

---

### 15. 酷安开屏广告漏跳 → v6 多窗口扫描（2026-11-29 14:42）
> `我发现酷安的开屏广告没有有成功跳过，音乐软件的有成功跳过，什么问题呢？`

**诊断**：清 logcat 后启动酷安，日志只有 `OPEN pkg=com.coolapk.market cls=android.widget.FrameLayout`，
没有 `SEE/MATCH/HIT`；uiautomator 连续 dump 14 次只看到主页面树（`main_splash_ad` 容器为空），
本次自动启动未复现广告。外部资料确认酷安使用穿山甲 Pangle，跳过控件 id 为
`com.byted.pangle.m:id/tt_splash_skip_btn`（SKIP 开源规则库对酷安即用 id 规则）。
结合 v4 曾在 MIUI 观察到 `getRootInActiveWindow()=null`，推断广告跳过控件在**副窗口**，
而旧 `scan()` 只在 active root 为 null 时才走 `getWindows()`；QQ 音乐广告在主窗口所以正常。

**改动**（`UxAdSkipEngine.java`）：
- `scan()` 每次都遍历 `windowPkg` 名下的全部交互窗口（跳过输入法），active root 只作兜底；
  酷安额外允许 Pangle 宿主窗口（`isTargetWindowPackage`）。
- `SKIP_WORDS` 显式加入 `tt_splash_skip_btn` / `pangle_skip`。
- 新增低频 `SCAN target=... active=... wins=N` 诊断（2.5s 一条）确认实际扫描的窗口树。

**验证**：v6 构建 + adb 安装成功；服务仍绑定。实测启动酷安日志出现
`SCAN target=com.coolapk.market active=null wins=2` —— 证明旧版在 active=null 时虽有兜底，
但新版把副窗口也纳入扫描范围。本次启动未弹出广告，**需用户在广告实际出现时复测**；
若仍漏跳，抓 `adb logcat -s UxAdSkip:D` 看是否出现 `MATCH id=...tt_splash_skip_btn`。

---

### 16. 酷安跳过按钮在左下角 → v7 放开角落位置约束（2026-11-29 14:50）
> `试了，没有自动跳过广告，会不会和跳过按钮在左下角有关系，你再看看遗漏了什么，帮我修好这个问题`

**铁证**：用户实测后立刻抓 logcat，得到：
```
SEE  text=[跳过] id=null visible=true clickable=false
MATCH text=[跳过] id=null clickable=false bounds=[36,1769][102,1819] zone=false
```
即按钮**已经被看见并匹配到跳过词**，但 `splashZoneBounds()` 因位于左下角返回 false，
所以没有点击。用户猜测完全正确。v6 的多窗口修复是必要前提（active=null 时能扫到副窗口），
但真正的最后一公里是位置约束。

**改动**（`UxAdSkipEngine.java`）：
- `splashZoneBounds()` 新增 `bottomCorner`：cy > 70% 屏高、cx < 25% 或 > 75% 屏宽，
  且宽 < 18% 屏宽、高 < 10% 屏高。酷安实测 66×50px 完全符合；底部中央对话框按钮
  仍被排除（且 BLOCK_WORDS 也在）。
- `press()` 增加 `PRESS actionClick=...` 与 `TAP fallback x=... y=... ok=...` 日志，
  便于确认非 clickable 节点的坐标兜底是否成功。

**验证**：v7 构建、签名、adb 安装成功，无障碍仍绑定；自动启动酷安本次仍未弹广告，
待用户复测。若成功，日志应为 `MATCH zone=true → HIT → PRESS actionClick=false → TAP fallback ok=true`。

---

### 17. 后台窗口抢走扫描目标 → v8 真机跳酷安成功（2026-11-29 15:01）
> `经过测试，酷安的软件开屏广告还是没跳过，跳过按钮会出现在右上角，但是也没有跳过`

**真正的最后一公里**：用户复测后抓日志发现：
```
14:53:16.885 OPEN pkg=com.coolapk.market
14:53:18.938 OPEN pkg=com.google.android.googlequicksearchbox
之后所有 SCAN target=com.google.android.googlequicksearchbox active=launcher/termux
```
Google 搜索栏在酷安开窗 2 秒后发来 `WINDOW_STATE_CHANGED`，把 `windowPkg` 抢走，
扫描目标完全跑偏。v7 的左下角位置修复本身是对的，但扫描窗口早已不在酷安身上。

**改动**（`UxAdSkipEngine.java`）：
- `IGNORED` 加入 `com.google.android.googlequicksearchbox`；
- 新增 `canStealWindow()`：前台另有非系统 App 时，拒绝后台包的开窗事件切换目标；
  active root 为 null 时放行（MIUI 开屏期常见，否则酷安自己的 OPEN 会被误拒）。

**真机验证成功**：15:01 自动启动酷安，广告出现后日志完整：
```
SEE text=[跳过] → MATCH bounds=[36,1769][102,1819] zone=true
→ HIT → PRESS actionClick=false → TAP fallback x=69 y=1794 ok=true
```
`run-as com.termux cat shared_prefs/ux_adskip.xml` 确认 `skippedCount=25→28`、
`lastSkipPkg=com.coolapk.market`。**本轮漏跳由两个独立原因叠加造成：v6 副窗口漏扫 +
v7 左下角位置约束 + v8 后台窗口劫持，三项全部修复。**

---

### 18. 后台资源开销评估与事件类型精简（2026-11-29 15:12）
> `帮我看一下这个功能一直在后台会不会浪费系统资源`

**实测**（adb，设备 Redmi Note 8）：
- Termux 进程 PID 9386，PSS ≈ 67MB / RSS ≈ 180MB（这是整个 Termux App，不是跳广告独享）；
- 空闲 20 秒 CPU 时间仅 `0:22.08 → 0:22.09`（+0.01s，约 0.05% 单核）；
- 轮询只存在于跨包开窗后的 `scanWindowMs=10000ms` 内，400ms 一次；窗口结束
  `stopWindow()` / 到期即 `removeCallbacks`，空闲无定时任务；
- 面板 1.5s ticker 只在 `onShow()` 注册、`onHide()` 移除。

**发现的可优化点**：v3 为交互熔断加的 `TYPE_VIEW_SCROLLED` / `TYPE_VIEW_LONG_CLICKED`
在 v4 后已不再使用（熔断只认 CLICKED），但服务仍订阅，用户在任何 App 滚动都会唤醒回调。
**v9 改动**：xml 与 `applyServiceInfo()` 都精简为
`WINDOW_STATE_CHANGED | WINDOW_CONTENT_CHANGED | VIEW_CLICKED` 三类；
`notificationTimeout=100` 保持不变做合批。

**验证**：构建安装成功；`dumpsys accessibility` 显示 `capabilities=33`、
`eventTypes=[TYPE_VIEW_CLICKED, TYPE_WINDOW_STATE_CHANGED, TYPE_WINDOW_CONTENT_CHANGED]`；
酷安启动回归日志无异常（本次未弹广告）。

---

### 19. 自动点击器新增「条件动作」规则功能（2026-11-29 15:37）
> `我们的自动点击器 我想加入新功能，识别到指定的文字时-做出相应设置的动作，如u滑动屏幕，或者点击屏幕指定区域，识别到设置物体时点击指定或滑动屏幕指定区域动作，能否实现？？`

**需求确认**（用户选择）：识别「界面控件」（不做图片/OCR）；按**指定包名**限定生效；
动作需要全部四种：点击坐标、直线滑动、长按、点击匹配到的控件本身。

**新增三个类**：
- `UxRuleStore.java` — `ux_rules.xml` 单 JSON blob，规则含 pkg/keyword/field/exact/action/
  坐标/时长/冷却；读取容错，坏数据回退空列表。
- `UxRuleEngine.java` — 复用无障碍节点（text / content-description / resource-id），
  120ms 事件合批、每规则独立冷却、注入点击后 1200ms 静默防自触；点击器录制时让路；
  日志 tag `UxRule`。
- `UxRulePanel.java` — 规则列表（启用/停用、编辑、删除）+ 编辑弹窗，返回回到点击器页。

**接入改动**：`UxClickService` 新增 `rules` 引擎与 `reloadRules()`，新增
`swipeAt()` / `longPressAt()` 手势；`UxAutoClickerPanel` 增加「条件动作 → 设置」入口；
`UxToolPage` 管理子页面切换与生命周期；`build-svc.sh` 增加 6 项 smali 校验。

**真机验证**：v10 构建安装成功；UI 截图确认入口、规则页、编辑数据均可显示。
写入测试规则（pkg=com.termux，文字包含 Termux，动作=点击匹配控件）并重新授权无障碍后，
打开首页触发日志 `UxRule FIRE id=1 action=3 pkg=com.termux kw=Termux ok=true`。
测试后已通过 UI 删除规则并关闭总开关，`ux_rules.xml` 恢复 `{enabled:false,rules:[]}`。
坐标类动作的 `tapAt()` 已在跳广告功能中验证；滑动/长按为同一 `dispatchGesture` 通道的
简单封装（编译通过，未单独真机触发）。

---

## 撤销「条件动作录制」功能（v11 → 回退）

**需求**：用户尝试「录制动作（点击/拖动）」后觉得不方便，明确要求放弃该功能、恢复原状。

**背景**：为满足「像录制一样去目标软件点位置自动获取坐标」的需求，曾实现 v11：
在规则编辑弹窗加「录制动作」按钮，走无障碍悬浮层一次性采集单击/拖动，并回填坐标与包名。

**回退内容**（精确恢复 v10 原版）：
- `UxRulePanel.java`：删除录制按钮、`readInputs` 草稿同步、`editRule(original,isNew)` 双参
  签名，恢复 `editRule(original)`；保存回调恢复为内联读取输入。
- `UxClickService.java`：删除 `RuleCaptureListener`、`startRuleCapture()`、`RuleCaptureView`
  及倒计时/采集条/前台包名探测等整段代码，`onInterrupt`/`onUnbind` 恢复无 `dismissRuleCapture()`。
- `UxRuleEngine.java`：两处 `isRuleCapturing()` 让路判断删除，恢复仅 `isRunning()`。
- `build-svc.sh`：删除 `startRuleCapture` smali 校验行。

**验证**：源码与 build 脚本 `grep` 无任何 `RuleCapture/录制动作/readInputs` 残留；重建安装成功
（v10 回退版，44M）；真机 UI dump 确认规则页/编辑弹窗回到原版（手填坐标 + 底部「指针位置」提示，
无录制按钮）；无障碍服务仍绑定。

---

## 移除「条件动作」功能（v12）

**需求**：用户要求把整个「条件动作」功能（识别文字/控件 → 执行点击/滑动/长按）彻底删除，
不再保留入口、规则页和引擎。

**移除内容**：
- 删除 `UxRuleEngine.java` / `UxRuleStore.java` / `UxRulePanel.java` 三个源文件。
- `UxClickService.java`：删除 `rules` 字段、`new UxRuleEngine(this)`、`onAccessibilityEvent` 里的
  转发、`reloadRules()`、`onUnbind` 里的 shutdown，以及仅此功能使用的 `swipeAt()`/`longPressAt()`
  手势方法。
- `UxAutoClickerPanel.java`：删除「条件动作」卡片、`onOpenRules` 字段及三参构造函数。
- `UxToolPage.java`：删除 `rules` 字段、`openRulePanel()`、`onShow/onHide/closeDetail` 中的 rules
  处理；`openClicker()` 恢复为双参构造。
- `build-svc.sh`：删除 6 条 UxRule 相关 smali 校验。

**验证**：源码与脚本 `grep` 无任何 `UxRule/reloadRules/swipeAt/longPressAt/onOpenRules/条件动作`
残留；构建签名安装成功（44M）；真机截图确认自动点击器页已无「条件动作」卡片，其余功能（权限、
悬浮控制器、单点/多点模式、我的配置）不变。

---

## v13：悬浮菜单按钮换图标 + 蓝色圆圈开关（2026-11-29）

**需求**：① 把悬浮控制器按钮从长条形（`≡`）换成四宫格图标（用户提供 SVG，2×2 圆角方块：
左上黄 #FFBB12、右上蓝 #2E77ED、左下灰 #7A7A7A、右下蓝 #2E77ED）。② 单点模式蓝色圆圈标记
希望能在菜单里开关，不用时收起来。

**改动**：
- `UxClickOverlay.java`：新增内部类 `GridIconView`（`onDraw` 画四个圆角方块），替换原
  `TextView`「≡」strip；按钮由 44×72dp 长条改为 48×48dp 正方形，`menuLp` 与 `clampMenu` 的
  默认尺寸同步 48dp。新增 `markerShown` 字段、`setMarkerVisible(boolean)`、Host 回调
  `onMarkerVisibilityChanged`、`refreshMarkerToggle`；单点面板加「点击标记」开关行
  （● 已显示 / ○ 已隐藏）。`show()`/`applyMode()` 的 marker 显示条件加上 `markerShown`。
- `UxClickStore.java`：`Settings` 加 `showMarker=true` 字段，load/save 持久化。
- `UxClickService.java`：Host 回调实现 `onMarkerVisibilityChanged`（写回 settings.showMarker）；
  `pushSettingsToOverlay()` 末尾 `overlay.setMarkerVisible(settings.showMarker)`。
- `build-svc.sh`：新增 3 条 smali 校验（`GridIconView`/`setMarkerVisible`/`showMarker`）。

**状态**：构建 + 签名成功（44M，apksigner 校验通过）。设备首次连接报 `No route to host`
（无线调试端口失效），重新配对（`pair 192.168.10.11:41491`，码 728707）后 `connect 39003` 成功，
`install -r -d` 安装通过，无障碍服务仍绑定。

**真机验证（Redmi Note 8，1080×2340）**：
- 工具 → 自动点击器 → 启动悬浮控制器 → 回到桌面：左侧悬浮按钮已是 **48dp 正方形四宫格图标**
  （黄/蓝/灰/蓝），不再是长条 `≡`；蓝色圆圈标记正常显示。
- 点开菜单（标题「单点模式」）确认新增「点击标记」行；点一下切到「○ 已隐藏」，
  蓝色圆圈立即消失、菜单收起；再打开恢复显示。
- `run-as cat shared_prefs/uxclick.xml` 读到 `"showMarker":false`，持久化确认。

**坑记录**：每条 adb 命令之间 adb server 会被回收，必须「connect + 实际操作」写在同一条命令里；
本机 WiFi 到手机延迟抖动大（首包 1s+），连接易断。已写 `vnc-lab/tmp/adbx.sh` 包装器
（start-server → connect → 轮询 devices → exec）解决。

---

## 关键决策记录

- **保留 APK 反编译工程 `apk-i18n/`**：它是 smali 注入的基底，不是可再生成产物，必须随源码一起交付。
- **保留 `termux-app/`**：提供签名密钥 `testkey_untrusted.jks`，换机若无此文件无法重签名。
- **删除但可重建**：所有截图、构建日志、uiautomator XML dump、80 个 `build-XXXXXX` 临时目录、旧版 APK、QEMU 实验残留、SDK/Gradle 下载缓存。
- **保留参考源码**：`oss/`、`avnc-src/`、`yb-js/`、`yuanbao-*` 属于软件源码范畴，未删除。

---

## 2026-11-30 终端侧边栏改造 + getrootfs.sh 图形化 + 抽屉拉手

**用户诉求（原文）**
1. 「先给当前版本代码打上 git 更新标记，避免后面我要退回代码」（已打 tag `v17`）
2. 「在终端会话里，左边的侧边栏修改一下，现在是 termux 默认的隐藏侧边栏内容（会话管理），
   但是我们软件外面其实已经有会话管理切换的功能了，我想在这里加一些自动化脚本或者页面，
   把这个 `getrootfs.sh` 改成软件的图形界面」
3. 「帮我把会话内的抽屉打开方式改一下，现在这样滑动出来很可能会变成返回，
   帮我设计一个按钮 `>` 拉出，你调试也方便」

**改动**
- git：新建 `.gitignore`（排除 jdk/ android-sdk/ tmpbuild/ termux-app/ *.apk 等），
  首次提交 12992 文件 + tag `v17`。
- 抽屉：`left_drawer` 里的会话列表被 `UxAutomationDrawer` 取代（「Linux 容器」入口 + 已安装容器
  列表 + 长按菜单），会话列表 ListView 保留但隐藏（TermuxActivity 仍会 setAdapter）。
- `UxLinuxActivity`（新）：Debian 12/13、Alpine 三选一，状态卡 + 实时日志卡 + 取消/重新安装/删除，
  装完一键进入容器。
- `assets/ux-rootfs-install.sh`（由 `getrootfs.sh` 非交互化）：`@@` 标记回传、多镜像降级、
  宿主 tar 解压、依赖按需 pkg install、写 resolv.conf/镜像源、生成 `start-<distro>.sh`。
- `UxDrawerHandle`（新，第三轮需求）：左边缘「>」拉手，反射 `openDrawer`，空闲 2.5s 淡出。
  布局用 FrameLayout 包住 TerminalView 以免被 DrawerLayout 当成抽屉面板。

**根因与修法（按踩坑顺序）**
1. 抽屉不显示 → 只改了 `res/layout/`，实际加载 `res/layout-v22/`；两份同改 + 校验遍历两份。
2. app 进程无 HOME/PREFIX → 路径改由 `getFilesDir()` 推导。
3. 解压 7 分钟不出文件（proot ptrace）→ 改宿主 `xz -dc | tar xf -`，几十秒完成。
4. 取消杀不掉子进程 → 先 `setsid` 起进程组，仍失败（setsid 的 pid != bash 的 pid）→
   脚本写 `~/.suroot/install.pid`（`$$`），Java 读该 pid 做 `kill -TERM/-KILL -pid`，实测干净。
5. Alpine 健康 rootfs 被误判「缺少 bin/sh」→ `/bin/sh -> /bin/busybox` 是根内绝对路径，
   宿主视角断链；`-e`/`-L` 双判（Java 侧 `existsNoFollow`/`hasRootfs`）。
6. 抽屉条目把 `du` 的 `cannot read directory` 告警当成大小显示 → 只取首个数字开头的行。
7. 半成品（rootfs 在、缺 start 脚本）→ 徽标「待修复」、按钮「修复安装」，
   以 `--config-only` 复用已有目录、不重新下载；取消后自动清理不完整目录。
8. 进入容器后仍是宿主 `~ $` → `createTermuxSession(null,...)` 得到的会话没有 pty 进程（pid=0），
   改为传 `bash + {start.sh}`；`TermuxActivity` 无 `onNewIntent`，需先 `startActivity` 再延迟
   450ms `setCurrentSession`（提前切会被 resume 覆盖），并反射 `closeDrawers()`。
9. 边缘侧滑被系统返回手势抢走 → 改「>」拉手按钮（本次需求）。

**验证（Redmi Note 8，1080×2340）**
- 终端页左边缘拉手可见，单点即可拉开抽屉（坐标 25,675），「已安装 · 1 Alpine」正常。
- Alpine 8.9M / arm64，点「进入」落到 `localhost:~#`（容器内）。
- 删掉 `start-alpine.sh` 模拟半成品 → 抽屉显示「待修复 · 8.9M · arm64 / 修复」→ 页面「修复安装」
  → 日志「复用已有 rootfs，跳过下载与解压 … ✅ 启动脚本 … ✔ 安装完成」，秒级完成。
- 选 Debian 13 开始安装后点「取消安装」→ `ps` 无残留 wget/proot，pid 文件被 trap 清掉。
- 调试结束后已把系统 `navigation_mode` 还原为 2（手势导航）。

## 2026-11-30（续）容器内命令卡死：proot fork 死锁

**用户诉求（原文）**
「我测试了，在 alpine 的终端会话输入 ls 任何命令都会卡住，没有回复下文，你帮我测试查看一下什么问题」

**现象**：进入 `localhost:~#` 后任何外部命令（`ls`、`apk`…）都不返回；`ps` 里 `proot` 处于 D 状态，
容器内 `sh` 是 `t`（stopped）。`proot -v 4` 日志显示 `clone()` 6 秒内重试 6040 次，全部返回 `-513`。

**排查结论**：Termux 仓库的 proot 5.1.107.102 在该内核上 fork 必死。`-0` / `--link2symlink` /
`PROOT_NO_SECCOMP` / `PROOT_NO_PROCESS_VM` / job control 全部无效。换成 proot-me **5.3.0 静态版**
后同一 rootfs 里 `ls`、管道、`apk add curl` 全部正常（`failed to write database` 只是 fake-root 告警）。

**修法**
1. `assets/proot-aarch64`（proot-me 5.3.0 静态，1.4MB）随 APK 内置；
   `UxLinuxActivity.ensureProot()` 铺到 `~/.suroot/bin/proot`，`PROOT_TMP_DIR=~/.suroot/tmp`。
2. 启动脚本 `COMMAND` 由 `proot -0 …` 改成 `$SUROOT/bin/proot -0 …`，去掉 `--link2symlink`。
3. **生成脚本的 heredoc 未转义**（真正的元凶）：`<<EOF` 在写盘时就展开了空变量，产出
   `PROOT="/bin/proot"`、`[ -x "" ]`、`PROOT_TMP_DIR="/tmp"`、`COMMAND=""` 的残废脚本，
   运行时一路回退到系统 proot → 又卡死。已改为 `\$HOME` / `\$SUROOT` / `\$PROOT` 转义。
4. `UxLinuxActivity.repairStartScript()`：进入/安装时按行修掉存量坏脚本（老 `COMMAND="proot"`
   与上面这种空变量变体都覆盖），修完 `chmod +x`。
5. 删容器残留的断链骨架：`deleteTree` 用 `Os.lstat` 判链接直接删，`root_ok`/`hasRootfs` 要求真实
   marker 文件（`usr/lib/os-release` 等），避免骨架被当成已安装。

**验证（Redmi Note 8）**
- 重装 APK 后点「进入」→ `localhost:~#`；输入 `ls /` 立即返回 bin/data/dev/…/var 共 17 项。
- 设备端脚本自测：`start-alpine.sh ls /` 秒回；`echo hi | tr a-z A-Z` → `HI`；
  `apk --version` → apk-tools 3.0.9-r0；`cat /etc/alpine-release` → 3.24.4。
- 主机侧用同一 heredoc 模拟生成，产物 `bash -n` 通过，`PROOT="$SUROOT/bin/proot"`、`COMMAND="$PROOT"` 正确。
