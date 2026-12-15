# Termux To Go 定制版 — 工作目录规范

> **给接手的 AI**：这是一个基于 Termux 二次打包的定制 APK，通过 smali 注入叠加了
> 首页 / 文件 / 远程 / 服务 / 工具 五个页面、自动点击器、跳开屏广告、终端抽屉卡片和长按「问 AI」。
>
> **读法**：先读第 0 节「当前状态」——那是"现在在哪、哪些是坑、别重复查什么"；
> 要动手时看第 2 节命令；改某个功能再翻第 4 节对应小节。
> 逐日工作日志在 `.workbuddy/memory/YYYY-MM-DD.md`，完整对话时间线在 `CONVERSATION-HISTORY.md`。

---

## 0. 当前状态（rc0.118-v14.15，2026-12-15）

### 0.1 代码与版本

| 项 | 值 |
|---|---|
| **面向用户的版本（GitHub Release）** | **rc0.118-v14.15**（2026-12-15 最新，见下方「软件更新」表） |
| git tag（内部代码版本） | 最新 `v36`（HEAD=`5da1dfd`，青龙面板卡片）；git 工作区有大量未提交改动（青龙已下线删除 UxQinglong 等） |
| 上一个 git tag | `v35`（移除脚本签到）、`v34`（签到界面）、`v33`（签到框架，**已撤销**）、`v32`（移除智能录制） |
| 构建产物 | `vnc-lab/termux-uxsvc-signed.apk`（当前约 135M，含 GeckoView 内核），由 `build-svc.sh` 一条龙构建+签名 |
| 源码类 | `vnc-lab/ai-src/com/termux/app/ux/` 共 45 个 `.java` |

> **两套版本号不要混淆**（重要）：
> - **git tag `vN`**：内部代码版本，用户自己决定何时打，与发布无关；
> - **GitHub Release `rc0.118-vM.MM`**：面向用户的更新版本，由 `build-svc.sh --release` 自动发布。
> 两者完全独立，见 0.1 下方「版本号方案」。

**回滚方式**：`git checkout v22 -- .` 回容器时代，或 `git reset --hard v36` 回到 tag 状态。
要动大改之前先 `git tag vXX-试`，用户习惯按 tag 回退。

**软件更新 / GitHub Release（2026-12-13 新增，2026-12-14 版本号方案改版）**：

| 项 | 值 |
|---|---|
| 发布仓库 | `y313191/termux-to-go`（gh CLI，token 有 repo 权限） |
| 已发布最新版本 | **rc0.118-v14.15**（2026-12-15，JS 弹窗/圆角过渡动画/下载确认与网速/F12 悬浮调试；Via 风格标签面板；历史/书签点击跳转修复；长按链接/图片菜单、页内查找、下载项操作(打开/分享/取消/重试/删除)+完成通知、搜索引擎设置(必应/百度/Google/自定义)、启动恢复上次标签；浏览器「关闭」按钮：更多面板右下 Via 同款电源键（顶栏不重复显示「关闭」），关闭全部标签/会话并回更多页） |
| 内嵌版本 | `UxUpdateVersion.java` 的 `LOCAL_VERSION`（**String**），由 `--release` 自动改写 |
| 更新入口 | 设置页最底部「软件更新 → 检查更新」卡片，查 `api.github.com/.../releases/latest` |
| 发布规则 | **每次改动验证后必须发布**（见 6.1 节），发布 ≠ git commit |

**版本号方案（2026-12-14 改版，重要）**：
- 新格式 `rc0.118-v{M}.{MM}`：`rc0.118` 固定主版本（Termux 0.118 基线 rc 标识），`v{M}.{MM}` 是迭代号。
  **每次小改动只给 `.MM` 加 1**（如 `rc0.118-v13.01` → `rc0.118-v13.02`），大改动才升 `M`。
- 版本比较统一走 `UxUpdateCard.versionValue(String)`：迭代号转单调整数 `M*1000+MM`
  （`rc0.118-v13.01`→13001）。旧纯数字 tag `v13` 也映射到 `M*1000`（13000），量纲一致。
- **过渡版 v13 已发**：tag 用纯数字 `v13`（老设备 v12 的旧 parseVersion 只能解析纯数字，13>12 会升级），
  v13 起代码已是新解析逻辑，之后全部用 `rc0.118-v13.XX` 格式。
- 发布脚本：`bash build-svc.sh --release`（不带参数）= 小版本 +0.01 自增；
  `--release 13.01` / `--release rc0.118-v13.01` = 手动指定。tag 与代码版本一致。

> 注意：git tag（内部代码版本）与 GitHub Release tag（面向用户）两套体系独立，不要混淆。
> git tag 由用户自己决定何时打，Release 由脚本自动发布。

### 0.2 设备与连接

- Redmi Note 8（ginkgo），**1080×2340，density 440**，Android 17 / SDK 37。
- 无线调试端口**每次开调试都可能变**（历史：38133 → 39003 → 37063 → 41385 → 39843 → **40007**）。
  当前连接口 `192.168.10.12:37989`（配对口 `192.168.10.12:42651`，配对码一次性，用完即弃）；
  配对口 ≠ 连接口，配对后仍要 `adb connect` 连接口。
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
| 浏览 | **内嵌极简浏览器**（GeckoView 内核 + Via 式单行顶栏） | `UxBrowserPage`（ai-src → classes17）+ GeckoView（smali_classes18/19 + lib/ + assets） |
| 更多 | **次要功能入口页**（工具/设置/OpenVPN 卡片列表），底部第 6 个 tab | `UxMorePage` + `UxTabNav`（tab↔page 映射） |
| 更多 → OpenVPN | **全局代理**：导入 .ovpn → 连接/断开 → 真实引擎状态与日志；代理手机所有 App 流量 | `UxVpnPage` / `UxVpnService` / `UxOvpn3Client` + `libovpn3.so` + SWIG 绑定 |
| 终端抽屉 | 左边缘拉手拉开，「AI 工具」+「服务面板」两组：**OpenCode 安装卡片**、**青龙面板卡片**（按需部署/启动/打开） | `UxAutomationDrawer`、`UxDrawerHandle`、`UxOpenCodeIcon`、`UxQinglong`、`UxQinglongIcon`、`UxSessionLauncher` |
| 终端长按菜单 | 复制 / 粘贴 / 快捷命令 / 更多 / **问 AI**（真流式 · 多轮 · 带附件） | `TextSelectionCursorController$1.smali` + `UxAskAi` + `assets/ux-ask-ai.sh` |
| 启动自愈 | 缺 `libpixman`/`libacl` 时后台补装 | `UxDepSetup` |

> 所有 ux 业务类（含首页 `HomeDashboardView`、`UxPageAnim`、`UxServicesPage`）都在 `smali_classes17`，
> 由 `ai-src` 编译生成并覆盖，**改 Java 就是唯一来源**；
> **唯独 VNC 那批在 `smali_classes9`，是手工改的 smali，构建不会覆盖**（见 4.4）。

### 0.4 已知问题（**别再当 bug 重查**）

1. **opencode 免费额度有限**（当前模型 `big-pickle`）。额度用尽时它可能 **rc=0 但没有任何输出**，
   问 AI 会打印「AI 没有返回任何内容（可能额度用完或网络异常，重试或换模型）」。
   要恢复得连 provider 或在 opencode 里换模型，不是 APK 的问题。
2. **问 AI 的流式只能走 HTTP API，别回头用 `opencode run`**：run 在非 tty（含 pty）下会攒完
   整段再吐，管道、`tee`、`script(1)` 全都试过，没用。现在 `ux-ask-ai.sh` 起临时
   `opencode serve` + `POST /api/session/:id/prompt`，读 `/api/event` 的 `session.text.delta`
   逐字打印（实测 0.5s 采样 229→520→910→1324→1701 字节）。
   两个坑记一下：① `.files` 最后一行没有换行时，`while read` 到 EOF 返回非 0，循环体一次都不
   执行（要写成 `while IFS= read -r f || [ -n "$f" ]`）；② 收尾事件名是
   `session.execution.succeeded` / `session.text.ended`，`session.idle` 不一定来，只等 idle 会挂死。
