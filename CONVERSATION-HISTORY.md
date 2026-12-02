# 聊天记录摘要（给接手的 AI）

> 本文件是**时间线**，规范与当前状态见 `AGENTS.md` 第 0 节。
> 顺序：先看「进度总览」，再按需翻历史。

---

## 进度总览（截至 2026-12-01 21:25，v33）

| 项 | 值 |
|---|---|
| 当前版本 | **v33**（tag `v33`，工作区干净） |
| 产物 | `vnc-lab/termux-uxsvc-signed.apk` 44M，与源码一致，已装机 |
| 设备 | Redmi Note 8，1080×2340，Android 17；adb 端口 `192.168.10.11:41385`（会变，`tmp/adbp.sh` 会自己回退 mDNS 并回填） |

**已完成**：五页骨架（首页/文件/远程/服务/工具）、自动点击器（单点/多点，点击+滑动）、
跳开屏广告、
VNC 客户端（触摸板+鼠标双模式）、SSH、内网穿透/FTP/HTTP、终端抽屉 + OpenCode 卡片、
长按「问 AI」（去噪音 + 自定义提问）、初始化自动补库、
**后台签到框架**（Termux cron + `~/.signin` 脚本，App 启动兜底补跑）。

**已下线**：Linux 容器页 + proot 安装 + XFCE 桌面（v26 全删，用户改用脚本自装）、
条件动作规则（v10 加、v12 删）、**智能录制 / 按控件录制（v31 加、v32 删，用户实测判定不好用）**。

**未解决 / 已知限制**：opencode 免费额度有限（用尽时 rc=0 空输出）；
问 AI 因 `tee` 非流式；MIUI 重装 APK 会解绑无障碍服务（需手动重开）。

---

## 用户协作偏好（重要）

- **放手型**：希望 AI 直接动手改环境、构建、装机、截图验证，不要停在口头指导。
- **先讲根因再改**：故障场景先定位原因，再动代码；不喜欢"试一下看看"。
- **中文沟通**，反馈简洁，会直接贴错误输出。
- 长时操作希望以**脚本**形式做，带清晰状态输出。
- **每次都真机验证**（Redmi Note 8 + 截图核对），不要只"构建通过"就交付。
- 重视 UI 一致性（标题字号、卡片风格、暗色主题），讨厌啰嗦文案和占屏。

---

## 时间线

### 第一阶段：五页骨架与自动化（2026-11-26 ~ 11-29，需求 1–19）

> 这一段当时没有打版本号（tag 从 `v17` 才出现），下面按**需求顺序**记，不要当成版本号引用。
> 技术细节已固化到 `AGENTS.md` 第 4 节。

| 需求 | 内容 | 关键结论 |
|---|---|---|
| 1 | 工具页拆分（单点/多点双卡片）、悬浮菜单收窄到 132dp、删「✕ 关闭」 | 菜单只留「‹ 收起」 |
| 2 | 单点只点一次就停 | **根因**：注入点击落回工具页按钮 → 触发 `stopRun`；修法是 `UxTouchGuard` 吞掉自注入事件 |
| 3 | 悬浮菜单支持全屏拖动 | `Gravity.TOP\|END` 下 x 是右边缘内缩量，别理解反 |
| 4–5 | 拖拽热区加大、多点隐藏蓝圈、页面精简、返回图标换 SVG | 标题统一 24sp |
| 6 | 服务页补标题、全站字号统一 | — |
| 7 | 首次权限引导补第 5 项「自动点击 · 可选」 | 之前漏了无障碍服务 |
| 8 | 工作目录整理（清 606 项残留） | 定下 `vnc-lab/tmp/` 归置规范 |
| 9 | 新增跳开屏广告（调研 GKD / Touch-Helper） | 复用同一个无障碍服务，不新增授权 |
| 10 | 修「跳不过去」——轮询断链 | 节流判断让 `postDelayed` 永不执行，扫描只跑一次；改为**无条件续期** |
| 11 | 修「点掉应用内取消按钮」 | **根因**：关键词含 close/取消 + 窗口重启条件写成 `\|\| now >= scanUntil` |
| 12–17 | 误触仍未解决 → 五道防线 → 连环修 5 个 bug → 酷安漏跳三修 | 原则：**宁可漏跳，绝不误触** |
| 18 | 评估后台开销 | 空闲 CPU ≈0.05% 单核；顺手把事件类型从 5 种精简到 3 种 |
| 19 | 「条件动作」规则功能 | 后来 v12 全删（见 5.2） |

