#!/data/data/com.termux/files/usr/bin/sh
# 问 AI 流式客户端（由 UxAskAi 从 APK assets 释放到 $HOME/.ux-ask-ai.sh）
#
# 为什么不用 `opencode run | tee`：run 在非交互/管道下会攒完整段回答再输出，
# 即使换成 pty 也一样（v2 的 run 内部 buffer）。这里直接起一个临时 opencode
# serve，POST /api/session/:id/prompt，再读 /api/event 的 session.text.delta，
# 每来一个增量就打印——这才是真正的逐字输出。
#
# 输入文件（都由 App 写好）：
#   .q     提问            .in    选中内容（作为附件）
#   .files 额外附件路径    .cont  1=接着上次会话，0=新会话
#   .sid   上次会话 ID（多轮用）
# 输出：stdout 直接进终端；错误/日志写临时文件，结束后清理。

D="${HOME}/.ux-ask-ai"
[ -s "$D.q" ] || printf '%s' '解释我附加的这段内容；如果是代码，说明它的作用、关键点和可能的问题。请用中文回答。' > "$D.q"

export PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
export PATH="$PREFIX/bin:$PATH"
export TMPDIR="${TMPDIR:-$PREFIX/tmp}"
mkdir -p "$TMPDIR" 2>/dev/null

# JSON 字符串转义（保留中文，换行转 \n）
json_escape() {
    awk 'BEGIN { ORS="" } {
        gsub(/\\/, "\\\\")
        gsub(/"/, "\\\"")
        gsub(/\t/, "\\t")
        gsub(/\r/, "")
        if (NR > 1) printf "\\n"
        printf "%s", $0
    }' "$1"
}

TEXT=$(json_escape "$D.q")
FILES=""
# 选中内容始终作为第一个附件
if [ -s "$D.in" ]; then
    FILES="{\"uri\":\"file://$D.in\"}"
fi
if [ -f "$D.files" ]; then
    # 注意 `|| [ -n "$f" ]`：.files 最后一行通常没有换行符，read 到 EOF 会返回非 0，
    # 少了这半句整个循环体一次都不会执行（踩过）。
    while IFS= read -r f || [ -n "$f" ]; do
        [ -n "$f" ] || continue
        case "$f" in "~/"*) f="$HOME/${f#~/}" ;; esac
        if [ ! -f "$f" ]; then
            printf '\033[33m跳过不存在的文件: %s\033[0m\n' "$f"
            continue
        fi
        # 只做最必要的 URI 编码；常见路径（ASCII、无空格）原样可用
        u=$(printf '%s' "$f" | sed -e 's/%/%25/g' -e 's/ /%20/g' -e 's/#/%23/g' -e 's/?/%3F/g')
        FILES="${FILES}${FILES:+,}{\"uri\":\"file://$u\"}"
    done < "$D.files"
fi
BODY="{\"text\":\"$TEXT\""
[ -n "$FILES" ] && BODY="$BODY,\"files\":[$FILES]"
BODY="$BODY}"

# 临时 serve：每次独立进程，保证读到最新的 agent 配置（后台 service 会缓存）。
PORT=$((42000 + $$ % 1000))
LOG="$D.serve.log"
: > "$LOG"
opencode serve --port "$PORT" >"$LOG" 2>&1 &
SPID=$!

i=0
while [ "$i" -lt 60 ]; do
    grep -q 'server password' "$LOG" 2>/dev/null && break
    kill -0 "$SPID" 2>/dev/null || break
    sleep 0.2
    i=$((i + 1))
done
URL=$(sed -n 's/^server listening on //p' "$LOG" | head -1)
PW=$(sed -n 's/^server password //p' "$LOG" | head -1)
if [ -z "$URL" ] || [ -z "$PW" ]; then
    printf '\033[31mopencode 服务启动失败\033[0m\n'
    sed -e 's/^/    /' "$LOG" 2>/dev/null | tail -n 15
    kill "$SPID" 2>/dev/null
    rm -f "$LOG"
    exit 1
fi
B=${URL%/}
AUTH="opencode:$PW"

SID=""
if [ "$(cat "$D.cont" 2>/dev/null)" = "1" ] && [ -s "$D.sid" ]; then
    SID=$(cat "$D.sid")
fi
if [ -z "$SID" ]; then
    RESP=$(curl -s -u "$AUTH" -X POST "$B/api/session" \
        -H 'content-type: application/json' -d '{"agent":"ask"}')
    SID=$(printf '%s' "$RESP" | sed -n 's/.*"id":"\(ses_[^"]*\)".*/\1/p' | head -1)
    if [ -z "$SID" ]; then
        printf '\033[31m创建 opencode 会话失败\033[0m\n'
        printf '%s\n' "$RESP" | head -c 600
        printf '\n'
        kill "$SPID" 2>/dev/null
        rm -f "$LOG"
        exit 1
    fi
    printf '%s' "$SID" > "$D.sid"