3. **`opencode serve --service` 是常驻后台服务**，每次 `问 AI` 另起一个临时端口（42000+$$%1000），
   用完按端口 `pkill`。残留多个 `serve --port 4xxx` 就是上次没清干净，直接 kill 掉即可。
4. **Debian proot 容器**：App 里已无容器功能（v26 删除），用户自己用脚本装。
   历史上「App 内 Debian 跑不起来」的结论反复过，最终定性见 5.1；**v36 为装青龙又试了一次，
   用 Termux 仓库的 proot 仍然一 fork 就死锁，结论见 5.5 —— 现在一律走 Termux 原生**。
5. **apt 源别用清华**：`mirrors.tuna.tsinghua.edu.cn/termux/apt/termux-main` 会返回
   `File has unexpected size (InRelease 与 Packages 不一致)` —— 镜像同步延迟，apt 直接罢工，
   表现是 `Package 'python' has no installation candidate`。换中科大
   （`mirrors.ustc.edu.cn/termux/apt/termux-main`）立刻好。另外 `sources.list.d/` 里
   `hope2333.list` 与 `hope2333-bootstrap.list` 内容重复，会刷 warning，删掉后者。
6. **MIUI 重装 APK 会解绑无障碍服务**：`settings get secure enabled_accessibility_services` 变 `null`，
   自动点击器 / 跳广告会静默失效，必须走系统 UI 重新打开（或 `vnc-lab/regrant-a11y.sh`）。
   **`am force-stop com.termux` 同样会解绑**（服务在本进程里），测完别直接用 force-stop 清状态，
   要么改用 `regrant-a11y.sh`，要么做完再授权一次。

### 0.5 可能接续的需求（用户提过 / 文档留白处）

- 抽屉里继续加卡片：`UxAutomationDrawer.tile()` + 主题辅助方法现成，照 OpenCode / 青龙卡片抄
  （青龙那套「异步探活 + 三态标题」可直接复用，见 4.10）。
- 问 AI 上一轮已经把「真流式 + 多轮 + 带附件」做完（12-03）；还能往下加的：把回答重定向到
  文件 / 追问快捷键 / 记住每个会话的模型选择。
- 条件动作（见 5.2）、智能录制（5.3）、脚本签到（5.4）都实现过又被删，用户目前都不要，别自作主张恢复。

---

## 1. 目录结构

```
./
├── AGENTS.md                 本规范（先读第 0 节）
├── CONVERSATION-HISTORY.md   对话时间线（v1→v36 + 青龙排错）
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
    └── termux-uxsvc-signed.apk   ★ 最终产物（46.9M）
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

**失败态显示**（bore.pub 单点经常挂，见 §5.6）：`BoreTunnel.isFailed()` 一旦置位，
状态行显示红色 `⚠ 连接失败 · 连不上 bore.pub（159.223.110.159:7835），免费节点可能已失效`，
不再降级成灰色的「未运行」。要点三条：
- 重试期间**保持开关 ON**（判 `isWanted()`，不判进程存活），否则进程每 3s 秒退会让开关和文案抖动；
- 失败 toast 每次故障只弹一次（`tunToastShown`），别让 1.2s ticker 刷屏；
- 重试走 `startInternal()`（不动 `wanted`），避免和 `stop()` 竞争把用户刚关掉的隧道又拉起来。

### 4.3 文件页

`UxFilesView`（列表）+ `webui/index.html`（内置浏览器页）+ `UxFileProvider`。
CSV/文本预览、压缩包等都在 Java 侧判断，别把逻辑塞进 HTML。

**跨根目录复制/移动（2026-12-06 补）**：长按文件 →「复制」或「移动」→ 切到另一个根
（主目录 / 内部存储）→ 进目标文件夹 → 点面包屑栏的黑色「粘贴」胶囊。
剪贴板只在内存里（`clipSource` / `clipMove`），跨 root 不持久化。
`handleMenu` 按**菜单文案**分发而不是按 index —— 菜单项是按文件/文本/文件夹条件增删的，
index 映射每次插项都会错位。同名不覆盖，`uniqueName()` 自动加 ` (2)`。
移动先 `renameTo`，跨文件系统失败时退化为「递归复制 + 删原文件」；
删除失败会提示「已复制，但原文件无法删除」。
复制/删原文件都在后台线程跑，用 `ProgressDialog` 挡住交互，完成后回主线程 `load()`。
**已真机验证（2026-12-06）**：主目录 → 内部存储 复制、内部存储 → 主目录 移动、
同名自动改名 ` (2)`，三项全部通过，测试文件已清理。

**多选（2026-12-06 补）**：页头「…」→「多选」，或长按某项 →「多选」（会顺带选中该项）。
进入后面包屑栏换成「已选 N 项 + 全选/复制/移动/删除/退出」操作栏，每行左侧
`○/●` 标记，点行即切换选中。选中路径存 `selectedPaths`（canonical path），
过滤和刷新后不会丢。复制/移动把选中项塞进同一个 `clipSources`，仍走面包屑栏的「粘贴」；
`topLevelSources()` 会去掉「父目录+其子项」中的子项，避免粘两遍。删除走后台线程。
已真机验证：选 2 项跨根目录复制、选 2 项跨根目录移动（含同名改名）、全选、退出、多选删除。

注意：`am start -n com.termux/com.termux.app.TermuxActivity` 打开的是**深色终端页**；
五页 shell 要启 `com.termux/com.termux.app.ux.UxShellActivity`（launchMode=singleTask，
已在前台时 intent 会直接递给现有实例）。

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
- **滑动录制（2026-12-13 重做轨迹）**：录制层在 `ACTION_UP` 才判定（按下不立即记），位移 > 24dp
  记为 `Point.TYPE_SWIPE`。**除 `ex/ey/dur` 外，现在还会采集密集轨迹**：`ACTION_MOVE` 把每个
  `MotionEvent` 采样点（含 `getHistoricalX/Y` 历史点，2px 内抖动丢弃，上限 240 点）按 pointerId
  存进 `Point.trail`（扁平 int[] 屏幕坐标）；多指存 `multiTrail`（每指一条）。抬手判定仍必须 ——
  按下就记会把每次滑动变成一次误点。
- **滑动回放（2026-12-13 重做）**：有 `trail` 时用 `buildSmoothPath()` 走 **midpoint-quadratic**
  （`quadTo`：每采样点作控制点、端点为下一段中点）重建平滑曲线，不再是一条直线；多指用多条
  `StrokeDescription` 同 startTime 同时下发。`hasTrail()` 为假（老脚本）退回 `straightPath()` 两点直线，
  **完全兼容旧录制**。
- **回放节奏（2026-12-13 修正）**：调度改用 `dispatchGesture` 的 `GestureResultCallback.onCompleted`
  驱动下一步（旧版固定 `postDelayed(d)` 从手势*开始*计时，把手势时长吞掉→越跑越慢/重叠）。
  手势完成后再等 `nextWaitMs() = max(MIN_GAP, d - dur)`，结束间隔≈录制的 `d`。
- 数据模型 `Point` 新增 `trail`/`multiTrail`（可空，JSON 仅在非空时写 `"trail"`/`"mt"`，老脚本字节不变）。
  构建校验加了 appendSample/getHistoricalX/hasTrail/buildSmoothPath/quadTo/onCompleted/trail 字段等。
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

### 4.6.0 底部导航：5 主 tab + 更多页（2026-12-14）

- 原来 7 个 tab（首页/文件/远程/服务/工具/设置/浏览）平铺 58dp 底栏太挤。改成 **5 主 tab + 1 更多入口**：
  底栏 = 首页/文件/远程/服务/浏览/更多（6 个位置），点「更多」切到真实页面 `UxMorePage`（mPages index 7），
  页内卡片列表展示「工具」(switchTo 4)、「设置」(switchTo 5)。
- **tab↔page 映射在 `UxTabNav`**（ai-src→classes17）：`TAB_TO_PAGE={0,1,2,3,6,7}`；`pageToTab` 反向
  （工具4/设置5 归到 MORE_INDEX 让「更多」按钮保持高亮）；`onTabClick(act,tab)` 统一点击入口。
- smali 改动点（UxShellActivity，classes9）：
  - `bindTabs`：数组 7→6，findViewById 列表换为 home/files/vnc/services/browse/more。
  - `lambda$bindTabs$0`：改调 `UxTabNav.onTabClick`（不再直接 showPage(index)）。
  - `showPage` 高亮循环：`.locals 7→8`，新增 v7=pageToTab(p1)，`if-ne v3,p1` → `if-ne v3,v7`。
  - mPages 数组 7→8，末尾 `new UxMorePage`。
- 资源：strings.xml `ux_tab_more`「更多」；public.xml id `ux_tab_more/icon/label`(0x7f080260~262)、
  string `ux_tab_more`(0x7f1101ef)；布局删 tools/settings tab、加 more（复用 `ux_ic_more`）。
- **坑**：脚本重写 smali 方法体必须保留结尾的 return-void（漏了会 VerifyError「walk off end of code area」）；
  UxTabNav 旧匿名类 UxTabNav$1 会残留，build-svc.sh 清理逻辑已覆盖 UxTabNav$*/UxMorePage$*。

### 4.6.1 浏览页：内嵌极简浏览器（GeckoView 内核，2026-12-13）

- `UxBrowserPage extends UxBasePage`（ai-src → classes17），Via 风格极简。**顶栏是单行**：
  `[←] [→] [ 地址胶囊(flex=1) ] [⟳] [⋮]` —— 导航箭头在左、固定 40dp，地址栏吃掉全部剩余宽度，
  所以任何屏宽下按钮都不被挤压；弱化操作（主页/用系统浏览器打开/复制网址）收进 **⋮ PopupMenu**。
  刷新图标**加载中变 ✕（停止）**、加载完变回 ⟳（`setReloadIcon`/`pageLoading`）。
  图标用 `barIcon()`（40dp 触控 + `rippleCircle()` 圆形涟漪反馈），不可用时 `alpha=0.35` 置灰。
  主页 `https://www.bing.com/`（2026-12-13 从 github 改必应）。