**跳广告的完整调参史**（对应需求 12–17，已固化为 `AGENTS.md` 4.6 的 11 条约束）：
v3 引入的五道防线一次踩了 5 个 bug（Activity 判断写反、active root 为 null、同包切换误杀、
SCROLLED 误触熔断、裸 `close` 杀合法按钮）；之后酷安漏跳又叠加三个独立原因
（副窗口漏扫 + 跳过按钮在左下角超出位置约束 + Google 搜索栏劫持 `windowPkg`），
最终 v8 真机日志 `SEE → MATCH zone=true → HIT → TAP fallback ok=true` 通过。

### 第二阶段：终端容器（v18–v25，**代码已于 v26 全删**）

| 版本 | 内容 |
|---|---|
| v18 | 终端抽屉换成自动化面板 + 左边缘「>」拉手；Linux 容器图形化（Debian / Alpine 三选一） |
| v19 | 容器内命令卡死 → 内置 proot-me 5.3.0 静态版（Termux 的 proot 5.1 在本机 fork 死锁 `-513`） |
| v20 | 拉手可上下拖动（`y_frac` 持久化）；容器页加 XFCE4 + TigerVNC 远程桌面（跑在 Termux 侧，不进 proot） |
| v21 | 修 VNC 服务起不来/关不掉（`setsid` 起独立进程 + `pkill` 兜底） |
| v22 | 容器不再自动启动，`exit` 后清残留 + 自动关标签 |
| v23 | VNC 客户端触摸板模式（相对位移 + 双击左键 + 双指右键） |
| v24 | VNC 按钮收进「菜单」；修拖动卡顿（MOVE 事件里别调整屏 `redraw()`） |
| v25 | Alpine 固定 3.22（3.24 的 apk-tools 3.0 用 `O_TMPFILE+linkat`，proot 不支持） |

**Debian 那段反复的结论**（重要，别重查）：曾判定「Android 17 拦截 glibc，设备硬限制」，
**是误判**。实际是当时损坏的 rootfs / 临时配置；干净重装 + 默认参数即可跑。
与此无关的因素包括 seccomp、`--link2symlink`、`PROOT_NO_SECCOMP`、`LD_PRELOAD` shim。

### 第三阶段：聚焦 VNC 与 AI 能力（v26–v30）

#### v26：侧边栏移除 Linux 容器，并彻底下线容器功能

> 「帮我移除 终端会话里侧边栏抽屉里的 linux容器 功能和相关代码，但需要保留这个侧边栏我后续还要加功能，
> 还有抽屉打开的按钮也需要保留」→「要彻底清掉 但是别动 vnc 远程的代码，因为我需要连接其他设备用的，
> 这个属于另一个功能了，后续我会使用脚本的方式来安装 proot 容器」

- 抽屉重写成空壳（标题「自动化」+ 占位），保留 `tile()` 与主题辅助方法。
- 删除 `UxLinuxActivity.java` + 31 个 smali、`assets/ux-rootfs-install.sh`、`ux-desktop.sh`、
  `proot-aarch64`（1.4MB）、manifest `<activity>`。
- `build-svc.sh` 容器校验改成**反向校验**（残留即失败）；VNC 那组校验原样保留。
- 结果：45M → 44M，包内已无 `UxLinuxActivity`/`suroot`/`proot-aarch64` 字符串；抽屉与远程页均正常。
- **教训**：apktool 打的是 `smali_classes17` 全量，构建只 `cp` 不清理 → 删类必须手工删 smali。

