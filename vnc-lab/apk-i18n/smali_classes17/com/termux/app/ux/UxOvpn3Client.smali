.class public final Lcom/termux/app/ux/UxOvpn3Client;
.super Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;
.source "UxOvpn3Client.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxOvpn3Client$Route;
    }
.end annotation


# instance fields
.field private builderError:Ljava/lang/String;

.field private final configText:Ljava/lang/String;

.field private final dnsServers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final excludedRoutes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxOvpn3Client$Route;",
            ">;"
        }
    .end annotation
.end field

.field private final keyPassword:Ljava/lang/String;

.field private localIp:Ljava/lang/String;

.field private localIp6:Ljava/lang/String;

.field private localPrefix:I

.field private localPrefix6:I

.field private mtu:I

.field private final password:Ljava/lang/String;

.field private prepareError:Ljava/lang/String;

.field private final profileName:Ljava/lang/String;

.field private final routes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxOvpn3Client$Route;",
            ">;"
        }
    .end annotation
.end field

.field private final searchDomains:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final service:Lcom/termux/app/ux/UxVpnService;

.field private final username:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    :try_start_0
    const-string v0, "ovpn3"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    goto :goto_0

    .line 43
    :catchall_0
    move-exception v0

    .line 46
    :goto_0
    return-void
.end method

.method public constructor <init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 81
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;-><init>()V

    .line 74
    const/16 v0, 0x5dc

    iput v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->mtu:I

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->excludedRoutes:Ljava/util/List;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->dnsServers:Ljava/util/List;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->searchDomains:Ljava/util/List;

    .line 82
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    .line 83
    iput-object p2, p0, Lcom/termux/app/ux/UxOvpn3Client;->profileName:Ljava/lang/String;

    .line 84
    iput-object p3, p0, Lcom/termux/app/ux/UxOvpn3Client;->configText:Ljava/lang/String;

    .line 85
    iput-object p4, p0, Lcom/termux/app/ux/UxOvpn3Client;->username:Ljava/lang/String;

    .line 86
    iput-object p5, p0, Lcom/termux/app/ux/UxOvpn3Client;->password:Ljava/lang/String;

    .line 87
    iput-object p6, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    .line 88
    return-void
.end method

.method private log(Ljava/lang/String;)V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxVpnState;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 212
    return-void
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 555
    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method