- **内核 = GeckoView 162（Mozilla），不是系统 WebView**（2026-12-13 决策）。原因：本机系统 WebView
  卡死在 Chrome 97（MIUI 固件预装、无法升），GitHub 等现代 React SPA 渲染成裸 HTML。内置 GeckoView
  后 GitHub 首页、Bing 等现代站**完整渲染**。代价：APK 44M→134M（libxul.so 156M + omni.ja 15M）。
  - 集成位置：`smali_classes18` = GeckoView 1764 类（org/mozilla/geckoview 等）；
    `smali_classes19` = 它的传递依赖（snakeyaml / androidx.media3 / gms-fido，共 2587 类）；
    `lib/arm64-v8a/*.so` 16 个；`assets/omni.ja`；manifest 合并了 89 个 GeckoChildProcessServices +
    `zygotePreloadName`。
  - `ai-libs/geckoview.jar` 是**编译期 classpath**（javac + d8 `--classpath`），不打进业务 dex。
  - `GeckoRuntime` 进程级单例 `sRuntime`，每个浏览器页一个 `GeckoSession`。
  - **两个必踩的坑（真机 SIGSEGV 定位出来的）**：
    1. **表单页必崩**：GMS 缺失的 ROM 上，Gecko 的 `GeckoViewAutoFillChild.sys.mjs` 在含 `<form>`
       的页面（github.com/login）向 Java 发 `Autocomplete:Fetch:Login`，无 listener 则 Gecko 线程
       `Fatal signal 11 addr 0x0`。修法三件套：`setImportantForAutofill(NO_EXCLUDE_DESCENDANTS)`
       + `loginAutofillEnabled(false)` + `arguments("-setPref","dom.forms.autocomplete.formautofill=false",...)`。
    2. **提交后要 clearFocus**：`submitAddress()` 里不清焦点，下次点地址栏判定为"已在编辑"、
       新输入拼到旧 URL 后（`gbing.comithub.com/login`）。
- **返回键**：`onBackPressed()` 先 `session.goBack()`，退到底才 `return false` 让壳切标签。
- **书签（2026-12-13）**：⋮ 菜单里「添加书签/移除书签」+「书签」。持久化用
  `activity.getSharedPreferences("ux_browser_bookmarks")`，每条存 `标题\tURL` 用 `\n` 连接。
  `currentTitle` 由 `onTitleChange` 维护，作书签标题。列表用 `android.app.AlertDialog` 的
  `setItems`（点条目跳转）+ Neutral「清空」。**不能用 androidx.appcompat**（不在编译 classpath）。
- **地址栏选择/编辑交互**：
  - 首次点入（无焦点）→ 清空（`setText("")`），输入即新地址；已在编辑再点 → 定位光标可逐字改。
  - 判定"首次聚焦"：`ACTION_DOWN` 记录 `address.hasFocus()` 到 `addressHadFocusOnDown`。
  - EditText 不派发 `View.onClick`，选择/清空逻辑必须写在 `setOnTouchListener`。

### 4.6.2 设置页 Hosts 管理（2026-12-13）

- 设置页「高级」分区加 **Hosts 管理** 卡片（`ux_page_settings.xml` 的 `ux_hosts_card`，
  id `0x7f08025f`），点击由 `UxSettingsPage.onCreate` 末尾 `UxHostsEntry.install(Activity,View)` 绑定
  （手改 smali，照抄 UxEnvRebuildHelper.install 的调用模式）。
- `UxHostsEntry`（ai-src → classes17）：
  - **自动获取**：默认源 `https://raw.hellogithub.com/hosts`，后台线程 HttpURLConnection 拉取，
    `parseHostsLine` 解析 `IP domain` 行（校验 IPv4/IPv6 + 域名），去重、统计新增/更新，
    `previewMerge` 弹预览确认后才 `applyAndWrite`。
  - **手动**：`promptEdit` 增改条目（域名+IP 两个 EditText，格式校验）。
  - **写入**：`applyAndWrite` 只写 `files/usr/etc/hosts`（Termux 私有 prefix，proot 内生效），
    用 `# >>> ux-hosts begin` / `# <<< ux-hosts end` 标记块管理，**块外已有行原样保留不覆盖**。
    诚实标注"proot 内生效，不涉及系统与其他 App"。无 root，系统 /etc/hosts 只读写不了。
- **第 7 个 tab 的接入**（手改 smali，`UxShellActivity` 在 classes9）：`bindTabs` 里 3 个数组
  （mTabs/mTabIcons/mTabLabels）长度 `0x6`→`0x7` 并各补一组 `findViewById("ux_tab_browse"/"_icon"/"_label")`；
  页面数组 `new-array ... UxPage` `0x6`→`0x7`，index 6 插 `new UxBrowserPage(p0)`。
  **浏览标签放最后（settings 之后）**，这样原 6 页索引不变、`ux_current_page` 持久化不错位。
  tab 点击绑定是 `array-length` 循环自动走的，加长数组后新 tab 自动生效，无需改循环。
- **public.xml 固定 id**：新增 `ux_tab_browse*` id 用 `0x7f08025c~25e`、`ux_ic_browse` 用 `0x7f070115`、
  string `ux_tab_browse` 用 `0x7f1101ee`，都是各 type 段**末尾空闲 id**。绝不能在中间插，
  否则后面 id 全重排，手改 smali 里的 `R$id` 常量会集体错位。
- **地址栏 bug 教训（真机抓到）**：点地址栏后原 URL 未清空，input text 变成
  `bing.comhttps://github.com/`（插到光标后）→ `ERR_NAME_NOT_RESOLVED`。
  修法：`OnFocusChangeListener` + `OnClickListener` 里 `selectAll()`，输入即替换。
