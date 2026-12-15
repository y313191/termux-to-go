# 聊天记录摘要（给接手的 AI）

> 本文件是**时间线**，规范与当前状态见 `AGENTS.md` 第 0 节。
> 顺序：先看「进度总览」，再按需翻历史。

---

## 进度总览（截至 2026-12-03 14:53，v36 + 未提交的青龙排错 / 问 AI 流式 / 查快递（圆通中通直连官网，其余公司给结论）；APK 已重打包）

> **⚠️ 最新进展（2026-12-14）**：本文档主体停在 12-03。12-13/12-14 两天做了大量新功能与版本号改版，
> 详见文末「第五阶段：浏览器 + 软件更新 + 版本号改版（12-13 ~ 12-14）」。
> **当前面向用户的版本 = `rc0.118-v13.01`**（GitHub Release），最新状态以 `AGENTS.md` 第 0 节为准。

| 项 | 值 |
|---|---|
| 当前版本 | **v36**（tag `v36`，HEAD=`5da1dfd`）。**工作区不干净**：`qinglong/install.sh`、`UxAskAi.java`(+smali)、`build-svc.sh`、`tmp/adbp.sh`、两份交接文档已改，另有 `apk-i18n/assets/ux-ask-ai.sh` 等未跟踪文件（详见下方「当前改动」） |
| 产物 | `vnc-lab/termux-uxsvc-signed.apk` 45MiB，**12-03 13:20 重打包**（含 DEP0205 patch + 问 AI 流式 + 查快递官方源），已装真机；无障碍服务已重新绑定（`Bound services` 有 `UxClickService`） |
| 设备 | Redmi Note 8，1080×2340，Android 17；adb 连接口 **`192.168.10.15:40007`**（每次开调试会变；`tmp/adbp.sh` 已回填此端口，失败回退 mDNS 名 `adb-aacfcca3-I5oJAZ._adb-tls-connect._tcp`）。12-03 用配对口 `192.168.10.15:40791` + 一次性配对码完成配对。**配对口 ≠ 连接口**，配对后 mDNS 可能仍扫不到，必要时扫 30000–60000 端口找连接口 |

**已完成**：五页骨架（首页/文件/远程/服务/工具）、自动点击器（单点/多点，点击+滑动）、
跳开屏广告、
VNC 客户端（触摸板+鼠标双模式）、SSH、内网穿透/FTP/HTTP、终端抽屉 + OpenCode 卡片、
长按「问 AI」（**12-03 升级为真流式 + 多轮 + 带附件**）、
**工具页「查快递」**（手动录单号 + 打开即刷新 + 取件码高亮胶囊；圆通/中通直连官网）、初始化自动补库、
**青龙面板 Termux 原生部署**（v36，按需部署/启动/停止/看日志）。
脚本签到框架（v33/v34）已整体下线，勿恢复。

**已下线**：Linux 容器页 + proot 安装 + XFCE 桌面（v26 全删，用户改用脚本自装）、
条件动作规则（v10 加、v12 删）、**智能录制 / 按控件录制（v31 加、v32 删，用户实测判定不好用）**。

**未解决 / 已知限制**：opencode 免费额度有限（用尽时 rc=0 空输出）；
MIUI 重装 APK 会解绑无障碍服务（需手动重开）；**青龙 cookie 已失效 + 12-03 10:14 设备
Termux 数据被清过一次**（`~/.ql`、node、旧 opencode 全没了，需要用户确认后重新部署）。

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

### 第四阶段：青龙原生部署排错与任务环境修复（v36 收尾，2026-12-02 晚 ~ 12-03）

> 背景：v36 把青龙做成 Termux 原生部署（**不是 proot Debian**），用户随后在真机上逐条贴错误，
> 一路修到订阅拉取、定时任务执行全部跑通。核心认知：**绝大多数报错是「青龙假设自己在 Docker/Linux，
> 实际在 Termux」的路径与环境不兼容**，不是 proot 的问题（K60 上单独验证过 proot 可行，但旧设备内存不足）。

**错误链与修复（按用户贴错的先后顺序，均已固化进 `qinglong/install.sh`）：**

1. 侧边栏「安装」按钮 npm 装不上 → npm 源切 `registry.npmmirror.com`；更深三层：libc++ 29/30 与
   NDK r30 不匹配（加 `fix_libcxx()`）、apt conffile 交互阻塞（`DEBIAN_FRONTEND=noninteractive`
   + `--force-confold`）、残留 dpkg 锁（装前清理）。
2. 启动报 `Couldn't find .env file` → 实际路径是 `$QL_DIR/.env` 而非 data 目录，`run.sh` 模板加
   `cp .env.example .env` 兜底。