#### v27：初始化自动补齐缺失原生库

> 「我安装Vim时出现了一些错误，是我们编译时遗留的问题还是什么情况？」→「帮我在初始化的时候就默认安装上这些依赖吧」

- `pkg install vim` 后 `CANNOT LINK EXECUTABLE "vim": library "libpixman-1.so" not found`。
- 定位：vim 9.2.1400-1 的 `DT_NEEDED` 含 pixman/acl，但 deb `Depends` 只有 3 个；
  官方 deb sha256 与设备 md5 都和 dpkg 记录一致 → **上游漏声明，不是本 APK**。
- 新增 `UxDepSetup`，挂在 `UxBootstrapGate.ensure()` 与 `DefaultTermuxConfig.installIfNeeded()`
  两个既有钩子上（不改 smali），缺库才后台装，索引空先 update，节流 1 小时。
- 验证：卸载库 + 清空 apt 索引两条路径都自动恢复，二次启动幂等。

#### v28：抽屉 OpenCode 卡片 + 终端长按「问 AI」

> 「终端会话内侧边栏抽屉里帮我放一个（curl -fsSL …install.sh | sh -s -- --install opencode），
> 做一个卡片，然后还需要显示 OpenCode 的图标」
> →「我们长按终端里出现的（复制，粘贴，快捷命令）这个菜单能不能把我们 opencode 用上，
> 比如我选取一段代码长按，点 问Ai 然后调用 OpenCode 提问 输出回答到终端 $ 里」

- 卡片：`UxOpenCodeIcon` 自绘官方 logo（深底 + 白「回」字 + 灰内块，圆角裁切）；
  `UxAutomationDrawer` 加「AI 工具」分组 + 卡片（徽标在标题行右侧，副标题单行）。
  点击 → 关抽屉 → `UxSessionLauncher` 新开标签跑安装命令，尾部 `read -r _` 停留。
- 问 AI：改原版 smali `TextSelectionCursorController$1`（itemId=5 / `:pswitch_4`），
  `UxAskAi` 把选中文本写文件后注入 `opencode run --file …`。
- 验证：真机 40s 输出完整中文回答，回到 `$`。

#### v29：问 AI 去噪音 + 支持自定义提问

> 「提问时会先输出bild big-pickle 这些噪音过程，我希望只需用看到回答，不要这些噪音。
> 2. 目前还不能自定义提问，点击后自动提问的提示词有时候用不上，可能还需要可以自己输入」

- **噪音三源**：`> build · big-pickle` 在 stderr；默认 build agent 会自主 grep/ls 目录
  （还报 `unsupported platform for ripgrep: arm64-android`）；偶尔触发 Web Search 被拒后留错误尾巴。
- **改法**：
  1. 弹窗（`AlertDialog` + `EditText`）自定义提问，预填上次输入，带选中摘录 + 4 个快捷话术；
  2. 提问与内容都落文件（`--file .in` / `"$(cat .q)"`），终端只敲 `sh ~/.ux-ask-ai.sh`；
  3. stderr 收 `.err`，正常退出丢弃、失败才回显；`tee` 落盘判断空输出；
  4. `--agent ask`（`~/.config/opencode/opencode.json`：tools 全关 + prompt 约束），
     只在文件不存在时写入，不覆盖用户配置。
- **踩坑**：`$PREFIX/bin/sh` 是 **dash**，`PIPESTATUS` 不可用 → 用 `{ cmd; echo $? > .rc; } | tee`；
  `tee` 让 stdout 变管道，opencode 不再流式 → 先打一行暗色「询问中…」。
- **验证**：终端只剩回答（实测译文「升级: pkg」与一段完整中文分析），无横幅无工具行；
  配置被自动升级；空输出/失败有中文提示。
- **副作用**：测试把 opencode 免费额度（big-pickle）用掉了，用户若遇 `Free usage limit reached`
  需连 provider 或换模型。

#### v30：清掉双份类 + adb 端口自愈（当前版本）