- 下载/外链：暂交系统（`DownloadListener` → `ACTION_VIEW`），App 内无下载管理。
- **内置本地代理让浏览器用上 Termux 私有 hosts（2026-12-13 已实现，别再退回 localDomains 方案）**：
  - 新增 `UxLocalProxy.java`（ai-src→classes17）：App 内监听 `127.0.0.1:18080`（仅 loopback）。
    HTTP 绝对形式转发（保留 Host 头）；HTTPS 走 CONNECT 隧道后双向 relay 原始字节（**不解密**，
    SNI/证书针对原域名）。hosts 表来自 SharedPreferences("ux_hosts").entries + files/usr/etc/hosts，
    命中用映射 IP、未命中回退系统 DNS。`UxHostsEntry.applyAndWrite` 写完调 `UxLocalProxy.reload()`
    即时生效；`UxBrowserPage.initGecko` 启动时拉代理。
  - **关键坑**：代理偏好必须用 `GeckoPreferenceController.setGeckoPrefs(List<SetGeckoPreference>)`
    带类型设置（PREF_BRANCH_USER）：network.proxy.type=1(int)、http/ssl=127.0.0.1、
    http_port/ssl_port=18080(int)、share_proxy_settings=true、no_proxies_on=""。
    **`-setPref network.proxy.type=1` 启动参数被静默忽略**（字符串给 int pref 不生效）——
    只保留 autofill-kill 两个 -setPref。真机 logcat 用 UxProxyPrefs/UxLocalProxy tag 验证。
  - 结论链：Gecko 原生 resolver 不读任何 hosts 文件；`network.dns.localDomains` 只是 mDNS 标记
    不是域名→IP 表（真机无效，已从 UxHostsEntry 删除）；VpnService 方案未采用（本地代理够用）。
  - 真机验证：全部浏览器流量进代理（CONNECT cn.bing.com/login.live.com + 门户探测），
    github.com → 57.155.223.240 [hosts]，未映射域名 [dns] 回退，Bing 首页渲染无回归。

**更新卡片 + 内置浏览器下载器（2026-12-13，v11）**：
- `UxDownloader`（ai-src→classes17）：共享下载引擎，**强制走 UxLocalProxy(127.0.0.1:18080)**
  （`openProxied` 用 java.net.Proxy → CONNECT 隧道，hosts 对下载生效；TLS 不解密）。
  静态 Task 列表 + Listener(主线程回调) + 进度(total/received/percent) + 手动跟随重定向；
  enqueue/cancel/clearFinished/installApk；下载到 cacheDir/downloads（FileProvider 覆盖）。
  **更新 API 检查也走代理**（httpGetVia 先代理失败回退直连，checkUpdate 先确保代理 start）。
- `UxUpdateCard`（implements UxDownloader.Listener）：版本号常驻行「当前 vN → 最新 vM」+
  ProgressBar+百分比/已下/总量；下载用 UxDownloader(installWhenDone=true)，下载中再点=取消；
  onAttached/Detached 注册/注销 listener。「打开网页」改为内置浏览器（requestOpenUrl+switchTo(6)）。
  **安装逻辑在 UxDownloader.installApk**，不在卡片里（build 校验相应调整）。
- `UxBrowserPage`：static sPendingUrl+requestOpenUrl(url) 供跨页交接，onShow() 消费并 loadUri；
  NavigationDelegate.onLoadRequest 拦截下载型 URL(isDownloadUrl 按扩展名) → UxDownloader.enqueue + DENY；
  ⋮ 菜单「下载管理」(showDownloads 列任务/进度/安装或打开)、「下载当前链接」(downloadCurrentLink)。
- 真机验证：检查更新日志 `CONNECT api.github.com:443 -> 20.205.243.168 [hosts]`；
  「下载当前链接」→ `CONNECT cn.bing.com:443` + `UxDownloader done download.bin (221268 bytes)`；
  下载管理面板显示「download.bin / 完成」。下载链接 v11 HEAD 200。
- 坑：真机点坐标必须 uiautomator dump 现取，滑动后坐标漂移，凭记忆点会误触「清理终端配置」等高危项。

**样式化弹窗 UxDialog + 浏览器 UA 切换 + 更新卡片布局优化（2026-12-13，v12）**：
- 新增 `UxDialog.java`（ai-src→classes17）：monochrome 弹窗工厂，替代原生 AlertDialog（原生走 MIUI 默认主题、
  与项目灰阶风格冲突）。核心 `message(act,title,msg,Opts)` 与 `list(act,title,items,subs,RowClick,neg,neutral,onNeutral)`。
  - 用 `android.app.Dialog` + 透明 window + 自定义圆角卡片（`themeColor` 读 ux* attr，自动适配深色）。
  - 主按钮 = ink 实心 + bg 反色文字；次按钮 = 白底灰描边胶囊。
  - **坑（真机崩溃）**：`list()` 里不能对同一 `card` View 调两次 `buildDialog`（会 `setContentView` 两次 →
    `child already has a parent` IllegalStateException）。用 `Dialog[] holder` 只建一次，行点击回调引用 holder[0]。
- 浏览器 UA 切换：⋮ 菜单「切到电脑版 (UA)」/「切到手机版 (UA)」（toggleUa）。
  `session.getSettings().setUserAgentMode(USER_AGENT_MODE_DESKTOP/MOBILE)` + `setViewportMode(VIEWPORT_MODE_*D)`，
  持久化到 SharedPreferences("ux_browser_settings").desktop，initGecko 时 applyUaMode() 恢复，切换后 session.reload()。
  **UA_MODE/VIEWPORT 常量是 static final int，d8 会内联成数字**，build 校验要查 `setUserAgentMode`/`setViewportMode`
  方法名，不能查常量名（否则校验失败）。
- 浏览器书签/下载管理弹窗改用 UxDialog.list（标题+副标题行+描边胶囊按钮），移除原生 AlertDialog。
  build-svc.sh 反向校验：UxBrowserPage.smali 里不得再出现 `Landroid/app/AlertDialog$Builder`。
- 更新卡片布局：标题行（左「检查更新」加粗 + 右「vN」灰胶囊徽章）、版本号行 tabular 字宽、
  状态灰字、进度条 track 色、黑底白字按钮；确认下载弹窗改用 UxDialog。
- 真机验证：书签弹窗白卡黑粗标题+灰 URL 副标题+描边按钮；下载管理空态黑底白字确定+描边取消；
  UA 菜单项点击后「切到电脑版」↔「切到手机版」正确翻转；更新卡片「检查更新」+「v11」徽章+层次清晰。

**后台崩溃修复（2026-12-14）**：退后台闪退，根因 `AbstractMethodError: DefaultLifecycleObserver.onStop`。
GeckoView 的 `GeckoRuntime$LifecycleListener`（smali_classes18）实现了 DefaultLifecycleObserver 但只写了
onCreate/onStart/onResume/onPause，**缺 onStop/onDestroy**；而 apk-i18n/smali/androidx/lifecycle 里接口把这
6 个方法全定义成 abstract（新版 lifecycle），退后台触发 onStop 就抛 AbstractMethodError。
修复：给 LifecycleListener.smali 补 onStop/onDestroy 两个空实现（打日志）。build-svc.sh 加反向校验防丢失。
**教训：GeckoView AAR 引用的 androidx 库版本必须与 APK 内 runtime 版本对齐；接口 abstract 方法缺失只在
特定生命周期事件（退后台 onStop）才暴露，前台测试不易发现。升级 GeckoView 时要核对 LifecycleListener 是否实现完整。**

**渲染限制（2026-12-13 实测，结论已修正，别再当 bug 查）**：
- 本机 **Redmi Note 8 / MIUI 12.5 / Android 11**，系统 WebView **卡死在 Chrome 97**（预装于
  `/system/product/app/WebViewGoogle/`，`Fallback logic enabled: false`，Android 11 不支持 Chrome
  作 WebView 提供商，`cmd webviewupdate set-webview-implementation com.android.chrome` 会失败）。
  无法升级 WebView，是设备固件限制。