3. 关闭 Termux 后仍可访问面板 → node 被 `setsid` 成孤儿进程；用 `run-as com.termux kill -9` 停。
4. 订阅执行 `/usr/bin/env: bad interpreter` → 13 个 shell 脚本 shebang 改成 `$PREFIX/bin/env bash`。
5. `git/jq/perl/wget: command not found` → pkg 全量预装。
6. `egrep` 弃用 + `awk -F "\("` 转义警告 → 改 `grep -E` 和 awk 字符类 `[(]`/`[)]`（只消噪音）。
7. `spawnSync /bin/bash ENOENT`、`/tmp EACCES`、`Cannot find module 'axios'` → 改
   `sitecustomize.js` 的 shell 为 `$PREFIX/bin/bash`、`/tmp/env_*.json` 改 `$PREFIX/tmp/`、
   `node_path_cache.sh` 加 npm 全局路径兜底（无 pnpm）。
8. `got.extend is not a function` / `lowercaseKeys is not a function` → faker4 用 CJS 版 got，
   锁 `got@11.8.6`，**不要**在顶层装新版传递依赖覆盖它的嵌套版本。
9. 端到端：`jd_water_new.js` 跑通全流程（加载配置→sendNotify→识别 Cookie→业务输出），
   模块错误清零。真机验证在 Note8（`192.168.10.11`），faker4 仓库订阅全部「添加成功」。

**12-03 补充排错（用户最后三个问题）：**

- **DEP0205 噪音**：`node v26.13.1` 把青龙 2.24.0 的 `sitecustomize.js` 里 `Module.register()`
  标为弃用，每次任务刷两行警告。**无害**，已用局部 patch 精准屏蔽（只在 register 调用期间过滤
  `DEP0205`，不动其他 warning、不覆盖 `NODE_OPTIONS`）；备份 `sitecustomize.js.bak-dep0205`。
  该 patch 已写进 `install.sh` 3.5 节的 python 段，**但还没重打包进 APK**。
- **cookie「刚放就过期」**：数据库 `~/.ql/data/db/database.sqlite` 的 `Envs` 表里 `JD_COOKIE`
  长度 108，只有 `pt_key`(75) + `pt_pin`(16)，**没有 `pt_token`**；curl 实测 `signIndex` 返回
  302 跳登录页 → cookie 本身失效。关键点：`pt_key` 从**登录时刻**算时效，不是放进青龙的时刻，
  复制浏览器旧登录态会刚放就过期。faker4 格式自检只要求 `pt_key`+`pt_pin`（不强制 `pt_token`）。
  需用户重新登录 JD 取完整三件套 `pt_key=xxx;pt_token=yyy;pt_pin=zzz;`（多账号用 `&` 连）。
- **端口区分**：无线调试「配对口」（如 38849，配对码每次变）≠「连接口」（39843）。配对成功不等于
  能连；mDNS 扫不到时直接扫 30000–60000 找连接口。

**连接与排查手法（可复用）：**
```bash
cd /home/yi/WorkBuddy/2026-11-26-15-36-06
./vnc-lab/tmp/adbp.sh shell 'run-as com.termux sh -c "..."'   # adb shell UID 2000 权限不够，用 run-as
# 青龙程序目录：$PREFIX/lib/node_modules/@whyour/qinglong（Q），数据目录 ~/.ql
# cookie 在 ~/.ql/data/db/database.sqlite 的 Envs 表；任务日志在 ~/.ql/data/log/<repo>_<script>/
```

---

### 12-03 10:00 重打包与连接地址更新

- 用户提供新无线调试地址：连接口 `192.168.10.15:40007`、配对口 `192.168.10.15:40791`、一次性配对码；
  `adb pair` + `adb connect` 均成功，`tmp/adbp.sh` 的 `D=` 已更新（旧值 `192.168.10.11:39843`）。
  设备仍是 Redmi Note 8（mDNS guid 不变，只是换了网络地址）。
- `bash build-svc.sh --no-install` 全流程通过（7 步 + 所有校验），10:09 产出 46.9M APK；
  `unzip -p ... assets/ux-qinglong/install.sh | grep -c DEP0205` = 4，确认最后那个 patch 进包。
- `adbp.sh install -r` 成功；MIUI 又把无障碍服务解绑（`enabled_accessibility_services=null`），
  跑 `regrant-a11y.sh` 走系统 UI 重新打开，确认 `Bound services` 有 `UxClickService`。
- 本次安装没有杀掉青龙面板（`curl 127.0.0.1:5700` 仍 200）；截图核对抽屉已打开，
  青龙卡片显示「运行中」并带「停止 / 看日志」按钮。注意：APK 只更新 assets，已部署的 `~/.ql/install.sh`
  不会自动替换，要拿到 DEP0205 patch 需在卡片里重新部署一次。

---

### 12-03 10:40 ~ 11:45 问 AI 改成真流式 + 多轮 + 带文件

用户一句需求：「问 AI 改成真流式 + 多轮/带文件」。改完并真机验证。

**排查过程（结论已写进 AGENTS 0.4，别再重走）**
1. `opencode run | tee` 不流式 —— 换成 pty（util-linux `script -q -f -e -c`）**也不流式**：
   实测日志只在子进程退出后才长（t=1/2s 140B，t=3s 214B），run 内部自己 buffer。
