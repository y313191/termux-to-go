# 签到框架（手机本地）

和青龙同类的东西，只是没有 Web UI：**定时 + 脚本 + 日志 + 失败通知**，全部跑在 Termux 里，
不依赖 Docker、不吃云端。目录 `~/.signin`。

界面的位置：App → 工具 → **自动签到**。那里面能看状态/跑一次/停用任务/改定时/看日志/编辑脚本，
等价于下面这些命令，只是不用开终端。命令行仍然完整可用（cron 走的就是命令行这条路）。

```
~/.signin/
├── boot.sh            # App 启动时调用：拉起 crond + 补跑今天漏掉的
├── setup.sh           # 一次性配置（目录/权限/crontab/crond）
├── run.py             # 调度器：跑 tasks/ 下所有任务，记日志、存状态、失败通知
├── lib.py             # 公共库：读账号、带重试的请求、JSON 解析
├── accounts/          # cookie / header，权限 600（不进 git）
├── tasks/             # 一个任务一个 .py，_ 开头的跳过
├── logs/              # 按天分文件；cron.log / boot.log 是调度输出
└── state.json         # 每个任务最近一次结果
```

## 界面（工具 → 自动签到）

| 想干什么 | 界面上怎么点 | 等价的命令 |
|---|---|---|
| 看跑没跑、成没成 | 顶部状态卡 + 任务卡（红/绿点） | `python3 run.py --list` |
| 立刻跑一遍 | 状态卡右侧「立即运行」 | `python3 run.py` |
| 只跑一个 | 任务卡上的「▶ 运行」 | `python3 run.py <名字>` |
| 今天先别跑它 | 任务卡「⋯」→ 停用 | 把 `tasks/x.py` 改名 `x.py.off` |
| 改时间 | 「设置 → 定时时间」 | `bash setup.sh "30 7 * * *"` |
| 看日志 | 「日志 → 查看全部」 | `tail -f logs/$(date +%F).log` |
| 新建/改脚本 | 「＋ 新建任务」/「⋯ → 编辑脚本」 | `cp tasks/_template.py tasks/x.py && vim` |

`~/.signin` 被删掉时，界面会显示「安装签到框架」，点一下就从 APK 内置的文件恢复
（`accounts/`、`logs/`、已有的 `tasks/*.py` 都不会被覆盖）。

## 已经跑通的链路

```
Termux crond（每天 08:10）
      ↓
run.py ──逐个 subprocess──→ tasks/*.py ──HTTP──→ 站点接口
      ↓
logs/2026-12-01.log + state.json
      ↓（有失败才发）
termux-notification（装了 Termux:API 才有，否则只留日志）
```

另外两条兜底，解决「手机重启 / 后台被杀 / 忘了开 App」：

- **App 启动** → `UxSigninBoot` 跑一次 `boot.sh` → crond 不在就拉起 → `run.py --catchup`
  检查今天还没成功的任务并补跑。
- **cron 正常那一轮**照常跑，`--catchup` 因为已有记录会直接跳过，不会重复签。

## 加一个任务

1. **抓包**拿到接口（见下一节），记下：方法、URL、请求体、必需的 header、登录态。
2. **存登录态**：新建 `accounts/<名字>.json`

   ```json
   {"cookie": "sid=xxx; token=yyy", "headers": {"Referer": "https://app.example.com/"}}
   ```

   `chmod 600`（`setup.sh` 会自动做）。
3. **写脚本**：复制 `tasks/_template.py` 成 `tasks/<名字>.py`，改 URL / 参数 / 成功判定。
4. **跑一次**：`cd ~/.signin && python3 run.py <名字>`，看输出是不是 `OK: ...`。

成功/失败的约定只有一条：打印 `OK: 说明` 或 `FAIL: 原因`。没打印就按退出码判断。

## 怎么抓包

### 一、只读类接口（最常见，不需要 root）

很多 App 的签到接口就是普通 HTTP，登录态在 cookie 里：

1. 手机浏览器打开该站网页版，登录。
2. 电脑上装 mitmproxy（`pip install mitmproxy`），`mitmweb --listen-port 8080`。
3. 手机 WiFi 设代理 → 电脑 IP:8080，浏览器访问 `http://mitm.it` 装证书（Android 装到「用户证书」）。
4. 浏览器里点一次签到，mitmweb 里就能看到请求；右键 `Copy as cURL` 或直接抄 Cookie 头。

**限制**：Android 7+ 默认不信任用户证书，**App 内部的 HTTPS 抓不到**（浏览器可以）。所以这条路
只能覆盖「有网页版」的站点，或者 App 里内嵌 WebView 且没做证书固定的情况。

### 二、App 内部接口（要 root）

这台机器有 Magisk，root 可用：

1. Magisk 里装 **Move Certificates**（把用户证书搬进系统证书），或用 LSPosed + TrustMeAlready
   关掉目标 App 的证书固定。
2. 装 **Reqable / HttpCanary** 这类 VPN 抓包 App（无需电脑）。
3. 手机 `su` 授权给抓包 App，打开目标 App 点一次签到，导出请求。

能抓到之后，重点看三件事，决定这个接口能不能脚本化：

| 看什么 | 能重放 | 不能重放 |
|---|---|---|
| 请求头有没有 `sign` / `signature` / `x-sign` 之类 | 没有，或只是 MD5(固定串) | 有且随参数变化、算法在 so 里 |
| 有没有时间戳 / nonce 参与签名 | 没有 | 有，且服务端校验窗口很短 |
| 重放同一请求两次 | 第二次返回「已签到」而不是「签名错误」 | 直接报签名/风控错误 |

**这是最关键的判断**：大厂 App（淘宝、支付宝、美团、拼多多）基本都有 native 签名 + 设备指纹，
抓到的请求几分钟后就失效，重放必报错——这类做不了稳定的脚本，硬做只会天天修。
中小 App、企业内网系统、有网页版的站点，通常能直接重放。

### 三、不想抓包时的替代

- 有些站点有官方开放平台/API（签到类少见）。
- 桌面浏览器 F12 → Network，筛选 `sign`/`checkin`，比抓 App 简单得多。

## 常见问题

- **cookie 过期**：任务会打印 `FAIL: 登录态失效`，重新抓一次更新 `accounts/*.json` 即可。
  有些站点每次请求都会刷新 cookie，脚本里用 `lib.save_account()` 写回，别用一次性 cookie。
- **重复签到报错**：模板里已经把「已签到」当成功处理，否则每天第二次跑就红。
- **时区**：cron 用手机本地时区，`date` 确认一下。
- **省电**：`setup.sh` 会 `termux-wake-lock`；如果系统仍然杀后台，去设置里给 Termux 关掉电池优化。
- **看日志**：`tail -f ~/.signin/logs/$(date +%F).log`；调度器自己的输出在 `logs/cron.log`。
- **手动补跑**：`cd ~/.signin && python3 run.py`（全部）或 `python3 run.py 名字`。
- **改时间**：`bash setup.sh "30 7 * * *"`，或界面「定时时间」里改（会写 `~/.signin/schedule`，
  界面读的是这个文件，不是 crontab）。