- **重要修正（之前误判为"GitHub 全站渲染不了"）**：其实**只有 github.com 首页那个新版 React SPA
  渲染失败**（裸 HTML，CSS 加载了但 React 树没渲染）。**github.com/login、仓库页等传统 SSR 页面
  内嵌完全正常**（实测完整样式：表单/绿色按钮/布局都对）。example.com 等静态站也正常。
  所以提示条**不能按域名一刀切**。
- 提示条逻辑（`maybeWarnRenderFail`）：页面加载完后用 JS 回读判定——`styleSheets.length>=2` 且
  （header 背景非透明 **或** body 背景非透明）视为 styled，否则弹提示条；
  **只有真正渲染成裸骨架的页面才提示**，login/仓库页不提示。
- 两个逃生口：工具栏最右 **↗ 外链图标**（`ux_ic_external`）→ `openInSystemBrowser()`；命中裸骨架
  页时工具栏下方弹**常驻提示条** + 「用浏览器打开」按钮。
- **地址栏交互（血泪教训）**：EditText **不派发 View.onClick**（它自己消费触摸做光标定位），
  所以"点击清空/全选"必须用 **`setOnTouchListener` 的 ACTION_UP**，写在 `setOnClickListener` 里
  静默不触发、导致旧网址被拼接成 `github.comhttps://github.com/`。现方案：onTouch UP 时
  `setText("")` 清空，用户输入即全新地址。回填 URL 用 `!address.hasFocus()` 保护，不覆盖正在编辑。

### 4.6.3 OpenVPN 全局代理（2026-12-14，阶段 A 最小闭环）

- **入口**：更多页卡片「OpenVPN 全局代理」→ `activity.switchTo(8)`。`UxShellActivity`（smali_classes9，
  手改类）的 `mPages` 已从 8 扩到 9，新增 `UxVpnPage` 在索引 8；底栏 tab 仍是 6 个，不动。
- **链路**：`VpnService.prepare()` 授权 → `UxVpnService` 前台通知 → 子线程 `UxOvpn3Client.prepare()`
  （真引擎 `eval_config`）→ `connect()` → 引擎回调 `socket_protect(fd)` / TUN builder →
  `Builder.establish()` → `CONNECTED` 事件才置「已连接」；`stop()` / `onRevoke()` 断开。
  **绝不造假的 connected 状态**。全局流量：引擎没 push `redirect-gateway` 时，我们在
  `tun_builder_establish()` 里**强制补 `0.0.0.0/1` + `128.0.0.0/1`**（`redirect-gateway def1` 写法），
  由 VpnService 合并成 `default dev tun0 table NNNN`，实现「代理所有 App」；用 /1 双路由而不是
  0.0.0.0/0，是为了保留 `192.168.x/24` 这类更具体的局域网路由，否则 adb over Wi-Fi 会立刻断。
- **来源与许可**：预编译 `libovpn3.so`（arm64-v8a，8.5MB）与 `net.openvpn.ovpn3` 的 42 个 SWIG 类
  来自 `github.com/I-Lednev/my-openvpn` 同一次构建，**必须同源**，否则 JNI 签名不匹配会崩。
  OpenVPN 3 Core 是 `MPL-2.0 OR AGPL-3.0` 双许可；个人自用不分发不触发 AGPL 的 conveying 义务，
  一旦分发 APK 必须按 AGPL-3.0 提供对应源码与声明。
- **不支持**：外链证书文件（`ca ca.crt`）、external PKI、静态密钥、DoH/DoT DNS、加密私钥以外的
  key 密码弹窗（已支持）；导入时会给出明确错误，不假装能连。
- **凭据**：账号/密码/私钥密码仅在连接时弹窗输入，经 Intent 传给 Service，只存活于本次会话内存，
  **不写 SharedPreferences**。
- **singleTop 是硬要求**：`UxShellActivity` 原来 `launchMode="singleTask"`，**singleTask/singleInstance 的
  Activity 永远收不到 `startActivityForResult` 的结果**（Android 明文限制）。改成 `singleTop` 后
  `onActivityResult` 才会回调。改 launchMode 前先想清楚多实例/通知栏重入行为。
- **回调 hook**：`UxShellActivity`（smali_classes9）加 `onActivityResult(IILandroid/content/Intent;)V`，
  只拦 `REQ_FILE=0x5650`，**直接调静态方法** `UxVpnPage.handleFileResult(Context, Intent)`。
  不要转发给页面实例：跨 dex 遍历 `mPages` 用 `instance-of` / 类名匹配在真机上都没成功，
  而且 Activity 重建后实例可能已换。静态方法只要 Context，最稳。
  smali 改寄存器务必核对 `.locals`：`.locals N` 只有 v0..v(N-1) 是本地，vN 起是参数（p0=this），
  越界写会把 this 覆盖成字符串，表现为「打开就闪退」+ `VerifyError`。
- **文件导入**：`文件导入` 走 `ACTION_OPEN_DOCUMENT`（**不要套 createChooser**，某些 ROM 会丢 requestCode），
  调系统文件管理器选择；`handleFileResult` 用 ContentResolver 读文本、`OpenableColumns.DISPLAY_NAME`
  取名、`UxOvpnConfig.validate` 校验后存 `UxVpnProfileStore`。支持任意文档提供者（下载/网盘等）。
- **授权交互**：`VpnService.prepare()` 用 `startActivityForResult(prepare, REQ_VPN)` 让系统对话框正常停留
  （`startActivity` 启动的 `vpndialogs.ConfirmDialog` 在 MIUI 上约 40ms 就被自动 finish）；
  但**不依赖回调**：授权后提示「再点一次连接」，`prepare()` 返回 null 时直接连。
- **日志区滚动（坑）**：`logScroll.addView(logView, ...)` **必须用 `FrameLayout.LayoutParams`**
  （ScrollView 是 FrameLayout）。传 `ViewGroup.LayoutParams(-1,-2)` 会被按视口测量，50 行日志被
  压成容器高度、既看不全也滚不动。另需在 logScroll 上做 `requestDisallowInterceptTouchEvent`
  边界感知转发（到顶/到底时交还外层页面），否则外层 ScrollView 抢走手势。
- **会话与历史流量**：`UxVpnService.recordSession()` 在 stopTunnel / engineFailure / engineFinished /
  onDestroy 里调用，把本次会话（start|end|in|out|profile）写进 `UxVpnHistory` 并**把实时计数清零**
  （否则断开后页面还挂着上次的 9.0/7.6）。服务进程被 MIUI 回收重建时内存字段会丢，profile/start
  要回落到 `UxVpnState.profile()` / `UxVpnState.time()`。页面只在 ON/CONNECTING 时显示实时流量，
  历史区（累计 + 会话数 + 最近 3 条）常驻。
- **结构化配置编辑器（2026-12-14）**：配置卡片的「编辑」打开 `UxOvpnEditor`（全屏 Dialog，8 个可折叠分组：
  基本 / 服务器列表 / IP 和 DNS / 路由 / 认证和加密 / 高级 / 允许的应用 / 生成的配置），
  对齐 ics-openvpn 的设置面板。字段↔指令映射全部集中在 `UxOvpnMapper.applyFields()`（纯 Java，无
  Android 依赖），编辑器只负责取值。
- **非破坏性编辑**：`UxOvpnDoc` 保留原始行，只重写发生变化的指令，注释、`<connection>`、未映射指令
  一律原样保留。真机验证：不改任何字段保存，文件 5518 字节 /111 行**逐字节一致**；只改兼容模式时
  111→112 行，仅新增 `compat-mode 2.4.0`。
- **两个必须记住的坑**：
  1. `UxOvpnDoc.has(name)` **必须同时识别内联块**。`<tls-crypt>` 解析后 name 为 null，只查指令会让
     编辑器以为"没有 TLS 认证"，保存时把整个密钥块删掉（曾把用户真实配置的连接能力破坏）。
  2. `setBlock()` 存在时**必须就地替换**。早期实现是"删除 + 插入到第一个块前"，导致 ca/cert/key
     顺序被反转，破坏"无改动即不变"的承诺。