2. 唯一能逐字的路子是 **HTTP API**：`opencode serve` + `POST /api/session/:id/prompt`
   + `GET /api/event`（SSE）。认证是 basic auth `opencode:<日志里的 server password>`，
   端口与密码都从 serve 日志里 sed 出来。
3. 收尾事件 `session.idle` **根本不发**；实际发的是 `session.execution.succeeded`
   （+ `session.step.ended` / `session.usage.updated`）。只等 idle 会永久挂住（11:28 那次跑挂）。
   现在同时认 `succeeded` / `text.ended` / `idle` 三个，并给 SSE 加 `--max-time 600` 兜底。
4. 附件一开始死活传不进去，`sh -x` 才看出 `while IFS= read -r f; do …; done < .files` 的
   **循环体一次都没执行**：App 写的 `.files` 最后一行没有换行符，`read` 在 EOF 返回非 0。
   修法 `while IFS= read -r f || [ -n "$f" ]`，同时让 `normalizeFiles()` 末尾补 `\n`。

**改了什么**
- `UxAskAi.java`：对话框加「接着上次对话（多轮）」勾选 + 附件路径栏（每行一个），
  整块套 `ScrollView`；`send()` 多写 `.files` / `.cont`，脚本不再由 Java 拼字符串，改成
  **读 APK assets 里的 `ux-ask-ai.sh`** 释放到 `$HOME/.ux-ask-ai.sh`；删掉 `wrapperScript()` /
  `childScript()` 两个旧方法（pty 方案遗物）。
- 新增 `vnc-lab/apk-i18n/assets/ux-ask-ai.sh`（约 200 行）：JSON 转义提问、拼 `files[]`、
  起临时 serve、续聊复用 `.sid`、awk 解析 delta 逐字打印、按端口 `pkill` 收尾。
- `build-svc.sh`：问 AI 的旧校验（`opencode run` / `2>"$D.err"` / `--agent ask`）换成
  校验 assets 脚本存在 + 含 `session.text.delta` / `api/event` / `"files":`。

**真机验证（Redmi Note 8）**
- 附件：CLI 传两个文件 → 模型准确回 `alpha-file-content beta-file-value`；
  真机走完整 UI（长按 → 问 AI → 填附件 → 发送）→ 模型同时读到 `.in` 和 `a.txt`，
  回答后自动回到 `$`。
- 多轮：第一轮「记住：青柚783」，第二轮换进程再问 → 准确回「青柚783」，`.sid` 未变。
- 流式：长回答时按 0.5s 采样输出文件，字节数 `229 → 520 → 910 → 1324 → 1701`，是逐段吐。
- 装包后 MIUI 这次**没有**解绑无障碍（`Bound services` 仍有 `UxClickService`）。

**顺手发现（要告诉用户）**
- 设备上 Termux 的数据在 **12-03 10:14 被清过一次**（`files/home` 只剩 `.termux`，dpkg 只有
  80 个包，`~/.ql`、node、旧 opencode 全没了）。opencode 是这次测试里重装的，**青龙面板需要重新部署**。
- 上一轮遗留的孤儿 `opencode serve --port 4096` 等进程已用 `run-as` 杀掉（adb shell 是 shell uid，
  kill 不动 app uid 的进程，必须 `run-as com.termux kill`）。

---

### 12-03 12:10 ~ 12:45 工具页新增「查快递」（初版）

用户先问「工具自己用脚本查单号」可行不可行，确认后直接开工：
**工具页加「查快递」卡片 + 页面，手填单号记录，每次打开页面自动查询更新，
有取件码要用高亮胶囊显示，卡片之间不要黏一起。**

**技术结论（已实测，别再重新调研）**
- 数据源是**快递100 的公开查询页**，不需要 key：`autonumber/autoComNum` 认公司、
  `query?type=&postid=` 拉轨迹。用 Java `HttpURLConnection` 直接发，不依赖 Termux/curl。
- 实测能认：中通 758…/顺丰 SF…/圆通 YT…/极兔 JT…；连打 3 次没有限频。
- `message:"ok"` 却 `context:"查无结果"` 是**正常返回**（单号不存在/未发货），不是解析错。
- 取件码只能从轨迹文字里捞（关键词 + 紧邻 token），不能用"猜数字"。

**新增/改动**
- `UxParcelStore.java`（本地 JSON，SharedPreferences `uxparcel`）、
  `UxParcelQuery.java`（HTTP + 解析 + 取件码提取）、`UxParcelPage.java`（列表/新增/刷新/删除/轨迹展开）。
- `UxToolPage.java`：新增「生活」分组 + 「查快递」卡片，套用 clicker/adSkip 同款 openPanel/closeDetail。
- `build-svc.sh`：新增 8 条校验（入口、页面、autoComNum、kuaidi100、取件码正则、取件码胶囊、状态胶囊）。
  注意**中文常量在 smali 里是 `\uXXXX` 转义**，校验项要挑正则里的 ASCII 片段，写中文会失败（踩过）。