> 「刚刚你说的问题你先帮我修一下」——指 v29 收尾时列出的遗留项里唯一没修的那个：
> `HomeDashboardView` / `UxPageAnim` / `UxServicesPage` 在 `smali_classes9` 和 `ai-src` 各有一份，
> dex 里 `classes9` 先加载，所以改 Java 不生效。

- 先核对：两份的字段、父类、方法签名、字符串常量完全一致，只有 javac 与手写 smali 的指令数差异
  → 判定为同一份逻辑，可以安全删副本。
- 删掉 `smali_classes9` 里 7 个文件（3 个类 + 4 个内部类），rebuild + 装机；
  用 `dexdump -d` 逐 dex 验证「类定义」只剩 `classes17` 一份（不是靠 strings 猜，strings 会匹配到引用）。
- 真机核对：首页三个环（80/62/84%、存储/内存/CPU 文案）、服务页三张卡片、五个 tab 来回切换均与改动前一致，
  logcat 无 FATAL / ClassNotFound。
- `build-svc.sh` 的「重复类提醒」升级成**反向硬校验**：`classes9` 再出现这三个类、或 `classes17` 缺了，直接构建失败。
- 顺手修 `tmp/adbp.sh`：端口从 37063 漂到 41385 后整个调试入口直接 `ADB_UNAVAILABLE`，
  现在连不上会自动退回 mDNS 设备名，并把 mdns 表里的真实 `ip:port` 回填到 `D=`。

#### v31：智能录制 + 点击器滑动（**已撤销**，见 v32）

> 「自动点机器里的功能不够智能……我想录制一遍我的操作，我点击位置的文字，比如打开淘宝、
> 进页面点签到、再点签到按钮，这时可能出现遮挡导致固定位置失效，加载慢也会点空。
> 能不能有一种获取组件 id 之类的录制方法，这个新功能不要和已有的多点功能混合。
> 还有我们的点击器还不支持滑动，这个也需要加入」

- **新模块（与多点点击器完全独立）**：`UxSmartStore` + `UxSmartFlow` + `UxSmartPanel`，
  存储走 `uxsmart` prefs，浮条也是自己的；只共用同一个无障碍服务（设备只允许一个）。
- **录制**：被动监听 `TYPE_VIEW_CLICKED`，记 `viewId/text/desc/cls/pkg/窗口键` + 坐标兜底；
  不加全屏层，所以不挡屏也不吃触摸。滑动/坐标步骤用浮条「记手势」一次性采样。
- **回放**：先等窗口对上 → 轮询找控件（id→文字→描述→全树）→ `ACTION_CLICK`（必要时上溯可点父节点）
  → 都不行才落回坐标。默认 6s 超时，可调；兜底可关。
- **四个真坑（都已在真机复现并修掉）**：
  1. click 事件晚于页面切换 → 按坐标回查会拿到**新页面**的控件（把「存储空间」记成了「音频」）。
     改为录制期间 150ms 节流拍界面快照，点击时用**点击前**的快照解析。
  2. 列表行的副标题带会变的数字（"已使用 85%…"），当选择器必挂 → id 含 `title` 加分、`summary` 减分。
  3. 自己的浮条/手势层也是 window，会覆盖「当前窗口键」→ 过滤本包。
  4. 任务运行时目标 App 还在后台 → 等待超时后按坐标点了**我们自己的界面**（跳到服务页）。
     改为 `play()` 先 `getLaunchIntentForPackage` 拉起目标。
- **顺带**：`applyServiceInfo` 加 `FLAG_REPORT_VIEW_IDS`（否则 `getViewIdResourceName()` 恒为 null）。
- **点击器滑动**：录制层改成抬手判定（>24dp 记 swipe，存 `ex/ey/dur`），回放走同一个 `inject()`；
  JSON 向后兼容（tap 不写新字段），面板显示「N 步（含 M 滑动）」。
- **验证**：真机录制「设置→存储空间→滑动」2 步，回放自动拉起设置、按 `android:id/title` 点中
  （日志 bounds 与录制点不同）、滑动滚到底；`logcat -s UxSmart` 有完整决策记录。