- **回归测试**：`bash vnc-lab/tests/run.sh` 跑 34 项纯 JVM 断言（DocTest 21 + ApplyTest 13），
  覆盖往返无损、单指令增删改、块增删、多值指令、flag 形态等，不需要设备。改编辑器逻辑先跑它。
- **应用分流（per-app）**：`UxVpnAppStore`（prefs `ux_vpn_apps`：mode all/allow/exclude + 包名集合）、
  `UxAppPicker`（列出已安装应用，点选切换）、`UxOvpn3Client.applyPerApp()` 在 establish 前调
  `addAllowedApplication` / `addDisallowedApplication`。Android 11+ 需 `QUERY_ALL_PACKAGES` 权限
  （已加 Manifest）。两个全屏 Dialog 都要加 `statusBar_height` 的 paddingTop，否则顶栏「保存/完成」
  会被状态栏或 MIUI 通知压住点不到。
- **该设备调试注意**：截图经 Vision 看是 540 宽缩放图，`input tap` 要**×2 换算成 1080 实际坐标**；
  MIUI「已连接到无线调试」通知会盖住顶部 180px 且点击会跳开发者选项；adb 在弹窗/建断隧道时
  会掉线数秒。操作要分步 + 每步 dump 校验，别连续盲点。
- **内嵌浏览器三大页面（2026-12-14 深夜，对标 Via）**：书签/下载/设置不再是弹窗列表，改成
  **全屏页面**（`UxBrowserPages` 构建 View，浏览器 `showOverlay()` 放进 rootLayout 外的
  `overlayHost` FrameLayout 覆盖层，盖住浏览器顶栏+底栏）。要点：
  1. **全屏不是 Dialog**——`new Dialog(act)` 继承 Activity 的浮动主题，`setLayout(MATCH_PARENT)`
     也压不掉，四周仍留遮罩+圆角。正确做法是浏览器页内加一个 MATCH_PARENT 的 FrameLayout 覆盖层
     （root 从 LinearLayout 改成包一层 FrameLayout），页面 View 塞进去，`View.GONE/VISIBLE` 切换。
  2. `UxBrowserPages.Host` 接口：`showPage(View)/closePage()` 由浏览器实现，页面内返回/关闭走
     `close.run()` 回调（用 AtomicBoolean 防重复关闭）。
  3. 物理返回键：`onBackPressed()` 先判 overlay 可见就 `hideOverlay()` 关页面，再走网页后退。
  4. 书签页带 tab 栏（书签/历史/离线页面）+ 搜索过滤 + 编辑态底部（全选/移动/删除/打开/完成），
     历史走独立 prefs `ux_browser_history`，书签走 `ux_browser_settings`/`items`。
  5. `UxBrowserPages` 是 Host 之外的独立类，避免 UxBrowserPage 继续膨胀。
  Via 参考：三个页面都是「顶栏返回+标题 + 内容 + 底部操作栏」全屏，书签页顶部还有 tab 栏和搜索框；
  条目=圆形图标(首字母/文件类型)+标题(单行截断)+副标题(网址/大小)。
- **内嵌浏览器按 Via 布局重做（2026-12-14 终版）**：顶栏=返回(离开浏览器)+地址栏(失焦显标题/聚焦显URL)+刷新；
  底栏=5 个纯图标「‹ › ⌂ [标签数方框] ⋯」，标签数用描边数字方框(22dp)表示，Via 同款；中间是新标签页
  (标题+搜索框+书签网格)。「更多」=底部弹出 Dialog，圆角把手 + 4×2 网格(书签/历史/下载/无痕/分享/添加书签/
  电脑模式/设置) + 底部居中原点 + 右下角收起箭头，Via 同款。多标签：`tabSessions`/`tabTitles`/`activeTab`
  列表，`newTab`/`activateTab`/`closeTab`/`showTabs`；切标签要 `geckoView.setSession(新session)` **并重挂
  `bindDelegates()`**（GeckoSession 每 session 一套 delegate，已抽成 `bindDelegates()` 复用）。
  坑：`UxDialog.list` 参数顺序是 (title,items,subs,onPick,**negativeLabel,neutralLabel**,onNeutral)，
  negative=左按钮纯关闭、neutral=右按钮带回调，容易把「新建标签」放错位置导致点了没反应。
  `target=_blank` 现在 `onNewSession` 里 `newTab(uri)` 开真标签。历史记录走 `ux_browser_history` prefs，
  无痕 `incognito` 标志跳过记录。Via 参考：顶栏是「盾牌+标题+刷新」无常驻地址栏、标题可点变输入框；
  菜单 3 页×10 项横向滑动+页码点+右下退出/收起（我们简化为单页 8 项）。图标在 drawable/ux_ic_bm_*.xml。
- **关闭浏览器（2026-12-15 v14.15）**：顶栏左侧 ← 只是离开页面回「更多」页（保留标签）；
  关闭入口只在更多面板右下角的 Via 同款电源键（`ux_ic_power.xml`，在 ▾ 收起左边，contentDescription
  关闭浏览器）；顶栏不再重复放「关闭」（v14.14 曾放顶栏文字按钮，v14.15 移除）。真正关闭：`closeBrowser()` 有真实页面/多标签时用
  `UxDialog.message` 确认「将关闭 N 个标签页并停止加载」；`closeBrowserNow()` 依次 `geckoView.releaseSession()`
  → 逐个 `GeckoSession.close()` → 清空 tab 列表/`session=null`/`sessionReady=false` → 删除
  `last_tabs`/`last_active_tab` 偏好（下次打开不恢复已关标签）→ `switchTo(MORE_PAGE)`。
  **关闭后重开**：`onShow()` 开头若 `session == null` 则 `loadRequested=false; initGecko(activity)` 重建会话
  （否则再进浏览器是空壳黑屏）。`GeckoView.setSession(null)` 会 NPE（内部对参数 setOwner），必须用
  `releaseSession()`。真机验证：确认框关闭 2 标签→回更多页→重进为 1 个新标签并加载必应；
  面板电源键确认关闭；取消不关闭；prefs 无残留 last_tabs。
- **内嵌浏览器（UxBrowserPage，GeckoView）**：底部 tab 已从 6 个减到 5 个，「浏览」收进「更多」页
  第一张卡片（`switchTo(6)`）。**删 tab 不要动 smali**：把 `activity_ux_shell.xml` 里
  `ux_tab_browse` 设成 `android:visibility="gone"` 即可，`UxTabNav.TAB_TO_PAGE` 的 6 项映射保持不变。
  浏览器页要全屏：`onShow()` 把 `ux_bottom_bar` 连同它上面那条 1dp 分割线一起 `GONE`（页面容器是
  weight=1，会自动铺满），`onHide()` 恢复。
  结构：顶栏（后退/前进/地址栏/刷新）+ 原生新标签页（大字标题 + 搜索框 + 书签网格）+ 底栏四操作
  （主页/书签/下载/菜单）。地址栏**失焦显示页面标题、聚焦显示真实 URL**（`refreshAddressDisplay()`）。
  溢出菜单不再用系统 `PopupMenu`（MIUI 下不跟随配色），改成自绘 `PopupWindow` 卡片；菜单挂在底栏
  按钮上时 `showAsDropDown` 的负偏移会被钳制，必须自己 `getLocationOnScreen` 算坐标再 `showAtLocation`。
  `target=_blank` 之前完全没处理（点了没反应），已在 `onNewSession` 里回落到当前标签加载。
  这版 GeckoView 的 `GeckoSessionSettings` **没有配色 API**（只有 UA/JS/viewport），所以网页内容
  无法跟随深色，只有应用自己的 chrome 跟随。