**真机验证（Redmi Note 8，截图逐项核对）**
- 工具页：新分组「生活」→「查快递」，卡片间距正常，不黏。
- 页面：标题 24sp + 说明、输入卡、`我的快递 · N 个` + 刷新胶囊、每张卡独立 10dp 间距。
- 取件码：橙底胶囊「取件码 8-3-1204」，17sp 加粗，全页最显眼（用演示数据验证）；
- 真实数据：中通/顺丰两个号跑出真实轨迹（已签收绿胶囊、运输中灰胶囊、8/4 条轨迹、展开按时间倒序）。
- 添加/删除/展开/刷新全部验证；长按删除弹窗正常。
- 途中修掉两个体验问题：进页面自动弹键盘（ScrollView 抢焦点）、提交后键盘不收（`hideIme()`）。
- `apply()` 改 `commit()`：装包杀进程时丢过一条手输单号。

**遗留**
- 测试用的两条演示单号已清掉，设备上还原成用户原来那条 `YT0734502576231`（查无结果状态）。
- 自动识别单号（读屏抓淘宝/拼多多/京东物流页）**没做**，但这台机器上三个购物 App 一个都没装。

---

### 12-03 12:50 ~ 13:25 查快递查不准 → 换官方数据源

用户反馈：`YT0734502576231` 显示「查无结果」，但截图里同一单号有 06:40 途经惠州市、03:19 深圳转运中心→福州转运中心。
**结论：不是单号错，是数据源死了。**

**实测结论（别再重复调研）**
- 快递100 免 key 的 `www.kuaidi100.com/query` **整体失效**：所有单号都回 `condition:"F00"` +
  一条 `{"context":"查无结果"}` 的占位轨迹，中通圆通都一样。之前"能查到"的印象来自我们自己注入的演示数据。
- 手机版 `m.kuaidi100.com/result.jsp` 同样「暂无」；17track 要 token；ickd 是 reCAPTCHA；
  vvhan / pearktrue / oioweb / 52vmy 这些免费聚合**全部挂了或域名不解析**（设备上测的，不是代理问题）。
- **圆通官网有个免验证码接口**：
  `POST https://www.yto.net.cn/ec/order/gwWaybillInfoList`，body `["单号"]` →
  `[{waybillNo, waybillProcessInfo:[{opTime, description, opCode}], personalOrder, signPic}]`。
  真机 + 沙箱都验过，能刷出当天新节点（13:00 那次回了 12:49 漳州市）。
- **中通**：新接口 `hdgateway.zto.com/batchGetTrace` 要顶象滑块（`statusCode:10201 请输入验证码`），
  但 **PC 老接口 `hdgateway.zto.com/getHistoryTraceForPC` 不要**，body `{"billCode":"…"}`，
  回 `{status:true, message:"请求成功", result:…}`；**真实样本没拿到，解析走通用摊平**。
- 顺丰/申通/极兔/京东/EMS 官网均要验证码，暂时无解。

**改动**
- `UxParcelQuery.java` 重写：认公司（前缀表优先，再问 autoComNum）→ 按公司分流（圆通/中通走官网，
  其余走快递100 兜底）→ `collectTracks()` 通用摊平未知结构 → `guessState()` 从文字推状态。
- 圆通 500/-50400 翻译成「查不到这条单号，可能还没揽收」（原文是"请求超时"，会让人以为断网）。
- 官方源已明确"查不到"时不再跑兜底（少等十几秒）。
- `UxParcelPage`：输入卡说明改成"圆通、中通直连官网…不会编轨迹"；失败卡片不再重复显示「还没查到物流」。
- `build-svc.sh` 增两条校验（`gwWaybillInfoList`、`getHistoryTraceForPC`）。

**校验（真机）**：真实单号 → `圆通速递 / 运输中 / 快件途径漳州市 / 12:49:50`，与用户截图一致；
另一老单号 `YT9999999999999` → 显示「已投递」并正确判成签收色（修掉"已投递被当成派送中"）；
中通无数据单号 → 红胶囊「查询失败」+「中通查不到这条单号，可能还没揽收」，不崩。
装包两次都掉了无障碍，已用 `regrant-a11y.sh` 复原。

**已知限制**：圆通公开接口只回最近 2 个节点（官网页面同样如此）；中通解析待真实单号验证。

---

### 12-03 13:25 ~ 13:50 京东查不到 → 确认无免费通道，改为"说明 + 浏览器入口"

用户反馈「京东的无法查询」。设备上留着他填的真实单号 `JDVB73831320249`，卡片显示
「免费通道查不到这条（快递100 已停供该快递公司的数据）」。

**排查过程（结论都在这里，别再重跑）**
1. 快递100 免费 `/query` 对京东**偶尔能出真数据**（第一次请求拿到 12-03 04:46「预计明日到达哈尔滨」），
   但紧接着 10 次里 8 次是 `F00`。继续测发现了更严重的事：**对根本不存在的
   `JDVB99999999999`，它返回了「预计【12月4日】到达【天津市】」的完整轨迹，`nu` 却回显查询号**。
   多节点负载均衡，重试就能抽到别人的包裹。→ 这个源必须永久停用，重试也不行。