# virtual methods
.method public event(Lnet/openvpn/ovpn3/ClientAPI_Event;)V
    .locals 6

    .line 235
    if-nez p1, :cond_0

    .line 236
    return-void

    .line 238
    :cond_0
    invoke-virtual {p1}, Lnet/openvpn/ovpn3/ClientAPI_Event;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 239
    invoke-virtual {p1}, Lnet/openvpn/ovpn3/ClientAPI_Event;->getInfo()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 240
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string v4, ": "

    const-string v5, ""

    if-eqz v3, :cond_1

    move-object v3, v5

    goto :goto_0

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 241
    invoke-virtual {p1}, Lnet/openvpn/ovpn3/ClientAPI_Event;->getFatal()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 242
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OpenVPN 3: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " \u2014 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxVpnService;->engineFailure(Ljava/lang/String;)V

    goto :goto_3

    .line 243
    :cond_3
    const-string p1, "CONNECTED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 244
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxVpnService;->engineConnected()V

    goto :goto_3

    .line 245
    :cond_4
    const-string p1, "AUTH_FAILED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 246
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OpenVPN 3 \u8ba4\u8bc1\u5931\u8d25"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_2

    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_2
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxVpnService;->engineFailure(Ljava/lang/String;)V

    goto :goto_3

    .line 248
    :cond_6
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {p1, v0, v1}, Lcom/termux/app/ux/UxVpnService;->engineStage(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    :goto_3
    return-void
.end method

.method public external_pki_cert_request(Lnet/openvpn/ovpn3/ClientAPI_ExternalPKICertRequest;)V
    .locals 1

    .line 538
    if-eqz p1, :cond_0

    .line 539
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lnet/openvpn/ovpn3/ClientAPI_ExternalPKICertRequest;->setError(Z)V

    .line 540
    const-string v0, "External PKI is not supported"

    invoke-virtual {p1, v0}, Lnet/openvpn/ovpn3/ClientAPI_ExternalPKICertRequest;->setErrorText(Ljava/lang/String;)V

    .line 542
    :cond_0
    const-string p1, "External PKI certificate request rejected"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 543
    return-void
.end method

.method public external_pki_sign_request(Lnet/openvpn/ovpn3/ClientAPI_ExternalPKISignRequest;)V
    .locals 1

    .line 547
    if-eqz p1, :cond_0

    .line 548
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lnet/openvpn/ovpn3/ClientAPI_ExternalPKISignRequest;->setError(Z)V

    .line 549
    const-string v0, "External PKI is not supported"

    invoke-virtual {p1, v0}, Lnet/openvpn/ovpn3/ClientAPI_ExternalPKISignRequest;->setErrorText(Ljava/lang/String;)V

    .line 551
    :cond_0
    const-string p1, "External PKI sign request rejected"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 552
    return-void
.end method

.method public getPrepareError()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    return-object v0
.end method

.method public log(Lnet/openvpn/ovpn3/ClientAPI_LogInfo;)V
    .locals 4

    .line 216
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lnet/openvpn/ovpn3/ClientAPI_LogInfo;->getText()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 219
    :cond_0
    invoke-virtual {p1}, Lnet/openvpn/ovpn3/ClientAPI_LogInfo;->getText()Ljava/lang/String;

    move-result-object p1

    .line 220
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xbb8

    if-le v0, v2, :cond_1

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u2026"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 223
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OVPN: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 224
    const-string v0, "\\r?\\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    :goto_0
    if-ge v1, v0, :cond_4

    aget-object v2, p1, v1

    .line 225
    const-string v3, "TLS Error"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "AUTH_FAILED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 226
    const-string v3, "Cannot open"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "Options error"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 224
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 227
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {p1, v2}, Lcom/termux/app/ux/UxVpnService;->engineHint(Ljava/lang/String;)V

    .line 228
    nop

    .line 231
    :cond_4
    return-void

    .line 217
    :cond_5
    :goto_2
    return-void
.end method

.method public pollTraffic()V
    .locals 6

    .line 202
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxOvpn3Client;->transport_stats()Lnet/openvpn/ovpn3/ClientAPI_TransportStats;

    move-result-object v0

    .line 203
    if-eqz v0, :cond_0

    .line 204
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_TransportStats;->getBytesIn()J

    move-result-wide v2

    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_TransportStats;->getBytesOut()J

    move-result-wide v4

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/termux/app/ux/UxVpnService;->engineTraffic(JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 207
    :cond_0
    goto :goto_0

    .line 206
    :catchall_0
    move-exception v0

    .line 208
    :goto_0
    return-void
.end method

.method public prepare()Z
    .locals 7

    .line 97
    const-string v0, " "

    const-string v1, ""

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->configText:Ljava/lang/String;

    invoke-static {v3}, Lcom/termux/app/ux/UxOvpnConfig;->parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;

    move-result-object v3

    .line 98
    iget-boolean v4, v3, Lcom/termux/app/ux/UxOvpnConfig;->externalFiles:Z

    if-eqz v4, :cond_0

    .line 99
    const-string v0, "\u914d\u7f6e\u5f15\u7528\u4e86\u5916\u90e8\u6587\u4ef6\uff08ca/cert/key/tls-auth \u6216 auth-user-pass <\u6587\u4ef6>\uff09\u3002\u5f53\u524d\u4ec5\u652f\u6301\u5185\u8054 <ca>/<cert>/<key>/<tls-crypt> \u5757\u4e0e\u5f39\u7a97\u8f93\u5165\u7684\u8d26\u53f7\u5bc6\u7801\u3002"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 101
    return v2

    .line 103
    :cond_0
    iget-boolean v4, v3, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 104
    :cond_1
    const-string v0, "\u79c1\u94a5\u5df2\u52a0\u5bc6\uff0c\u9700\u8981\u8f93\u5165\u79c1\u94a5\u5bc6\u7801\u3002"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 105
    return v2

    .line 107
    :cond_2
    invoke-virtual {v3}, Lcom/termux/app/ux/UxOvpnConfig;->needsUserPass()Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->username:Ljava/lang/String;

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->username:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 108
    :cond_3
    const-string v0, "\u914d\u7f6e\u4f7f\u7528 auth-user-pass\uff0c\u9700\u8981\u8f93\u5165\u8d26\u53f7\u548c\u5bc6\u7801\u3002"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 109
    return v2

    .line 112
    :cond_4
    new-instance v3, Lnet/openvpn/ovpn3/ClientAPI_Config;

    invoke-direct {v3}, Lnet/openvpn/ovpn3/ClientAPI_Config;-><init>()V

    .line 113
    iget-object v4, p0, Lcom/termux/app/ux/UxOvpn3Client;->configText:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setContent(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setTunPersist(Z)V

    .line 115
    const-string v4, "asym"

    invoke-virtual {v3, v4}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setCompressionMode(Ljava/lang/String;)V

    .line 116
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setInfo(Z)V

    .line 117
    const-string v5, "Termux-To-Go Android"

    invoke-virtual {v3, v5}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setGuiVersion(Ljava/lang/String;)V

    .line 118
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Android "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " (API "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setPlatformVersion(Ljava/lang/String;)V

    .line 120
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setAllowLocalLanAccess(Z)V

    .line 121
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setEnableRouteEmulation(Z)V

    .line 122
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setRetryOnAuthFailed(Z)V

    .line 123
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setAutologinSessions(Z)V

    .line 124
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setDco(Z)V

    .line 125
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setGoogleDnsFallback(Z)V

    .line 126
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5

    .line 127
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setPrivateKeyPassword(Ljava/lang/String;)V

    .line 130
    :cond_5
    invoke-virtual {p0, v3}, Lcom/termux/app/ux/UxOvpn3Client;->eval_config(Lnet/openvpn/ovpn3/ClientAPI_Config;)Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;

    move-result-object v3

    .line 131
    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;->getError()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OpenVPN 3 \u5f15\u64ce\u62d2\u7edd\u8be5\u914d\u7f6e: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 133
    return v2

    .line 135
    :cond_6
    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;->getExternalPki()Z

    move-result v5

    if-eqz v5, :cond_7

    .line 136
    const-string v0, "\u914d\u7f6e\u8981\u6c42\u5916\u90e8 PKI\uff08\u7cfb\u7edf\u8bc1\u4e66\u5b58\u50a8\uff09\uff0c\u5f53\u524d\u53ea\u652f\u6301\u5185\u8054\u8bc1\u4e66\u3002"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 137
    return v2

    .line 139
    :cond_7
    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;->getPrivateKeyPasswordRequired()Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    if-eqz v5, :cond_8

    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    .line 140
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 141
    :cond_8
    const-string v0, "\u5f15\u64ce\u8981\u6c42\u8f93\u5165\u79c1\u94a5\u5bc6\u7801\u3002"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 142
    return v2

    .line 145
    :cond_9
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5f15\u64ce: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClientHelper;->platform()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 146
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u914d\u7f6e: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/termux/app/ux/UxOvpn3Client;->profileName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;->getRemoteHost()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 147
    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;->getRemotePort()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;->getRemoteProto()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 146
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 149
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->username:Ljava/lang/String;

    if-eqz v3, :cond_b

    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->username:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    .line 150
    new-instance v3, Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;

    invoke-direct {v3}, Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;-><init>()V

    .line 151
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->username:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;->setUsername(Ljava/lang/String;)V

    .line 152
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->password:Ljava/lang/String;

    if-nez v5, :cond_a

    move-object v5, v1

    goto :goto_0

    :cond_a
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->password:Ljava/lang/String;

    :goto_0
    invoke-virtual {v3, v5}, Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;->setPassword(Ljava/lang/String;)V

    .line 153
    invoke-virtual {p0, v3}, Lcom/termux/app/ux/UxOvpn3Client;->provide_creds(Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;)Lnet/openvpn/ovpn3/ClientAPI_Status;

    move-result-object v3

    .line 154
    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getError()Z

    move-result v5

    if-eqz v5, :cond_b

    .line 155
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5f15\u64ce\u62d2\u7edd\u8d26\u53f7\u5bc6\u7801: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getStatus()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 156
    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    return v2

    .line 160
    :cond_b
    return v4

    .line 161
    :catchall_0
    move-exception v0

    .line 162
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u521d\u59cb\u5316 OpenVPN 3 \u5931\u8d25: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 163
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_c

    goto :goto_1

    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ": "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 164
    return v2
.end method

.method public runSession()V
    .locals 5

    .line 172
    :try_start_0
    const-string v0, "OpenVPN 3 connect() \u5df2\u542f\u52a8"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 173
    invoke-virtual {p0}, Lcom/termux/app/ux/UxOvpn3Client;->connect()Lnet/openvpn/ovpn3/ClientAPI_Status;

    move-result-object v0

    .line 174
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OpenVPN 3 connect() \u8fd4\u56de: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getStatus()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 175
    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 174
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    nop

    .line 183
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxVpnService;->isStopping()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 184
    return-void

    .line 186
    :cond_0
    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getError()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 187
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OpenVPN 3: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getStatus()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 188
    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 189
    const-string v2, " \u2014 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 192
    const-string v0, " / "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxVpnService;->engineFailure(Ljava/lang/String;)V

    .line 195
    goto :goto_0

    .line 196
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVpnService;->engineFinished()V

    .line 198
    :goto_0
    return-void

    .line 176
    :catchall_0
    move-exception v0

    .line 177
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxVpnService;->isStopping()Z

    move-result v1

    if-nez v1, :cond_5

    .line 178
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OpenVPN 3 \u5f02\u5e38: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 179
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_4

    const-string v0, ""

    goto :goto_1

    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 178
    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxVpnService;->engineFailure(Ljava/lang/String;)V

    .line 181
    :cond_5
    return-void
.end method

.method public socket_protect(ILjava/lang/String;Z)Z
    .locals 1

    .line 256
    :try_start_0
    iget-object p3, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {p3, p1}, Lcom/termux/app/ux/UxVpnService;->protect(I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 259
    goto :goto_0

    .line 257
    :catchall_0
    move-exception p1

    .line 258
    const/4 p1, 0x0

    .line 260
    :goto_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "socket_protect "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-static {p2}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " -> "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 261
    return p1
.end method

.method public tun_builder_add_address(Ljava/lang/String;ILjava/lang/String;ZZ)Z
    .locals 0

    .line 291
    if-eqz p4, :cond_0

    .line 292
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;

    .line 293
    iput p2, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix6:I

    goto :goto_0

    .line 295
    :cond_0
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    .line 296
    iput p2, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix:I

    .line 298
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_add_route(Ljava/lang/String;IIZ)Z
    .locals 1

    .line 321
    const-string p3, "remote_host"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 322
    const/4 p1, 0x0

    return p1

    .line 324
    :cond_0
    iget-object p3, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    new-instance v0, Lcom/termux/app/ux/UxOvpn3Client$Route;

    invoke-direct {v0, p1, p2, p4}, Lcom/termux/app/ux/UxOvpn3Client$Route;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 325
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_add_wins_server(Ljava/lang/String;)Z
    .locals 0

    .line 403
    const/4 p1, 0x0

    return p1
.end method

.method public tun_builder_establish()I
    .locals 13

    .line 423
    const-string v0, ": "

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    .line 424
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    const-string v3, "TUN establish: "

    const/4 v4, -0x1

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;

    if-nez v2, :cond_0

    .line 425
    const-string v0, "\u670d\u52a1\u5668\u672a\u63d0\u4f9b TUN \u672c\u5730\u5730\u5740"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    .line 426
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 427
    return v4

    .line 430
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxVpnService;->newTunBuilder()Landroid/net/VpnService$Builder;

    move-result-object v2

    .line 431
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "OpenVPN \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/termux/app/ux/UxOvpn3Client;->profileName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/net/VpnService$Builder;->setSession(Ljava/lang/String;)Landroid/net/VpnService$Builder;

    .line 432
    iget v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->mtu:I

    if-lez v5, :cond_1

    .line 433
    iget v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->mtu:I

    invoke-virtual {v2, v5}, Landroid/net/VpnService$Builder;->setMtu(I)Landroid/net/VpnService$Builder;

    .line 435
    :cond_1
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    if-eqz v5, :cond_2

    .line 436
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    iget v6, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix:I

    invoke-virtual {v2, v5, v6}, Landroid/net/VpnService$Builder;->addAddress(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 438
    :cond_2
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;

    if-eqz v5, :cond_3

    .line 439
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;

    iget v6, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix6:I

    invoke-virtual {v2, v5, v6}, Landroid/net/VpnService$Builder;->addAddress(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 441
    :cond_3
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->dnsServers:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 443
    :try_start_1
    invoke-virtual {v2, v6}, Landroid/net/VpnService$Builder;->addDnsServer(Ljava/lang/String;)Landroid/net/VpnService$Builder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 446
    goto :goto_1

    .line 444
    :catchall_0
    move-exception v7

    .line 445
    :try_start_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "DNS \u6dfb\u52a0\u5931\u8d25 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 447
    :goto_1
    goto :goto_0

    .line 448
    :cond_4
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->searchDomains:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    .line 450
    :try_start_3
    invoke-virtual {v2, v6}, Landroid/net/VpnService$Builder;->addSearchDomain(Ljava/lang/String;)Landroid/net/VpnService$Builder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 452
    goto :goto_3

    .line 451
    :catchall_1
    move-exception v6

    .line 453
    :goto_3
    goto :goto_2

    .line 454
    :cond_5
    :try_start_4
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    const-string v7, "/"

    if-eqz v6, :cond_6

    :try_start_5
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/termux/app/ux/UxOvpn3Client$Route;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    .line 456
    :try_start_6
    iget-object v8, v6, Lcom/termux/app/ux/UxOvpn3Client$Route;->address:Ljava/lang/String;

    iget v9, v6, Lcom/termux/app/ux/UxOvpn3Client$Route;->prefix:I

    invoke-virtual {v2, v8, v9}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 460
    goto :goto_5

    .line 457
    :catchall_2
    move-exception v8

    .line 458
    :try_start_7
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u8def\u7531\u6dfb\u52a0\u5931\u8d25 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v6, Lcom/termux/app/ux/UxOvpn3Client$Route;->address:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v6, v6, Lcom/termux/app/ux/UxOvpn3Client$Route;->prefix:I

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 459
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 458
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 461
    :goto_5
    goto :goto_4

    .line 466
    :cond_6
    nop

    .line 467
    nop

    .line 468
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    move v8, v6

    move v9, v8

    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/4 v11, 0x1

    if-eqz v10, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/termux/app/ux/UxOvpn3Client$Route;

    .line 469
    iget v12, v10, Lcom/termux/app/ux/UxOvpn3Client$Route;->prefix:I

    if-nez v12, :cond_8

    .line 470
    iget-boolean v10, v10, Lcom/termux/app/ux/UxOvpn3Client$Route;->ipv6:Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    if-eqz v10, :cond_7

    .line 471
    move v9, v11

    goto :goto_7

    .line 473
    :cond_7
    move v8, v11

    .line 476
    :cond_8
    :goto_7
    goto :goto_6

    .line 477
    :cond_9
    if-nez v8, :cond_a

    .line 482
    :try_start_8
    const-string v5, "0.0.0.0"

    invoke-virtual {v2, v5, v11}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 483
    const-string v5, "128.0.0.0"

    invoke-virtual {v2, v5, v11}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 484
    const-string v5, "\u5168\u5c40\u8def\u7531 0.0.0.0/1 + 128.0.0.0/1 \u5df2\u6dfb\u52a0"

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 487
    goto :goto_8

    .line 485
    :catchall_3
    move-exception v5

    .line 486
    :try_start_9
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u5168\u5c40\u8def\u7531\u6dfb\u52a0\u5931\u8d25: "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 489
    :cond_a
    :goto_8
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    if-eqz v5, :cond_b

    if-nez v9, :cond_b

    .line 491
    :try_start_a
    const-string v5, "::"

    invoke-virtual {v2, v5, v11}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 492
    const-string v5, "8000::"

    invoke-virtual {v2, v5, v11}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 493
    const-string v5, "\u5168\u5c40\u8def\u7531 ::/1 + 8000::/1 \u5df2\u6dfb\u52a0"

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 496
    goto :goto_9

    .line 494
    :catchall_4
    move-exception v5

    .line 495
    :try_start_b
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "IPv6 \u5168\u5c40\u8def\u7531\u6dfb\u52a0\u5931\u8d25: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 498
    :cond_b
    :goto_9
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x21

    if-lt v5, v8, :cond_c

    .line 499
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->excludedRoutes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/termux/app/ux/UxOvpn3Client$Route;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 501
    :try_start_c
    new-instance v9, Landroid/net/IpPrefix;

    iget-object v10, v8, Lcom/termux/app/ux/UxOvpn3Client$Route;->address:Ljava/lang/String;

    .line 502
    invoke-static {v10}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v10

    iget v11, v8, Lcom/termux/app/ux/UxOvpn3Client$Route;->prefix:I

    invoke-direct {v9, v10, v11}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    .line 501
    invoke-virtual {v2, v9}, Landroid/net/VpnService$Builder;->excludeRoute(Landroid/net/IpPrefix;)Landroid/net/VpnService$Builder;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 506
    goto :goto_b

    .line 503
    :catchall_5
    move-exception v9

    .line 504
    :try_start_d
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u6392\u9664\u8def\u7531\u5931\u8d25 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v8, Lcom/termux/app/ux/UxOvpn3Client$Route;->address:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v8, v8, Lcom/termux/app/ux/UxOvpn3Client$Route;->prefix:I

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 505
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 504
    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 507
    :goto_b
    goto :goto_a

    .line 510
    :cond_c
    :try_start_e
    invoke-virtual {v2, v1}, Landroid/net/VpnService$Builder;->setUnderlyingNetworks([Landroid/net/Network;)Landroid/net/VpnService$Builder;

    .line 511
    invoke-virtual {v2, v6}, Landroid/net/VpnService$Builder;->setMetered(Z)Landroid/net/VpnService$Builder;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 513
    goto :goto_c

    .line 512
    :catchall_6
    move-exception v1

    .line 515
    :goto_c
    :try_start_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "TUN: local="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    if-nez v5, :cond_d

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix6:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_d

    .line 516
    :cond_d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_d
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " mtu="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->mtu:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " routes="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    .line 517
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " dns="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->dnsServers:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 515
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 519
    invoke-virtual {v2}, Landroid/net/VpnService$Builder;->establish()Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    .line 520
    if-nez v1, :cond_e

    .line 521
    const-string v1, "VpnService.Builder.establish() \u8fd4\u56de null"

    iput-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    .line 522
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 523
    return v4

    .line 525
    :cond_e
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v1

    .line 526
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TUN \u5df2\u5efa\u7acb, fd="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    .line 527
    return v1

    .line 528
    :catchall_7
    move-exception v1

    .line 529
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 530
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_f

    const-string v0, ""

    goto :goto_e

    :cond_f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_e
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    .line 531
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TUN establish \u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 532
    return v4
.end method

.method public tun_builder_exclude_route(Ljava/lang/String;IIZ)Z
    .locals 1

    .line 331
    iget-object p3, p0, Lcom/termux/app/ux/UxOvpn3Client;->excludedRoutes:Ljava/util/List;

    new-instance v0, Lcom/termux/app/ux/UxOvpn3Client$Route;

    invoke-direct {v0, p1, p2, p4}, Lcom/termux/app/ux/UxOvpn3Client$Route;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 332
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_get_local_networks(Z)Lnet/openvpn/ovpn3/ClientAPI_StringVec;
    .locals 0

    .line 418
    new-instance p1, Lnet/openvpn/ovpn3/ClientAPI_StringVec;

    invoke-direct {p1}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;-><init>()V

    return-object p1
.end method

.method public tun_builder_new()Z
    .locals 1

    .line 266
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    .line 267
    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;

    .line 268
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix:I

    .line 269
    iput v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix6:I

    .line 270
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 271
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->excludedRoutes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 272
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->dnsServers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 273
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->searchDomains:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 274
    const/16 v0, 0x5dc

    iput v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->mtu:I

    .line 275
    const/4 v0, 0x1

    return v0
.end method

.method public tun_builder_reroute_gw(ZZJ)Z
    .locals 1

    .line 309
    const/4 p3, 0x0

    if-eqz p1, :cond_0

    .line 310
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    new-instance p4, Lcom/termux/app/ux/UxOvpn3Client$Route;

    const-string v0, "0.0.0.0"

    invoke-direct {p4, v0, p3, p3}, Lcom/termux/app/ux/UxOvpn3Client$Route;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {p1, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 312
    :cond_0
    const/4 p1, 0x1

    if-eqz p2, :cond_1

    .line 313
    iget-object p2, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    new-instance p4, Lcom/termux/app/ux/UxOvpn3Client$Route;

    const-string v0, "::"

    invoke-direct {p4, v0, p3, p1}, Lcom/termux/app/ux/UxOvpn3Client$Route;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {p2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 315
    :cond_1
    return p1
.end method

.method public tun_builder_set_allow_family(IZ)Z
    .locals 0

    .line 408
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_allow_local_dns(Z)Z
    .locals 0

    .line 413
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_dns_options(Lnet/openvpn/ovpn3/DnsOptions;)Z
    .locals 7

    .line 337
    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 338
    return v0

    .line 341
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lnet/openvpn/ovpn3/DnsOptions;->getSearch_domains()Lnet/openvpn/ovpn3/DnsOptions_DomainsList;

    move-result-object v1

    invoke-virtual {v1}, Lnet/openvpn/ovpn3/DnsOptions_DomainsList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/openvpn/ovpn3/DnsDomain;

    .line 342
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsDomain;->getDomain()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsDomain;->getDomain()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 343
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->searchDomains:Ljava/util/List;

    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsDomain;->getDomain()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 345
    :cond_1
    goto :goto_0

    .line 346
    :cond_2
    new-instance v1, Ljava/util/TreeMap;

    invoke-virtual {p1}, Lnet/openvpn/ovpn3/DnsOptions;->getServers()Lnet/openvpn/ovpn3/DnsOptions_ServersMap;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/util/TreeMap;-><init>(Ljava/util/Map;)V

    .line 347
    invoke-virtual {v1}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 348
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/openvpn/ovpn3/DnsServer;

    .line 349
    if-nez v1, :cond_3

    .line 350
    goto :goto_1

    .line 352
    :cond_3
    sget-object v2, Lnet/openvpn/ovpn3/DnsServer$Security;->Yes:Lnet/openvpn/ovpn3/DnsServer$Security;

    invoke-virtual {v1}, Lnet/openvpn/ovpn3/DnsServer;->getDnssec()Lnet/openvpn/ovpn3/DnsServer$Security;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 353
    goto :goto_1

    .line 355
    :cond_4
    sget-object v2, Lnet/openvpn/ovpn3/DnsServer$Transport;->Unset:Lnet/openvpn/ovpn3/DnsServer$Transport;

    invoke-virtual {v1}, Lnet/openvpn/ovpn3/DnsServer;->getTransport()Lnet/openvpn/ovpn3/DnsServer$Transport;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    sget-object v2, Lnet/openvpn/ovpn3/DnsServer$Transport;->Plain:Lnet/openvpn/ovpn3/DnsServer$Transport;

    .line 356
    invoke-virtual {v1}, Lnet/openvpn/ovpn3/DnsServer;->getTransport()Lnet/openvpn/ovpn3/DnsServer$Transport;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 358
    goto :goto_1

    .line 360
    :cond_5
    invoke-virtual {v1}, Lnet/openvpn/ovpn3/DnsServer;->getAddresses()Lnet/openvpn/ovpn3/DnsOptions_AddressList;

    move-result-object v1

    invoke-virtual {v1}, Lnet/openvpn/ovpn3/DnsOptions_AddressList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/openvpn/ovpn3/DnsAddress;

    .line 361
    if-nez v2, :cond_6

    .line 362
    goto :goto_2

    .line 364
    :cond_6
    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsAddress;->getPort()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_7

    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsAddress;->getPort()J

    move-result-wide v3

    const-wide/16 v5, 0x35

    cmp-long v3, v3, v5

    if-nez v3, :cond_8

    .line 365
    :cond_7
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->dnsServers:Ljava/util/List;

    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsAddress;->getAddress()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 366
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->dnsServers:Ljava/util/List;

    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsAddress;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 369
    :cond_8
    goto :goto_2

    .line 370
    :cond_9
    goto :goto_1

    .line 371
    :cond_a
    return v0

    .line 372
    :catchall_0
    move-exception p1

    .line 373
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DNS \u56de\u8c03\u5f02\u5e38: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 374
    return v0
.end method

.method public tun_builder_set_layer(I)Z
    .locals 1

    .line 280
    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public tun_builder_set_mtu(I)Z
    .locals 0

    .line 380
    if-lez p1, :cond_0

    .line 381
    iput p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->mtu:I

    .line 383
    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_proxy_http(Ljava/lang/String;I)Z
    .locals 0

    .line 393
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_proxy_https(Ljava/lang/String;I)Z
    .locals 0

    .line 398
    const/4 p1, 0x0

    return p1
.end method

.method public tun_builder_set_remote_address(Ljava/lang/String;Z)Z
    .locals 0

    .line 285
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_route_metric_default(I)Z
    .locals 0

    .line 303
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_session_name(Ljava/lang/String;)Z
    .locals 0

    .line 388
    const/4 p1, 0x1

    return p1
.end method