- **深色模式（2026-12-14 打通）**：链路是 偏好(`follow_system_dark`/`force_dark`)
  → `UxDarkModeHelper.nightMode()` → `AppCompatDelegate.setDefaultNightMode()` **+** `UxTokens.applyNight()`。
  `UxShellActivity.onCreate` 第一行就调 `applyNightModePreference`，早于任何 View 创建，所以颜色一定生效。
  关键点：
  1. `UxTokens` 的颜色字段从 `final` 常量改成**可变静态字段**（编译期内联会锁死颜色，必须去掉），
     492 处调用点无需改动。
  2. XML 侧靠 `values-night/`：`styles.xml` 里 `Theme.TermuxShell` 已覆盖为深色，
     `colors.xml` 的 `ux_*_dark` 原来被填成了浅色副本，已改成真深色；`values-night/colors.xml`
     的 `ux_accent` 也要改成亮色，否则深底上的主按钮/焦点框会消失。
  3. 自定义 drawable（如开关的 `ux_switch_track/thumb`）**必须用主题属性**（`?uxText` / `?uxDivider` /
     `?uxBg`），写死 hex 会导致深色下轨道贴在深卡片上看不见。
  4. manifest 给 UxShellActivity 声明了 `uiMode` 的 configChanges，所以 `setDefaultNightMode` **不会**
     自动重建，切完必须显式 `recreate()`（`UxDarkModeHelper.apply()` 已封装）。
  5. 跟随系统时由 `mLastUiModeDark` 比较后 recreate，已内置。
  **未适配**：`UxClickOverlay` / 悬浮控制面板仍为浅色硬编码（独立浮层，可接受；如需统一再改）。
- **设置页 UI 在 XML 里，不在 smali**：`UxSettingsPage`（smali_classes9）只做
  `inflate(R.layout.ux_page_settings)` + `findViewById` 绑定 + 偏好读写；改版式直接改
  `apk-i18n/res/layout/ux_page_settings.xml`，**不要试图重建那 752 行 smali**。
  「外观」那张卡的 Switch 会被 `UxDarkModeHelper.install()` 换成「浅色」pill（深色已固定）。
- **系统 Switch 必须自定义 thumb/track**：MIUI 会把 `android.widget.Switch` 强制重绘成绿色
  Material 胶囊，改主题 `colorControlActivated` 也压不住。解法是给它
  `android:thumb="@drawable/ux_switch_thumb"` + `android:track="@drawable/ux_switch_track"`
  （黑/灰胶囊 + 白圆点），这样才和单色风格统一。
- **新增 res 资源要给固定 ID**：apktool 重建时新增的 drawable/color 必须写进
  `res/values/public.xml` 分配一个没被占用的 id（当时用了 `0x7f070118/0x7f070119`），
  否则自动分配的 ID 可能与既有资源冲突。
- **二级页必须带返回按钮**：从「更多」进入的页面（工具/设置/OpenVpn Core）标题行左侧统一放
  `ux_ic_back` 的 40dp 圆形按钮（`UxTokens.pill(activity,false)` 底、contentDescription「返回」），
  点击 `activity.switchTo(UxTabNav.MORE_PAGE)`；同时保留 `onBackPressed()` 走同一路径。
  新建二级页时两处都要加，否则只能靠系统返回键。
- **OpenVpn Core 页版式（2026-12-14 二次重做）**：整页只有 **2 张卡**，不再是「卡片汤」——
  ① 状态 hero 直接铺在页面上（30sp 状态字 + 小圆点，副说明 12sp 缩进 20dp 对齐，连接时下方两列等宽
  等宽流量 ↑/↓ 19sp tabular）；② 主按钮 54dp 全宽，**连接=实心黑、断开=描边**（`UxTokens.outline`），
  状态一眼可辨；③ 配置卡内是分组列表：行内「圆点 + 名称 16sp + `host:port · 协议 · tun` + 删除」，
  行间 1px `BORDER` 分割线左右缩进 16dp，行点击=编辑，底部一行「粘贴导入 / 文件导入」；④ 日志与历史
  合成一张卡、各占一行折叠（右侧摘要 + `›`/`⌄` 箭头，`logSection`/`historySection` 默认 GONE），
  日志默认收起后页面清爽很多。
  排版原则：靠字号/字重/留白建立层次，不加渐变、阴影、彩色图标；分割线用 0.6dp，圆角沿用 16dp。
- **刷新不能重建视图**：`refreshState()` 每秒跑一次，早期版本每 tick 都 `removeAllViews()` 重建列表，
  整页 relayout 导致点击的 DOWN/UP 落在不同布局上、**按钮点不动**。现在先算状态签名
  （state/message/profile/traffic/log 长度/authored/配置名），没变就直接 return。
- **构建**：`ai-src/net/openvpn/ovpn3/*.java` 与业务类一起 javac/d8，smali 落到 `classes17/net/openvpn/ovpn3/`，
  每次构建先清空该目录防残留；`build-svc.sh` 有 so / JNI / 权限 / service / 页面注册校验。
- **状态**：**已真机跑通完整闭环**（2026-12-14，Redmi Note 8 / MIUI，真实配置 8.217.193.93:1094 TCP）：
  更多页卡片 → 系统文件选择器导入 `04已使用.ovpn` → 配置区显示并设为已选 → 连接 → 引擎
  `OpenVPN core 3.12_git` 起来、`socket_protect -> true`、`TUN local=10.8.0.6/24`、`EVENT CONNECTED`
  → 状态「已连接 · 全局代理」、流量计数增长、`default dev tun0 table NNNN` 全路由
  → 隧道网关 `ping 10.8.0.1` 0% 丢包 → 断开后 `state=off`、tun0 消失。
  **注意**：此机无线调试 ADB 在系统对话框切换、VPN 建立/断开瞬间会掉线几秒，验证要单命令批量操作 + 重连重试。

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

`UxAskAi`（12-03 版，真流式 + 多轮 + 附件）流程：
1. 弹 `AlertDialog`（外面套 `ScrollView`，字段多了不挤）：`EditText` 预填上次提问
   （`SharedPreferences: ux_ask_ai`）+ 选中摘录 + **「接着上次对话（多轮）」勾选框**（默认跟随上次，
   `KEY_CONTINUE`）+ **附件路径栏**（每行一个，支持 `/sdcard/...`）+ 4 个快捷话术
   （解释/找问题/优化/翻译，点一下替换输入框）；
2. 点「发送」→ 写 `$HOME/.ux-ask-ai.in`（选中内容）、`.q`（提问）、`.files`（附件清单，一行一个）、
   `.cont`（1=续聊 0=新会话），再把 **APK assets 里的 `ux-ask-ai.sh`** 释放成 `.ux-ask-ai.sh`；
3. 终端只敲一条 `sh ~/.ux-ask-ai.sh`。

客户端脚本（`vnc-lab/apk-i18n/assets/ux-ask-ai.sh`，**改脚本不用重编 Java**）：
- 提问做 JSON 转义写进 `{"text":...}`；附件拼成 `"files":[{"uri":"file://<abs>"}]`，
  选中内容永远算第一个附件 —— 引号/换行/`$` 都不用转义，也不撞命令行长度上限；
- 每次起 **临时** `opencode serve --port $((42000+$$%1000))`（`--standalone` 那套缓存问题同理，
  必须独立进程才读到最新 agent 配置），从日志里抓 `server listening on` / `server password`；
- 会话：`.cont=1` 且 `.sid` 存在就复用上次 `sessionID`（多轮上下文由服务端保存，实测换进程也在），
  否则 `POST /api/session {"agent":"ask"}` 建新的并写回 `.sid`；
- **真流式**：先 `curl -N /api/event > fifo`，再用 `awk` 逐行捞 `session.text.delta` 里的 `delta`
  字段，`printf` + `fflush()`，见到 `session.execution.succeeded` / `session.text.ended` 退出；
- 结束时按端口 `pkill -f "opencode serve --port $PORT"`，清掉 fifo/临时文件，回到原来的 `$`。

`ask` agent 来自 `~/.config/opencode/opencode.json`（`tools` 全关 + `prompt` 约束只依据附加材料与
本会话之前的对话）。默认 `build` agent 会自己 grep/ls 目录刷一屏工具输出、慢几十秒。
该文件只在**不存在**（或还是实验版 `"*": false`）时由 App 写入，**不覆盖用户自己的配置**。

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