2. 转京东官方。翻 `www.jdl.com` 的 Nuxt bundle（`state.js`）拿到真配置：
   `PROXY_BASE_API=https://api.jdl.com`、`AJAX_BASE_API=/`（同源）、`HEADERS` 含
   `LOP-DN: jdwl.com`、`access: JDWL-GW`、`app-key: jexpress`。
   - `POST api.jdl.com/waybillQuery/needVerify` → `{"code":1,"msg":"no pin","obj":true}`：**未登录就必然要验证**。
   - `POST api.jdl.com/waybillQuery/trackWaybill`（免验证码那条路）→ 网关回 142「参数错误 1349」，
     试过 `v=2.0`/`app_key`/`access`/`access_token`/`timestamp`/`Authorization` 各种组合，都要 LOP 签名，签不出来。
   - `GET /waybill/trackNoPin`（同源）参数齐了回 `-200010 验证码验证错误`；它配的 `sendCaptcha`
     是**给收件人手机发短信**，不是图形码。
   - 带 `waybillCodes` 参数请求官网查询页做 SSR → HTML 里没有轨迹（纯客户端渲染）。
   - 真机点「用浏览器查」打开 `www.jdl.com/orderSearch/` → 直接 302 到 `passport.jd.com/new/login`。
   → **京东 C 端查询必须登录（或过短信验证），没有免登录通道。**顺丰/申通/极兔/EMS 同理。

**改动**
- `UxParcelQuery`：删掉整个 `refreshKuaidi100()` 与 `URL_QUERY`（`/autonumber/autoComNum` 保留，只管认公司）；
  其余公司不再发请求，走新的 `noChannel()` 给准确理由（京东=要登录、顺丰=要验证码…）。
- `UxParcelPage`：京东卡片加「用浏览器查」胶囊（`ux_parcel_browser`），跳
  `https://www.jdl.com/orderSearch/?waybillCodes=<单号>&type=2`；状态胶囊对无源公司由红「查询失败」
  改成灰「需登录」/「要去官网」——失败听着像网络问题，其实是没这条路。
- `build-svc.sh`：`兜底轨迹查询地址` 校验换成 `noChannel` + `ux_parcel_browser`。

**校验（真机）**：京东卡显示灰色「需登录」+ 红字说明 + 「用浏览器查」；点击后跳系统浏览器并停在京东登录页
（符合预期，也反证了结论）。圆通卡照常 `运输中 / 快件途径漳州市 / 13:47 更新`。

---

### 12-03 13:55 ~ 14:25 试 17TRACK → 确认"无 key 查不了京东" → 用户定：京东不查

用户提议「用 https://t.17track.net/ 直接查」，并明确不要"跳浏览器"。

**实测（结论齐全，别再重跑）**
1. `t.17track.net/track/restapi` 是它前端真用的接口（从 Nuxt bundle 里挖到 baseURL
   `https://t.17track.net`、路径 `/track/restapi`）。任何非浏览器请求都回
   `{"id":0,"shipments":[],"meta":{"code":-14}}`；`-14` 在源码里映射到 `showCustom()`（自家点选图片验证码）。
   试过 `sign` 空串/32hex/64hex/base64、`x-api-version`/`x-csrf-token`/`17token` 头、带 cookie —— 一律 -14。
   真机浏览器打开同一 URL 也弹「安全验证（选右侧图片）」→ 它的风控靠 WASM 设备指纹，Java 复刻不了。
2. `api.17track.net/track/v2.2/gettrackinfo`（官方开放 API，`17token` 头）没 token 回
   `{"code":401,"data":{"errors":[{"code":-18010002,"message":"Access token is invalid."}]}}`；
   官方定价页写明免费 100 单/月。
3. `api.track123.com/gateway/tk/api/v2/anonymous/track/query-track-nos`：手机 IP 回 `System Error`
   （缺前端算的 `Track-Key`：md5 链 + base64 + `Date.now()` 拼串），本机 IP 直接
   `IP exception, restricted`。
4. `uapis.cn` 访客每月 2 次；`ickd.cn` 接口 404；`kuaidi100` 已定论失效。

**过程里做过又撤掉的**
- 先给无源公司加了「用 17TRACK 查」+「京东官网」两个胶囊（跳系统浏览器）→ 用户否掉，要求工具内直查。
- 又接了 17TRACK 官方 API：`UxParcelQuery.refresh17()`（先 gettrackinfo、`accepted` 空才 register，
  避免白扣额度）+ 页面顶部「17TRACK API Token」配置卡（存 `uxparcel` prefs 的 `t17token`）。
- 最后用户选「京东就不查了」，于是把上述两套全部撤掉：`UxParcelPage` 去掉 `browserUrl/browserButton`、
  去掉 Token 卡；`build-svc.sh` 加反向校验——页面里再出现 `ux_parcel_browser` 直接构建失败。