- **环境坑**：`am force-stop com.termux` 也会解绑无障碍（服务在本进程），已写进 AGENTS 0.4；
  `regrant-a11y.sh` 重写为走 `adbp.sh` + 正确坐标（旧版写死了一个早失效的端口）。

#### v32：移除智能录制（当前版本）

> 「不好用，移除这次的智能录制功能」

- 只删**智能录制**这一套；**点击器的滑动保留**（那是另一个独立诉求，用户没有撤回）。
- 删除：`UxSmartStore/Flow/Panel.java` 三个类（约 2400 行）+ `smali_classes17` 里 30 个 `UxSmart*` smali；
  `UxToolPage` 回到没有「智能录制」卡片的状态（`git checkout v30 --` 整文件回退）；
  `UxClickService` 摘掉 `smart` 字段/初始化/事件转发/`stopAll`/`isRunning` 里的判断。
- 一并回退 `FLAG_REPORT_VIEW_IDS`（`UxAdSkipEngine` + `ux_click_service.xml`）：那是智能录制读
  `viewId` 才需要的，留着只会让无障碍多上报一份事件。build 里加了反向校验，回流即失败。
- 保留的滑动改动：`UxClickStore$Point` 的 `t/ex/ey/dur`、`UxClickService` 的抬手判定与 `inject()`。
- **验证**：工具页只剩「自动点击器 / 跳开屏广告」；APK 里 `dexdump` 无任何 `UxSmart` 类；
  真机录「划一下 + 点一下」，录制条显示 `2 步（1 滑）`，保存后 JSON 是
  `{"x":540,"y":1900,"t":1,"ex":540,"ey":900,"dur":357}` —— 滑动字段完整，普通点击不带新字段。
- 顺手记录一个**测试坑**：录制条的「完成 / 取消」按钮离得很近（约 130px），
  盲点坐标很容易点到「取消」，表现是"点了完成但没弹命名框、悬浮球也没了"。
  以后点录制条先用截图量按钮中心（`vnc-lab/pngtool.py` 可按像素扫），不要靠记忆里的坐标。

#### v33：手机本地签到框架（当前版本）

> 「其实我觉得青龙面板这种脚本签到更可靠一点，但是我不知道这种怎么做，你能帮我安排一下吗」

- 判断：青龙的核心是「定时 + 脚本 + 日志」，Web 面板是壳；Android 跑不起 Docker，
  于是做成 `~/.signin` 脚本目录（源码 `vnc-lab/signin/`），不打包进 APK，改脚本不用装机。
- 组成：`run.py`（调度+日志+state+失败通知）、`lib.py`（标准库请求，不装 requests）、
  `tasks/*.py`、`accounts/*.json`（600）、`boot.sh`、`setup.sh`。
- 调度：Termux `crond`，默认每天 08:10。**cronie 的 crond 没有 `-b`**（会打 usage），用 `crond -P`；
  `termux-job-scheduler` 在这个 bootstrap 里不存在。
- 兜底：`UxSigninBoot` 挂在初始化流程，App 启动时跑 `boot.sh`（拉起 crond + `run.py --catchup`），
  进程内 30 分钟节流；`--catchup` 只看今天没成功的任务，避免 cron 与启动重复签。
- 环境坑：清华 Termux 源当时正在同步（`InRelease` 与 `Packages` 大小不一致），
  apt 报 `Package 'python' has no installation candidate`；换中科大源立刻好。
  另外 `sources.list.d` 里两个 hope2333 文件重复，删一个。
- **验证**：手机装 python 3.14 → `run.py selfcheck` 请求百度成功 → 设 21:09 的 crontab，
  21:09:01 真的触发并写入 state → 删 state 后重启 App，logcat `UxSigninBoot: boot.sh exit=0`，
  crond 自己回来、catchup 补跑成功。