### 5.0 查快递（12-03 14:45 整体移除）

用户决定不保留，`UxParcelStore/Query/Page.java`、工具页「生活」分组入口、`build-svc.sh` 全部校验项
一并删除，`apk-i18n/smali_classes17/.../UxParcel*.smali`（21 个）也手清——**构建脚本只 `cp -f` 不删旧
smali，删 Java 后必须手动删对应 smali，否则仍会打进 APK**。

留在这里的结论（**别再重跑，全实测过**）：

- **没有任何免 key 通道能查京东**。京东要登录态：`api.jdl.com/waybillQuery/needVerify` 未登录回
  `{"code":1,"msg":"no pin","obj":true}`、`/waybillQuery/trackWaybill` 要 LOP 网关签名（142/1349）、
  官网查询页直接 302 到 `passport.jd.com`。顺丰/申通/极兔/EMS 官网都要验证码。
- **快递100 免费 `/query` 永久禁用**：不只回 `F00` 占位轨迹，还会对**不存在的单号**返回别人的完整轨迹
  （`JDVB99999999999` → 「预计明日到达天津市」，`nu` 却回显查询号），多节点负载均衡重试就能抽到。
- **17TRACK 网页接口**（`t.17track.net/track/restapi`）一律 `{"code":-14}`，风控是 WASM 设备指纹 + 点选
  验证码，Java 复刻不了；官方 `api.17track.net/track/v2.2`（`17token`，免费 100 单/月）是唯一低门槛正路。
- **百度搜索卡片**接口是 `alayn.baidu.com/express/appdetail/{pc_express|wise_express}?…&nu=<单号>`
  （token 从搜索结果页 HTML 取，参数名必须 `nu`），圆通能给 4 条（官网只有 2 条），但只覆盖 `isPartner`
  签约快递（京东没有卡片），且**按真实 IP 反爬**：查 3–4 次即 302 到百度安全验证，封禁持续 >8 分钟，
  伪造 XFF 无效。封禁是 IP 级，接入会连累用户自己用百度 → 不能做自动刷新源。
- **GitHub 同类项目全要 key**（`thisliu/kuaidi`→`finecho/logistics`、`sfyc23/EverydayWechat`、
  `iqiqiya/iqiqiya-API`、`minosss/express-plus`、`justmd5/express`），没有免 key 抓网页的项目。
- 唯一稳定可用的只有**圆通 `gwWaybillInfoList`** 与 **中通 `getHistoryTraceForPC`** 两个官网接口
  （都免验证码，圆通只回最近 2 节点）——真要做回来从这里起步，别再试搜索/聚合站。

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

### 5.6 内网穿透免费通道现状（12-03 15:00 实测，方案未换）

用户报「服务页内网穿透开不起来，提示 could not connect to 159…」。实测结论：

- `bore.pub` 的 A 记录就是 **159.223.110.159**，22/80/443/7835 **全端口超时** → 整台主机不可达
  （IP 级封锁或下线），不是 bore 进程问题，也不是手机网络问题；
- 手机侧 `curl https://api.trycloudflare.com/tunnel` 返回 **200、DNS 25ms**，出口正常；
- 同批对照：`api.trycloudflare.com:443` ✅、`a.pinggy.io:443` ✅、`localhost.run:22` ✅、
  `hk3.afrp.net:7000` ✅、`frp.freefrp.net:7000` ❌。

**换 Cloudflare 快速隧道的拦路虎**：cloudflared / frpc 都是 Go 静态二进制，Go 的纯 Go 解析器
只认 `/etc/resolv.conf`，而 Android **没有这个文件**（`/etc`、`/system/etc` 均无，`net.dns1` 也已废弃），
于是 fallback 到 `[::1]:53` 直接 `connection refused`。绕法只有 proot 绑一份假 resolv.conf
（实测 `proot -b rc.conf:/etc/resolv.conf` 可读通），但 proot 下跑 Go 二进制是否稳定未验证完，
用户 12-03 决定**不换方案**，只把失败提示做明显（见 §4.2）。

以后若再想加零配置通道，先解决 Go 二进制的 DNS 问题，否则 frp 引擎在 Android 上同样是死路。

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

**体积卫生（2026-12-06 加）**：`trap cleanup EXIT` 只在正常退出时清 `build-XXXXXX`，
被 `kill -9` / 工具超时强杀时会留下 51M/个 的残留。`build-svc.sh` 现在开机前会
`find ... -mmin +360` 扫掉 6 小时前的残留；如果工作区又鼓起来，先看这三处：
`tmp/build/build-*`、`tmp/verify*`（apktool 全量反编译校对副本）、`tmp/screenshots`（每张 200K～2M）。
另外 `android-sdk/ndk`（2.4G）和 `android-sdk/cmdline-tools`（295M）**构建链完全不用**，
`termux-app/app/build`（774M）是上游 gradle 产物，三者合计 3.5G，是纯占位。

**2026-12-06 已按上述结论清空**：`android-sdk/ndk/`、`android-sdk/cmdline-tools/`、
`android-sdk/cmdline-tools.zip`、`termux-app/app/build/` 全删（3.36G），
工作区从 7.1G 降到 1.5G。构建链只依赖 `android-sdk/{build-tools,platforms,platform-tools}` +
`jdk/` + `termux-app/app/testkey_untrusted.jks`，删后 `bash build-svc.sh --no-install` 已验证通过。
**不要为了「补全 SDK」再下载 NDK / cmdline-tools**；真要重新下载，sdkmanager 也没了，只能手动取。

**每个阶段结束必须更新四处**（缺一不可）：

1. `AGENTS.md` — 第 0 节状态 + 对应功能小节 + 新踩的坑；
2. `CONVERSATION-HISTORY.md` — 追加时间线（日期 → 用户原话 → 根因 → 改动 → 验证 → 遗留）；
3. `.workbuddy/memory/YYYY-MM-DD.md` — 当日工作日志（append-only）。
4. `LESSONS.md` — 新踩的坑按「现象 → 根因 → 防范」追加（2026-12-13 新增，环境/发布/UI 各类必读）。

### 6.1 改动即发布（2026-12-13 用户定的硬性流程）

> **每次代码改动完成并验证后，必须发布新版本到 GitHub Release**，不能只本地构建就结束。

流程（脚本路径 `vnc-lab/build-svc.sh`）：

```bash
cd /home/yi/WorkBuddy/2026-11-26-15-36-06/vnc-lab
bash build-svc.sh --release            # 版本号自动 = 当前小版本 +0.01（rc0.118-v13.01 → v13.02），构建+签名+发布一条龙
bash build-svc.sh --release 13.05 --no-install   # 手动指定小版本（简写 13.05 或完整 rc0.118-v13.05）/ 构建发布但不装本机
bash build-svc.sh                      # 只构建+安装，不发布（日常改 bug 调试用）
```

- 发布仓库：`y313191/termux-to-go`；所有 gh 命令带 `HOME=/home/yi`（见 LESSONS.md 1.3）。
- **版本号格式**（2026-12-14 改版）：`rc0.118-v{M}.{MM}`。`--release` 不带参数 = 小版本 +0.01 自增；
  `--release 13.05` / `--release rc0.118-v13.05` = 手动指定。脚本会自动回写 `UxUpdateVersion.java`
  的 `LOCAL_VERSION`（String 常量，有 BEGIN/END 标记，**别手动改格式**），tag 与代码版本一致。
- 发布后**必须验证**（见 LESSONS.md 2.2）：`gh release view <tag>` 看附件 →
  `api.github.com/.../releases/latest` 返回 `tag_name=<tag>` → 下载链接 HEAD 200。
- 幂等提示：`--release N` 若 N 等于当前内嵌版本会打印"改写版本常量失败"，
  先 `gh release list` 核实真实状态，别重复发（见 LESSONS.md 2.1）。
- 用户习惯自己决定 commit/tag；**发布不等于提交 git**——Release 走 gh API，与 git commit 无关。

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