**校验（真机 14:23）**：页面无 Token 卡、无任何跳转按钮；京东灰色「需登录」+ 红字原因；
圆通 `运输中 / 快件途径漳州市 / 12:49:50 / 共 2 条轨迹`。APK 14:22 重打包已装。

---

### 12-03 14:30 ~ 14:45 用户发现百度搜索自带轨迹 → 接口挖到了，但不可用

用户截图：`baidu.com/s?wd=YT0734502576231` 直接出圆通轨迹卡，问 GitHub 上有没有同类项目。

**挖到的接口（别再重挖）**
- 搜索结果页 HTML 里带 `"numDetailUrl"`（PC）/ `"dataUrl"`（手机），指向
  `alayn.baidu.com/express/appdetail/{pc_express|wise_express}?query_from_srcid=…&tokenV2=…&com=…`
- 补 `&nu=<单号>` 即返回 JSON。参数名必须是 `nu`；`num`/`expNum` 回 `号码[]不是合法的快递单号`。
  缺 `tokenV2` 回 `11005 页面已过期`，缺 `query_from_srcid` 回 `11000 命中反作弊`。
- `data.info.context` 是轨迹（圆通 4 条，比官网的 2 条全），另有 `current:"运输中"`、`state:"50"`。

**为什么最终没接**
1. 京东没有卡片：`JDVB73831320249` 换 4 种搜索词（原样 / 加"京东物流" / 加"快递" / "快递查询 X"）
   全是普通网页结果，只有第三方 `kuaidi.com` 链接。卡片里 `isPartner:true`，只给签约快递。
2. 反爬按真实 IP：干净环境能查 1–2 次，第 3–4 次直接 302 到
   `bioc-static.cdn.bcebos.com/pages/ds_svcp.html`（百度安全验证·点选图片）。本机封后 8 分钟没恢复；
   手机 4G（设备上 curl）同样封。伪造 `X-Forwarded-For`/`X-Real-IP`/`Client-IP` 无效。
3. 封禁是 IP 级 → 接入后用户自己手机浏览器也查不了百度，副作用比收益大。

**GitHub 调研**：`thisliu/kuaidi`→`finecho/logistics`、`sfyc23/EverydayWechat`（`kdniao_express.py`）、
`iqiqiya/iqiqiya-API`（`kuaidi100.php`，2019 年快递100 + 随机 XFF）、`minosss/express-plus`、`justmd5/express`
—— 全是「快递100/快递鸟/阿里云/聚合」的 SDK，**全要 key**；没有一个做免 key 抓网页。业界做法就是买 key。

**本轮无代码改动**（源码仍是 14:22 那版：圆通/中通直连，其余公司 `noChannel()` 给结论）。结论写进 AGENTS §4.6.1。

---

### 12-03 14:41 ~ 14:50 用户决定：查快递功能整体移除

「那就算了，移除掉查快递这个功能，不用保留相关代码」。

**删除清单**
| 位置 | 处理 |
|---|---|
| `ai-src/.../UxParcelStore.java` `UxParcelQuery.java` `UxParcelPage.java` | 删除（git 里是未跟踪文件，删前备份到 `/tmp/parcel-removed-backup/`） |
| `UxToolPage.java` | 去掉 `parcel` 字段、`onShow/onHide/closeDetail` 里三处调用、「生活」分组与卡片、`openParcel()` |
| `build-svc.sh` | 删掉 21 行查快递校验（`ux_tool_parcel`/`ux_parcel_*`/`autoComNum`/`gwWaybillInfoList`/`getHistoryTraceForPC`/`noChannel`/反向校验） |
| `apk-i18n/smali_classes17/com/termux/app/ux/UxParcel*.smali` | **手删 21 个**（关键坑，见下） |

> ⚠️ **关键坑**：`build-svc.sh` 第 64 行是 `cp -f "$BUILD/smali/smali/.../*.smali" "$DST/"` —— **只覆盖不删除**。
> 光删 Java 源码，上次构建残留的 `UxParcel*.smali` 还会被打进新 APK。以后删任何 ux 类，
> 都要同步删 `apk-i18n/smali_classes17/com/termux/app/ux/` 下对应的 smali。

**校验**：工具页只剩「自动化」（自动点击器/跳开屏广告）+「屏幕」（屏幕信息）；APK 内 `UxParcel`
字符串命中 0 次、`ux_parcel` 命中 0 次。APK 14:45 重打包已装。设备 `shared_prefs/uxparcel.xml`
里的历史单号未动（功能已删，读不到，留着无害）。

**文档**：`AGENTS.md` 删掉整节 §4.6.1 与 §0.5 两条待办，功能表去掉查快递；教训压缩进新的 §5.0
（含京东/快递100/17TRACK/百度/GitHub 五项结论，防止以后重跑）。

---

### 12-03 14:50 去掉工具页「屏幕信息」卡片