- **未完成**：具体 App 的签到脚本还没有 —— 需要用户给 App 名并抓一次请求；
  App 内部 HTTPS 要 root + 系统证书（设备有 Magisk，adb 的 su 被拒，需手机点授权）。

#### v34：把签到搬到工具页（GUI）

> 「我希望有 gui 放人口工具页面」（= 放「入」工具页面）

- 新增 `UxSigninPanel`（界面）+ `UxSigninStore`（数据层），工具页「自动化」第三张卡进面板。
- 面板做了六件事：看状态（crond/下次/今日统计）、跑（全部或单个，输出流式）、
  停用/启用（改名 `.py.off`）、删除、编辑脚本（全屏等宽编辑器）、改定时（预设或 5 段 cron）。
- 定时表达式另存 `~/.signin/schedule`：crontab 在 `$PREFIX/var/spool` 里，App 读不到。
  保存时仍走 `setup.sh "<cron>"`，保证「界面」和「命令行」是同一条路。
- 安装源：`vnc-lab/signin/` 构建时同步进 `assets/ux-signin/`（**不含 accounts/logs/state.json**），
  `~/.signin` 不存在时面板可一键安装，已有的 `tasks/*.py` 不覆盖。
- 两个 UI 坑：小窗编辑器 + 键盘会把标题顶出屏幕（改全屏 + ADJUST_RESIZE）；
  运行对话框固定高度在单任务时留白（改按行数增高，上限 320dp）。
- 验证：真机跑通六条链路 + 「删掉 ~/.signin 再一键安装」；定时改 20:00 → 核对 `crontab -l`
  → 改回 08:10。

#### v35：整体移除脚本签到

> v34 做完界面，隔一天用户说「算了，清理掉 自动签到这个功能和页面」

- 起因：用户想签到汽水音乐，让我先查 GitHub。结论是**没有青龙式纯接口签到库** —— 全是 UI 自动化
  （Hamibot/Auto.js、AScript、ADB+OCR）；汽水音乐 App 接口还要 `x-helios`/`x-medusa` 签名、
  sessionid 只能抓包，cron 跑脚本点不了屏幕。听完直接让删。
- 删干净：`UxSigninBoot` / `UxSigninPanel` / `UxSigninStore` 三个类、`vnc-lab/signin/` 源码、
  `assets/ux-signin`、工具页第三张卡与 `openSignin`/`onShow`/`onHide`/`closeDetail` 的分支、
  `UxBootstrapGate` 与 `DefaultTermuxConfig` 两处钩子。
- 构建从 8 步回到 7 步；签到的前向校验改成**反向校验**（源码/smali/assets/`ux_tool_signin` 一律不许回流）。
- 手机端：`crontab -r`（原来只有签到那一条）、删 `~/.signin`；删前 `tar` 备份到
  `vnc-lab/tmp/removed/signin-backup.tar`（`tasks/` 只有模板、`accounts/` 为空）。
- 重装 APK 后 MIUI 又解绑无障碍 → `regrant-a11y.sh` 恢复，`dumpsys` 确认 Bound services 已回来。
- 真机验证：工具页只剩「自动点击器 / 跳开屏广告」，两个面板都能正常进。

---

#### v36：终端抽屉加青龙面板卡片（Termux 原生，按需部署）

> 用户：「在终端会话页面，抽屉侧边栏里（已有自动化 OpenCode）加一个部署青龙面板的自动脚本，
> 做一个类似 OpenCode 的卡片，点了就能自动部署」「这个是按需要部署的」

- 先按用户提示试容器（proot + Debian rootfs），**四次复现一 fork 就死锁**，dpkg 必挂 → 放弃（详见 AGENTS 5.5）。
- 转原生：`npm i -g @whyour/qinglong@2.24.0 --ignore-scripts` + 随 APK 分发预编译
  `node_sqlite3.node`（两份 sqlite3 都要放）+ `nodefix.js` 修 `process.execPath` +
  `sed` 把 5 处 `shell: '/bin/bash'` 改成 `$PREFIX/bin/bash`（否则任务一跑就 `spawn ENOENT`）。
  前端由 Express 自带托管，不需要 nginx；`static/build/app.js` 直跑，绕过只认 alpine/debian 的 `start.sh`。