fi

# SSE：命名管道把 curl 的字节流交给 awk，按行解析出 delta 并立刻 flush。
FIFO="$D.fifo"
STATUS="$D.sse.status"
rm -f "$FIFO" "$STATUS"
mkfifo "$FIFO" 2>/dev/null || {
    printf '\033[31m无法创建管道 %s\033[0m\n' "$FIFO"
    kill "$SPID" 2>/dev/null
    exit 1
}

# --max-time 兜底：万一结束事件丢了（会话被外部取消等），别让终端永远卡在这里
curl -s -N --max-time 600 -u "$AUTH" "$B/api/event" > "$FIFO" &
LP=$!
awk -v sid="$SID" -v status="$STATUS" '
function unesc(s,   out, i, c, n) {
    out = ""
    for (i = 1; i <= length(s); i++) {
        c = substr(s, i, 1)
        if (c == "\\") {
            n = substr(s, i + 1, 1)
            if (n == "n") { out = out "\n"; i++ }
            else if (n == "t") { out = out "\t"; i++ }
            else if (n == "r") { out = out "\r"; i++ }
            else if (n == "\"") { out = out "\""; i++ }
            else if (n == "\\") { out = out "\\"; i++ }
            else if (n == "u") { out = out "?"; i += 5 }
            else { out = out c }
        } else {
            out = out c
        }
    }
    return out
}
{
    if (index($0, "\"type\":\"session.text.delta\"") && index($0, "\"sessionID\":\"" sid "\"")) {
        if (match($0, /"delta":"([^"\\]|\\.)*"/)) {
            s = substr($0, RSTART + 9, RLENGTH - 10)
            printf "%s", unesc(s)
            fflush()
            got = 1
        }
        next
    }
    if (index($0, "\"type\":\"session.execution.succeeded\"") && index($0, "\"sessionID\":\"" sid "\"")) {
        exit 0
    }
    # 双保险：不同版本里收尾事件名不一样（succeeded / text.ended / idle），
    # 只要有一个到就收工，否则 awk 会一直等下去（11:28 那次就是这么卡住的）。
    if (index($0, "\"type\":\"session.text.ended\"") && index($0, "\"sessionID\":\"" sid "\"")) {
        exit 0
    }
    if (index($0, "\"type\":\"session.idle\"") && index($0, "\"sessionID\":\"" sid "\"")) {
        exit 0
    }
    if (index($0, "\"type\":\"session.execution.failed\"") && index($0, "\"sessionID\":\"" sid "\"")) {
        if (match($0, /"message":"([^"\\]|\\.)*"/)) {
            em = substr($0, RSTART + 11, RLENGTH - 12)
            printf "\n\033[31m%s\033[0m\n", unesc(em)
        } else {
            printf "\n\033[31mAI 执行失败\033[0m\n"
        }
        fflush()
        exit 2
    }
}
END { printf "%d", got > status; close(status) }
' < "$FIFO" &
AP=$!
sleep 0.5

CODE=$(curl -s -o "$D.prompt.json" -w '%{http_code}' -u "$AUTH" \
    -X POST "$B/api/session/$SID/prompt" \
    -H 'content-type: application/json' -d "$BODY")
if [ "$CODE" != "200" ]; then
    printf '\033[31m发送失败（HTTP %s）\033[0m\n' "$CODE"
    head -c 600 "$D.prompt.json" 2>/dev/null
    printf '\n'
    kill "$AP" "$LP" "$SPID" 2>/dev/null
    pkill -f "opencode serve --port $PORT" 2>/dev/null
    rm -f "$FIFO" "$STATUS" "$D.prompt.json" "$LOG"
    exit 1
fi

wait "$AP"
ARC=$?
kill "$LP" "$SPID" 2>/dev/null
# serve 是 node 起的，个别情况下杀了外壳进程还会留下子进程，按端口再清一遍
pkill -f "opencode serve --port $PORT" 2>/dev/null
wait "$LP" 2>/dev/null

got=$(cat "$STATUS" 2>/dev/null)
if [ "$ARC" -eq 2 ]; then
    :
elif [ "${got:-0}" != "1" ]; then
    printf '\n\033[33mAI 没有返回任何内容\033[0m（可能额度用完或网络异常，重试或换模型）\n'
    sed -e 's/^/    /' "$LOG" 2>/dev/null | tail -n 8
fi
printf '\n'
rm -f "$FIFO" "$STATUS" "$D.prompt.json" "$LOG"