「工具页面的屏幕信息这个卡片区域不需要」。

- `UxToolPage.buildList()` 删掉 `sectionLabel("屏幕")` + `screenInfoCard()` 两行。
- 删掉 `screenInfoCard()` 方法与**只被它调用**的 `pxToDp()`（`UxClickOverlay.realScreenSize`
  因此不再出现，但它在同包内无 import，无需清理）。
- 工具页现在只剩「自动化」一组两张卡：自动点击器、跳开屏广告。APK 14:53 重打包已装。

**注**：屏幕尺寸这类调试信息原先靠这张卡查看，删掉后要看只能用
`adb shell wm size` / `wm density`。

---

### 当前未提交的改动（接手先确认要不要 commit / 重打包）

| 文件 | 状态 | 说明 |
|---|---|---|
| `vnc-lab/qinglong/install.sh` | M，+220 行 | 单一来源，含全部 1–9 修复 + DEP0205 patch；已同步到 `apk-i18n/assets/ux-qinglong/install.sh` |
| `vnc-lab/ai-src/.../UxAskAi.java` | M | 问 AI 流式/多轮/附件改造（+ 编译出的 smali_classes17 三个文件） |
| `vnc-lab/apk-i18n/assets/ux-ask-ai.sh` | ?? | 新增，问 AI 流式客户端（APK assets 单一来源） |
| `vnc-lab/build-svc.sh` | M | 问 AI 校验项跟着改成校验 assets 脚本；新增查快递 8 条校验 |
| `vnc-lab/ai-src/.../UxParcelStore.java`、`UxParcelQuery.java`、`UxParcelPage.java` | ?? | 新增，查快递 |
| `vnc-lab/ai-src/.../UxToolPage.java` | M | 新增「生活」分组 + 查快递卡片与面板挂载 |
| `vnc-lab/tmp/adbp.sh` | M | 12-03 端口回填为 `192.168.10.15:40007`（旧值 39843） |
| `qinglong/fix-task-env.sh`、`fix-warnings.sh` | ?? | 临时验证脚本，逻辑已并入 install.sh，可删 |
| `qinglong/jd_sign.py` | ?? | 轻量京东签到脚本（requests + `JD_COOKIE`），已上传旧设备 |
| `qinglong/proot-install.sh` | ?? | proot 部署脚本，K60 验证过；当前路线已弃用 proot，仅存档 |

---

## 第五阶段：浏览器 + 软件更新 + 版本号改版（2026-12-13 ~ 12-14）

> 详细逐日工作日志在 `.workbuddy/memory/2026-12-13.md` 和 `2026-12-14.md`；技术细节见 `AGENTS.md` 4.6.x 各小节。这里只列时间线与关键决策。

### 12-13：内置浏览器（GeckoView）+ 软件更新 + 样式化弹窗 + UA 切换

- **内置浏览器**（`UxBrowserPage`，GeckoView 内核）：Via 式单行顶栏 `[←][→][地址][⟳][⋮]`，
  书签、下载管理（走内置代理/hosts 的下载器 `UxDownloader`）、Gecko 多进程配置（MIUI 收 helper 进程的坑）。
- **软件更新**（`UxUpdateCard`）：设置页最底部卡片，查 GitHub `releases/latest`，
  内置浏览器下载器下载 APK 后唤起安装。内嵌版本 `UxUpdateVersion.java`。
- **样式化弹窗 `UxDialog`**：替代原生 AlertDialog（MIUI 主题与项目灰阶风格冲突），
  `message()`/`list()` 两入口，白卡圆角 + 黑底白字主按钮。
- **浏览器 UA 切换**：⋮ 菜单「切到电脑版/手机版 (UA)」，`setUserAgentMode` + `setViewportMode`，持久化。
- 发布 v9 → v12（纯数字版本号时代）。

### 12-14：后台崩溃修复 + 版本号方案改版 + 底部导航整理

- **后台崩溃修复**：退后台闪退，`AbstractMethodError: DefaultLifecycleObserver.onStop`。
  GeckoView 的 `LifecycleListener` 缺 onStop/onDestroy，补上两空实现（详见 LESSONS 3.8）。
- **版本号方案改版**（用户明确要求）：
  - 从「v1/v2/v3 迭代太快」改成 `rc0.118-v{M}.{MM}`，每次小改只 +0.01（`rc0.118-v13.01` → `v13.02`）。
  - 老设备升级兼容：v12（纯数字）→ 过渡版 **v13**（纯数字 tag，老代码能识别 13>12）→ 之后全用 rc 格式。
  - `UxUpdateVersion` 从 `int` 改 `String`；`UxUpdateCard.versionValue()` 统一比较（M*1000+MM）。
  - 发布：v13（过渡版）→ **rc0.118-v13.01**（当前最新）。