- 卡片三态（部署 / 启动 / 运行中），状态靠**后台线程连 127.0.0.1:5700** 判定 ——
  `/proc/net/tcp*` 在 App 域被过滤、跨进程 `/proc/<pid>` 也 stat 不到，文件判定连错三次。
- 真机验证：卡片显示「部署」→ 点击解包 + 装（10s，npm 已有则跳过）→「启动」→ 面板起来
  （`HTTP service started on :::5700`，任务退出码 0）→ 再点直接开浏览器到登录页。
- 数据在 `~/.ql/data`，账号 `admin`/`admin123`（**尚未改**）。`~/.qinglong`（466MB，容器尝试的残留）待用户确认后删。
- **补充（同日）**：用户反馈「运行中不知道怎么停、看不到日志」。加 `stop.sh`（`kill panel.pid` 主进程 +
  兜底清「提前记录」的子进程，不用 `pgrep -f`——App 终端里 procps 对 /proc 可见性与 sshd 不同）和
  `log.sh`（前台 `tail -f`）。卡片运行中态多一行「停止 / 看日志」两个 `actionChip()` 按钮。
  真机验证完整链路：卡片启动 → 运行中显示两按钮 → 点停止（5700 释放、worker 无残留）→ 点看日志（实时 tail）。
  关键教训：别用 SSH `setsid` 起面板来测停止（进程组隔离导致 kill 送不到信号），真实链路是卡片前台启动。
- **补充（同日）**：用户问「依赖管理里的 Linux/node.js/python 三组能不能部署时就装好」。结论：青龙
  默认装不了——Linux 依赖走 apt/apk（Termux 用 pkg）、node.js 走 pnpm（没装）。改在 `install.sh`
  `[4/7]` 步骤手动预装：Linux 编译库 `pkg install libxslt libjpeg-turbo libpng freetype`；
  node.js `npm -g` 装 11 包 + `run.sh` 加 `NODE_PATH`（否则 require 不到）；python `pip3` 装 12 包
  （带 C 扩展的现场编译，单个 4-5 分钟）。唯一装不上的是 `canvas`（依赖 cryptography→要 Rust）。
  已实测：node 全局包带 NODE_PATH 可 require、python 包可 import、面板进程环境已带 NODE_PATH。

---

## 待办 / 悬而未决

1. 问 AI 若要**流式**：得放弃"空输出检测"（去掉 `tee`），或换一个能分配 pty 的方案
   （Termux 里没有 `script`/`stdbuf`，需要自己起一个 pty 转发）。
2. 抽屉里继续加卡片（照 OpenCode / 青龙三态卡抄）；问 AI 可扩展多轮/多文件。
3. 容器路线：`AGENTS.md` 5.5 已定性（v36 用 Termux proot 又挂了一次），**不要再拿它装青龙**；
   若真要碰，先按 5.1 换 proot-me 5.3.0 验证 fork。
4. **脚本签到已整体下线（v35）**：想签 App（淘宝/汽水音乐）就必须动屏幕，cron 脚本这条路走不通
   （汽水音乐接口要 `x-helios`/`x-medusa` 签名）。`tasks/` 下的任务脚本随目录一起删了，
   若哪天要签「有公开 HTTP 接口」的站点，按 AGENTS 5.4 的经验重做，别直接复活 v33。
5. 青龙面板：账号还是默认 `admin`/`admin123`，且监听 `0.0.0.0:5700`（局域网可达），建议改密码；
   容器尝试残留的 `~/.qinglong`（466MB）待用户确认后删。
6. 智能录制已整体下线（v32）。用户要的「抗遮挡/抗加载慢的签到」目前**没有方案**：
   现有的多点点击器只能按坐标点。若用户再提，先解决 AGENTS 5.3 列的「看得见 + 改得动」，
   别直接照 v31 重写一遍。
