.class public final Lcom/termux/app/ux/UxOvpnMapper;
.super Ljava/lang/Object;
.source "UxOvpnMapper.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method private static applyCompress(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;)V
    .locals 5

    .line 191
    const-string v0, "compress"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v1

    .line 192
    const-string v2, "comp-lzo"

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxOvpnDoc;->has(Ljava/lang/String;)Z

    move-result v3

    .line 193
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 194
    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 195
    const-string v4, "lz4"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 196
    const-string p1, "lz4-v2"

    invoke-virtual {p0, v0, p1}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 197
    :cond_0
    const-string v4, "lzo"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 198
    const-string p1, "adaptive"

    invoke-virtual {p0, v2, p1}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 199
    :cond_1
    if-nez v1, :cond_2

    if-eqz v3, :cond_3

    .line 201
    :cond_2
    const-string p1, "stub-v2"

    invoke-virtual {p0, v0, p1}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    :cond_3
    :goto_0
    return-void
.end method

.method public static applyFields(Lcom/termux/app/ux/UxOvpnDoc;Ljava/util/Map;Ljava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/termux/app/ux/UxOvpnDoc;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 24
    const-string v0, "dev"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    const-string v0, "compat"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "compat-mode"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    const-string v0, "remotes"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->lines(Ljava/util/Map;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const-string v1, "remote"

    invoke-virtual {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnDoc;->setAll(Ljava/lang/String;Ljava/util/List;)V

    .line 29
    const-string v0, "proto"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    const-string v0, "proxyType"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 31
    const-string v1, "http-proxy"

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 32
    const-string v2, "socks-proxy"

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 33
    const-string v3, "proxyAddr"

    invoke-static {p1, v3}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 34
    const-string v4, "http"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 35
    invoke-virtual {p0, v1, v3}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 36
    :cond_0
    const-string v1, "socks"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 37
    invoke-virtual {p0, v2, v3}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    :cond_1
    :goto_0
    const-string v0, "connTimeout"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "connect-timeout"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    const-string v0, "pollTimeout"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "server-poll-timeout"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    const-string v0, "retryMax"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "connect-retry-max"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    const-string v0, "resolvRetry"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "resolv-retry"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    const-string v0, "ifconfig"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    const-string v0, "dnsList"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnMapper;->splitList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const-string v1, "DNS"

    invoke-virtual {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnDoc;->setDhcp(Ljava/lang/String;Ljava/util/List;)V

    .line 47
    const-string v0, "domainList"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnMapper;->splitList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const-string v1, "DOMAIN"

    invoke-virtual {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnDoc;->setDhcp(Ljava/lang/String;Ljava/util/List;)V

    .line 48
    const-string v0, "ignorePushedDns"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->on(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setPullFilterDns(Lcom/termux/app/ux/UxOvpnDoc;Z)V

    .line 51
    const-string v0, "redirectGw"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->on(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "def1"

    const-string v2, "redirect-gateway"

    invoke-static {p0, v2, v0, v1}, Lcom/termux/app/ux/UxOvpnMapper;->setFlagValue(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;ZLjava/lang/String;)V

    .line 52
    const-string v0, "routeNopull"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->on(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "route-nopull"

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 53
    invoke-virtual {p0, v1, v2}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 55
    :cond_2
    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 57
    :goto_1
    const-string v0, "routes"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->lines(Ljava/util/Map;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const-string v1, "route"

    invoke-virtual {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnDoc;->setAll(Ljava/lang/String;Ljava/util/List;)V

    .line 58
    const-string v0, "routeMetric"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "route-metric"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    const-string v0, "topology"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v0, "ca"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->setBlock(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    const-string v0, "cert"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->setBlock(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const-string v0, "key"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->setBlock(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    const-string v0, "authUserPass"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->on(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "auth-user-pass"

    if-eqz v0, :cond_3

    .line 66
    invoke-virtual {p0, v1, v2}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 68
    :cond_3
    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 70
    :goto_2
    const-string v0, "authNocache"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->on(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "auth-nocache"

    if-eqz v0, :cond_4

    .line 71
    invoke-virtual {p0, v1, v2}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 73
    :cond_4
    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 75
    :goto_3
    const-string v0, "tlsMode"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 76
    const-string v1, "tls-auth"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "tlsKey"

    const-string v4, ""

    if-eqz v2, :cond_5

    invoke-static {p1, v3}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_5
    move-object v2, v4

    :goto_4
    invoke-virtual {p0, v1, v2}, Lcom/termux/app/ux/UxOvpnDoc;->setBlock(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    const-string v1, "tls-crypt"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p1, v3}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_6
    invoke-virtual {p0, v1, v4}, Lcom/termux/app/ux/UxOvpnDoc;->setBlock(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    const-string v0, "keyDir"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "key-direction"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const-string v0, "dataCiphers"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "data-ciphers"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    const-string v0, "cipherFallback"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "data-ciphers-fallback"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    const-string v0, "authAlg"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "auth"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    const-string v0, "tlsMin"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "tls-version-min"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string v0, "remoteCertTls"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->on(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "remote-cert-tls"

    if-eqz v0, :cond_7

    .line 84
    const-string v0, "server"

    invoke-virtual {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 86
    :cond_7
    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 88
    :goto_5
    const-string v0, "verifyName"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "verify-x509-name"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    const-string v0, "persistTun"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->on(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "persist-tun"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setFlagOnly(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Z)V

    .line 92
    const-string v0, "persistKey"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->on(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "persist-key"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setFlagOnly(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Z)V

    .line 93
    const-string v0, "nobind"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->on(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnMapper;->setFlagOnly(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Z)V

    .line 94
    const-string v0, "floatOpt"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->on(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "float"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setFlagOnly(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Z)V

    .line 95
    const-string v0, "remoteRandom"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->on(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "remote-random"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setFlagOnly(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Z)V

    .line 96
    const-string v0, "tunMtu"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "tun-mtu"

    invoke-static {p0, v1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    const-string v0, "mssfix"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    const-string v0, "fragment"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    const-string v0, "compress"

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/termux/app/ux/UxOvpnMapper;->applyCompress(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;)V

    .line 100
    const-string p2, "keepalive"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p2, v0}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    const-string p2, "renegSec"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "reneg-sec"

    invoke-static {p0, v0, p2}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    const-string p2, "verb"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "verb"

    invoke-static {p0, p2, p1}, Lcom/termux/app/ux/UxOvpnMapper;->setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    return-void
.end method

.method private static joinArgs([Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 206
    if-eqz p0, :cond_3

    array-length v0, p0

    if-nez v0, :cond_0

    goto :goto_1

    .line 209
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 210
    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 211
    if-lez v1, :cond_1

    .line 212
    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 214
    :cond_1
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 216
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 207
    :cond_3
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static lines(Ljava/util/Map;Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 118
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 119
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 120
    return-object v0

    .line 122
    :cond_0
    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_2

    aget-object v2, p0, v1

    .line 123
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 124
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 127
    :cond_2
    return-object v0
.end method

.method private static on(Ljava/util/Map;Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 113
    const-string v0, "1"

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxOvpnMapper;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 108
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 109
    :goto_0
    if-nez p0, :cond_1

    const-string p0, ""

    :cond_1
    return-object p0
.end method

.method private static setFlagOnly(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Z)V
    .locals 0

    .line 152
    if-eqz p2, :cond_0

    .line 153
    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 155
    :cond_0
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 157
    :goto_0
    return-void
.end method

.method private static setFlagValue(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0

    .line 160
    if-eqz p2, :cond_0

    .line 161
    invoke-virtual {p0, p1, p3}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 163
    :cond_0
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 165
    :goto_0
    return-void
.end method

.method private static setOrRemove(Lcom/termux/app/ux/UxOvpnDoc;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 144
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 147
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 145
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 149
    :goto_1
    return-void
.end method

.method private static setPullFilterDns(Lcom/termux/app/ux/UxOvpnDoc;Z)V
    .locals 6

    .line 169
    const-string v0, "pull-filter"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxOvpnDoc;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 170
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 171
    nop

    .line 172
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 173
    invoke-static {v4}, Lcom/termux/app/ux/UxOvpnMapper;->joinArgs([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 174
    const-string v5, "dhcp-option DNS"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 175
    if-eqz p1, :cond_1

    .line 176
    nop

    .line 177
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x1

    goto :goto_1

    .line 180
    :cond_0
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    :cond_1
    :goto_1
    goto :goto_0

    .line 183
    :cond_2
    if-eqz p1, :cond_3

    if-nez v3, :cond_3

    .line 184
    const-string p1, "ignore \"dhcp-option DNS\""

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    :cond_3
    invoke-virtual {p0, v0, v2}, Lcom/termux/app/ux/UxOvpnDoc;->setAll(Ljava/lang/String;Ljava/util/List;)V

    .line 187
    return-void
.end method

.method static splitList(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 131
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 132
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 135
    :cond_0
    const-string v1, "[,\uff0c\\s]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 136
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 137
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 140
    :cond_2
    return-object v0

    .line 133
    :cond_3
    :goto_1
    return-object v0
.end method