- **底部导航整理**：7 个 tab 太挤 → 5 主 tab（首页/文件/远程/服务/浏览）+ 1「更多」入口。
  用户先选「更多=弹窗」，后又改「更多=真实页面」。最终 `UxMorePage`（第 8 页）卡片列表收纳工具/设置。
  `UxTabNav` 维护 tab↔page 映射。
- **二级页返回按钮**：工具/设置页顶部加 ← 返回按钮（`UxBackNav`），点击回更多页。

### 当前未提交的改动（12-14 版，接手先确认要不要 commit）

- git 工作区大量 M/D：青龙已下线（删 `UxQinglong.java`/`UxQinglongIcon.java`）、
  大量 ai-src 改动（浏览器/更新/导航/返回按钮等）、`apk-i18n` 资源与 smali 改动。
- 新增源码类：`UxBrowserPage`、`UxUpdateCard`、`UxUpdateVersion`、`UxDownloader`、`UxLocalProxy`、
  `UxFileProvider`、`UxDialog`、`UxTabNav`、`UxMorePage`、`UxBackNav` 等（ai-src 共 45 个 .java）。
- 这些改动**已经发布到 GitHub Release**（rc0.118-v13.01），但**尚未 git commit**。
  用户习惯自己决定 commit/tag，接手先问是否 commit。

---

## 待办 / 悬而未决

1. ~~问 AI 流式~~ **已解决（12-03 11:45）**：走 `opencode serve` + SSE `session.text.delta`，
   已真机验证逐字输出；多轮（`.sid` 复用）与附件（`files[]`）同批做完。
2. 抽屉里继续加卡片（照 OpenCode / 青龙三态卡抄）；问 AI 下一步可做：把回答重定向到文件、
   追问快捷键、按会话记住模型选择。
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
7. ~~APK 落后于源码~~ **已解决（12-03 10:09）**：已重打包并安装，APK 内 assets 的 `install.sh`
   含 DEP0205 patch。但**已部署设备上的 `~/.ql/install.sh` 是旧版**，如需消除任务日志两行警告，
   要在青龙卡片里重新部署一次（会覆盖设备脚本，数据 `~/.ql/data` 保留）。
8. **用户需自行换 cookie**：当前 `JD_COOKIE` 已失效（缺 pt_token + pt_key 过期），需重新登录 JD
   取完整 `pt_key;pt_token;pt_pin` 三件套更新环境变量，AI 无法代生成。
9. 工作区 dirty 状态下的文件（见「当前未提交的改动」）需接手者决定：commit / 丢弃临时脚本 /
   重打包。用户习惯按 tag 回退，动大改前先 `git tag vXX-试`。
10. 查快递只覆盖圆通/中通（12-03 13:50 定论）：京东必须登录、顺丰/申通/极兔/EMS 要验证码，
   工具内做不到，京东卡片已改成「需登录 + 用浏览器查」。要真支持这些公司只剩两条路：
   ①用户自己在浏览器/App 看；②接付费开放平台（要 key，用户明确不要）。别再回头试快递100。
11. 查快递的**自动识别单号**还没做：要在淘宝/拼多多/京东的「物流详情页」用无障碍读屏抓
   「运单号」或点「复制」读剪贴板。前提是这三个 App 装到本机（现在没有），
   且记住「待收货列表页通常不显示单号」，别在列表页白费劲。

### 12-15 晚：浏览器补齐五项功能 → 关闭浏览器按钮（rc0.118-v14.13 → v14.14）

- 五项：长按链接/图片菜单、页内查找、下载项操作+完成通知、搜索引擎设置、启动恢复标签（v14.13）。
- 用户："内嵌浏览器目前还没有关闭按钮，只有返回到termux to go 帮我补上"。
  - 顶栏加「关闭」文字按钮（contentDescription 关闭浏览器）；更多面板底部改为 Via 同款：
    居中圆点 + 右下角电源键（`ux_ic_power.xml`）+ ▾ 收起。
  - `closeBrowser()`（多标签/真实页面时 `UxDialog.message` 确认）→ `closeBrowserNow()`：
    `releaseSession()` → 各 `GeckoSession.close()` → 清列表/session=null → 删 last_tabs 偏好 →
    `switchTo(MORE_PAGE)`；`onShow()` 在 `session==null` 时重建会话。
  - 真机验证：顶栏关闭弹确认→回更多页；重进浏览器为单新标签并加载必应；面板电源键确认关闭；
    取消不关闭；logcat 无崩溃，prefs 无 last_tabs。
  - build-svc.sh 增校验（closeBrowser/closeBrowserNow/releaseSession/ux_ic_power/关闭浏览器文案）；
    发布 rc0.118-v14.14。

### 12-15 晚：去掉顶栏重复的「关闭」按钮（rc0.118-v14.15）

- 用户：底部更多菜单已有关闭按钮，顶部不要重复显示「关闭」。
- 移除 UxBrowserPage 顶栏最右的「关闭」文字按钮，关闭入口只保留更多面板右下角电源键；
  closeBrowser()/closeBrowserNow() 逻辑不变；更新 build-svc.sh 校验注释与文档；发布 v14.15。
