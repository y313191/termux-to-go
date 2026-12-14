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

    .line 43
    :try_start_0
    const-string v0, "ovpn3"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    goto :goto_0

    .line 44
    :catchall_0
    move-exception v0

    .line 47
    :goto_0
    return-void
.end method

.method public constructor <init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 82
    invoke-direct {p0}, Lnet/openvpn/ovpn3/ClientAPI_OpenVPNClient;-><init>()V

    .line 75
    const/16 v0, 0x5dc

    iput v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->mtu:I

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->excludedRoutes:Ljava/util/List;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->dnsServers:Ljava/util/List;

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->searchDomains:Ljava/util/List;

    .line 83
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    .line 84
    iput-object p2, p0, Lcom/termux/app/ux/UxOvpn3Client;->profileName:Ljava/lang/String;

    .line 85
    iput-object p3, p0, Lcom/termux/app/ux/UxOvpn3Client;->configText:Ljava/lang/String;

    .line 86
    iput-object p4, p0, Lcom/termux/app/ux/UxOvpn3Client;->username:Ljava/lang/String;

    .line 87
    iput-object p5, p0, Lcom/termux/app/ux/UxOvpn3Client;->password:Ljava/lang/String;

    .line 88
    iput-object p6, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    .line 89
    return-void
.end method

.method private applyPerApp(Landroid/net/VpnService$Builder;)V
    .locals 6

    .line 541
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnAppStore;->mode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 542
    const-string v1, "all"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 543
    return-void

    .line 545
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v1}, Lcom/termux/app/ux/UxVpnAppStore;->apps(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    .line 546
    nop

    .line 547
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 549
    :try_start_1
    const-string v5, "allow"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 550
    invoke-virtual {p1, v4}, Landroid/net/VpnService$Builder;->addAllowedApplication(Ljava/lang/String;)Landroid/net/VpnService$Builder;

    goto :goto_1

    .line 552
    :cond_1
    invoke-virtual {p1, v4}, Landroid/net/VpnService$Builder;->addDisallowedApplication(Ljava/lang/String;)Landroid/net/VpnService$Builder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 554
    :goto_1
    add-int/lit8 v3, v3, 0x1

    .line 556
    goto :goto_2

    .line 555
    :catchall_0
    move-exception v4

    .line 557
    :goto_2
    goto :goto_0

    .line 558
    :cond_2
    :try_start_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5206\u6d41: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u5df2\u5e94\u7528 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u4e2a\u5e94\u7528"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 561
    goto :goto_3

    .line 559
    :catchall_1
    move-exception p1

    .line 560
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5206\u6d41\u8bbe\u7f6e\u5e94\u7528\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 562
    :goto_3
    return-void
.end method

.method private log(Ljava/lang/String;)V
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxVpnState;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 213
    return-void
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 583
    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method


# virtual methods
.method public event(Lnet/openvpn/ovpn3/ClientAPI_Event;)V
    .locals 6

    .line 236
    if-nez p1, :cond_0

    .line 237
    return-void

    .line 239
    :cond_0
    invoke-virtual {p1}, Lnet/openvpn/ovpn3/ClientAPI_Event;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 240
    invoke-virtual {p1}, Lnet/openvpn/ovpn3/ClientAPI_Event;->getInfo()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 241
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

    .line 242
    invoke-virtual {p1}, Lnet/openvpn/ovpn3/ClientAPI_Event;->getFatal()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 243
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

    .line 244
    :cond_3
    const-string p1, "CONNECTED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 245
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxVpnService;->engineConnected()V

    goto :goto_3

    .line 246
    :cond_4
    const-string p1, "AUTH_FAILED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 247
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

    .line 249
    :cond_6
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {p1, v0, v1}, Lcom/termux/app/ux/UxVpnService;->engineStage(Ljava/lang/String;Ljava/lang/String;)V

    .line 251
    :goto_3
    return-void
.end method

.method public external_pki_cert_request(Lnet/openvpn/ovpn3/ClientAPI_ExternalPKICertRequest;)V
    .locals 1

    .line 566
    if-eqz p1, :cond_0

    .line 567
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lnet/openvpn/ovpn3/ClientAPI_ExternalPKICertRequest;->setError(Z)V

    .line 568
    const-string v0, "External PKI is not supported"

    invoke-virtual {p1, v0}, Lnet/openvpn/ovpn3/ClientAPI_ExternalPKICertRequest;->setErrorText(Ljava/lang/String;)V

    .line 570
    :cond_0
    const-string p1, "External PKI certificate request rejected"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 571
    return-void
.end method

.method public external_pki_sign_request(Lnet/openvpn/ovpn3/ClientAPI_ExternalPKISignRequest;)V
    .locals 1

    .line 575
    if-eqz p1, :cond_0

    .line 576
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lnet/openvpn/ovpn3/ClientAPI_ExternalPKISignRequest;->setError(Z)V

    .line 577
    const-string v0, "External PKI is not supported"

    invoke-virtual {p1, v0}, Lnet/openvpn/ovpn3/ClientAPI_ExternalPKISignRequest;->setErrorText(Ljava/lang/String;)V

    .line 579
    :cond_0
    const-string p1, "External PKI sign request rejected"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 580
    return-void
.end method

.method public getPrepareError()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    return-object v0
.end method

.method public log(Lnet/openvpn/ovpn3/ClientAPI_LogInfo;)V
    .locals 4

    .line 217
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lnet/openvpn/ovpn3/ClientAPI_LogInfo;->getText()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 220
    :cond_0
    invoke-virtual {p1}, Lnet/openvpn/ovpn3/ClientAPI_LogInfo;->getText()Ljava/lang/String;

    move-result-object p1

    .line 221
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xbb8

    if-le v0, v2, :cond_1

    .line 222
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

    .line 224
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

    .line 225
    const-string v0, "\\r?\\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    :goto_0
    if-ge v1, v0, :cond_4

    aget-object v2, p1, v1

    .line 226
    const-string v3, "TLS Error"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "AUTH_FAILED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 227
    const-string v3, "Cannot open"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "Options error"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 225
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 228
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {p1, v2}, Lcom/termux/app/ux/UxVpnService;->engineHint(Ljava/lang/String;)V

    .line 229
    nop

    .line 232
    :cond_4
    return-void

    .line 218
    :cond_5
    :goto_2
    return-void
.end method

.method public pollTraffic()V
    .locals 6

    .line 203
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxOvpn3Client;->transport_stats()Lnet/openvpn/ovpn3/ClientAPI_TransportStats;

    move-result-object v0

    .line 204
    if-eqz v0, :cond_0

    .line 205
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_TransportStats;->getBytesIn()J

    move-result-wide v2

    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_TransportStats;->getBytesOut()J

    move-result-wide v4

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/termux/app/ux/UxVpnService;->engineTraffic(JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    :cond_0
    goto :goto_0

    .line 207
    :catchall_0
    move-exception v0

    .line 209
    :goto_0
    return-void
.end method

.method public prepare()Z
    .locals 7

    .line 98
    const-string v0, " "

    const-string v1, ""

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->configText:Ljava/lang/String;

    invoke-static {v3}, Lcom/termux/app/ux/UxOvpnConfig;->parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;

    move-result-object v3

    .line 99
    iget-boolean v4, v3, Lcom/termux/app/ux/UxOvpnConfig;->externalFiles:Z

    if-eqz v4, :cond_0

    .line 100
    const-string v0, "\u914d\u7f6e\u5f15\u7528\u4e86\u5916\u90e8\u6587\u4ef6\uff08ca/cert/key/tls-auth \u6216 auth-user-pass <\u6587\u4ef6>\uff09\u3002\u5f53\u524d\u4ec5\u652f\u6301\u5185\u8054 <ca>/<cert>/<key>/<tls-crypt> \u5757\u4e0e\u5f39\u7a97\u8f93\u5165\u7684\u8d26\u53f7\u5bc6\u7801\u3002"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 102
    return v2

    .line 104
    :cond_0
    iget-boolean v4, v3, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 105
    :cond_1
    const-string v0, "\u79c1\u94a5\u5df2\u52a0\u5bc6\uff0c\u9700\u8981\u8f93\u5165\u79c1\u94a5\u5bc6\u7801\u3002"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 106
    return v2

    .line 108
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

    .line 109
    :cond_3
    const-string v0, "\u914d\u7f6e\u4f7f\u7528 auth-user-pass\uff0c\u9700\u8981\u8f93\u5165\u8d26\u53f7\u548c\u5bc6\u7801\u3002"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 110
    return v2

    .line 113
    :cond_4
    new-instance v3, Lnet/openvpn/ovpn3/ClientAPI_Config;

    invoke-direct {v3}, Lnet/openvpn/ovpn3/ClientAPI_Config;-><init>()V

    .line 114
    iget-object v4, p0, Lcom/termux/app/ux/UxOvpn3Client;->configText:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setContent(Ljava/lang/String;)V

    .line 115
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setTunPersist(Z)V

    .line 116
    const-string v4, "asym"

    invoke-virtual {v3, v4}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setCompressionMode(Ljava/lang/String;)V

    .line 117
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setInfo(Z)V

    .line 118
    const-string v5, "Termux-To-Go Android"

    invoke-virtual {v3, v5}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setGuiVersion(Ljava/lang/String;)V

    .line 119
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

    .line 121
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setAllowLocalLanAccess(Z)V

    .line 122
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setEnableRouteEmulation(Z)V

    .line 123
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setRetryOnAuthFailed(Z)V

    .line 124
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setAutologinSessions(Z)V

    .line 125
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setDco(Z)V

    .line 126
    invoke-virtual {v3, v2}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setGoogleDnsFallback(Z)V

    .line 127
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5

    .line 128
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lnet/openvpn/ovpn3/ClientAPI_Config;->setPrivateKeyPassword(Ljava/lang/String;)V

    .line 131
    :cond_5
    invoke-virtual {p0, v3}, Lcom/termux/app/ux/UxOvpn3Client;->eval_config(Lnet/openvpn/ovpn3/ClientAPI_Config;)Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;

    move-result-object v3

    .line 132
    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;->getError()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 133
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

    .line 134
    return v2

    .line 136
    :cond_6
    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;->getExternalPki()Z

    move-result v5

    if-eqz v5, :cond_7

    .line 137
    const-string v0, "\u914d\u7f6e\u8981\u6c42\u5916\u90e8 PKI\uff08\u7cfb\u7edf\u8bc1\u4e66\u5b58\u50a8\uff09\uff0c\u5f53\u524d\u53ea\u652f\u6301\u5185\u8054\u8bc1\u4e66\u3002"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 138
    return v2

    .line 140
    :cond_7
    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_EvalConfig;->getPrivateKeyPasswordRequired()Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    if-eqz v5, :cond_8

    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->keyPassword:Ljava/lang/String;

    .line 141
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 142
    :cond_8
    const-string v0, "\u5f15\u64ce\u8981\u6c42\u8f93\u5165\u79c1\u94a5\u5bc6\u7801\u3002"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->prepareError:Ljava/lang/String;

    .line 143
    return v2

    .line 146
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

    .line 147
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

    .line 148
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

    .line 147
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 150
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->username:Ljava/lang/String;

    if-eqz v3, :cond_b

    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->username:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    .line 151
    new-instance v3, Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;

    invoke-direct {v3}, Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;-><init>()V

    .line 152
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->username:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;->setUsername(Ljava/lang/String;)V

    .line 153
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->password:Ljava/lang/String;

    if-nez v5, :cond_a

    move-object v5, v1

    goto :goto_0

    :cond_a
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->password:Ljava/lang/String;

    :goto_0
    invoke-virtual {v3, v5}, Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;->setPassword(Ljava/lang/String;)V

    .line 154
    invoke-virtual {p0, v3}, Lcom/termux/app/ux/UxOvpn3Client;->provide_creds(Lnet/openvpn/ovpn3/ClientAPI_ProvideCreds;)Lnet/openvpn/ovpn3/ClientAPI_Status;

    move-result-object v3

    .line 155
    invoke-virtual {v3}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getError()Z

    move-result v5

    if-eqz v5, :cond_b

    .line 156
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

    .line 157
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

    .line 158
    return v2

    .line 161
    :cond_b
    return v4

    .line 162
    :catchall_0
    move-exception v0

    .line 163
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

    .line 164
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

    .line 165
    return v2
.end method

.method public runSession()V
    .locals 5

    .line 173
    :try_start_0
    const-string v0, "OpenVPN 3 connect() \u5df2\u542f\u52a8"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 174
    invoke-virtual {p0}, Lcom/termux/app/ux/UxOvpn3Client;->connect()Lnet/openvpn/ovpn3/ClientAPI_Status;

    move-result-object v0

    .line 175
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

    .line 176
    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 175
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    nop

    .line 184
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxVpnService;->isStopping()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 185
    return-void

    .line 187
    :cond_0
    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getError()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 188
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OpenVPN 3: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getStatus()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxOvpn3Client;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 189
    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 190
    const-string v2, " \u2014 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lnet/openvpn/ovpn3/ClientAPI_Status;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 193
    const-string v0, " / "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxVpnService;->engineFailure(Ljava/lang/String;)V

    .line 196
    goto :goto_0

    .line 197
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVpnService;->engineFinished()V

    .line 199
    :goto_0
    return-void

    .line 177
    :catchall_0
    move-exception v0

    .line 178
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxVpnService;->isStopping()Z

    move-result v1

    if-nez v1, :cond_5

    .line 179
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

    .line 180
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

    .line 179
    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxVpnService;->engineFailure(Ljava/lang/String;)V

    .line 182
    :cond_5
    return-void
.end method

.method public socket_protect(ILjava/lang/String;Z)Z
    .locals 1

    .line 257
    :try_start_0
    iget-object p3, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {p3, p1}, Lcom/termux/app/ux/UxVpnService;->protect(I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 260
    goto :goto_0

    .line 258
    :catchall_0
    move-exception p1

    .line 259
    const/4 p1, 0x0

    .line 261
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

    .line 262
    return p1
.end method

.method public tun_builder_add_address(Ljava/lang/String;ILjava/lang/String;ZZ)Z
    .locals 0

    .line 292
    if-eqz p4, :cond_0

    .line 293
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;

    .line 294
    iput p2, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix6:I

    goto :goto_0

    .line 296
    :cond_0
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    .line 297
    iput p2, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix:I

    .line 299
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_add_route(Ljava/lang/String;IIZ)Z
    .locals 1

    .line 322
    const-string p3, "remote_host"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 323
    const/4 p1, 0x0

    return p1

    .line 325
    :cond_0
    iget-object p3, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    new-instance v0, Lcom/termux/app/ux/UxOvpn3Client$Route;

    invoke-direct {v0, p1, p2, p4}, Lcom/termux/app/ux/UxOvpn3Client$Route;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 326
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_add_wins_server(Ljava/lang/String;)Z
    .locals 0

    .line 404
    const/4 p1, 0x0

    return p1
.end method

.method public tun_builder_establish()I
    .locals 13

    .line 424
    const-string v0, ": "

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    .line 425
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    const-string v3, "TUN establish: "

    const/4 v4, -0x1

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;

    if-nez v2, :cond_0

    .line 426
    const-string v0, "\u670d\u52a1\u5668\u672a\u63d0\u4f9b TUN \u672c\u5730\u5730\u5740"

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    .line 427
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

    .line 428
    return v4

    .line 431
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpn3Client;->service:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxVpnService;->newTunBuilder()Landroid/net/VpnService$Builder;

    move-result-object v2

    .line 432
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

    .line 433
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxOvpn3Client;->applyPerApp(Landroid/net/VpnService$Builder;)V

    .line 434
    iget v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->mtu:I

    if-lez v5, :cond_1

    .line 435
    iget v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->mtu:I

    invoke-virtual {v2, v5}, Landroid/net/VpnService$Builder;->setMtu(I)Landroid/net/VpnService$Builder;

    .line 437
    :cond_1
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    if-eqz v5, :cond_2

    .line 438
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    iget v6, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix:I

    invoke-virtual {v2, v5, v6}, Landroid/net/VpnService$Builder;->addAddress(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 440
    :cond_2
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;

    if-eqz v5, :cond_3

    .line 441
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;

    iget v6, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix6:I

    invoke-virtual {v2, v5, v6}, Landroid/net/VpnService$Builder;->addAddress(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 443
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

    .line 445
    :try_start_1
    invoke-virtual {v2, v6}, Landroid/net/VpnService$Builder;->addDnsServer(Ljava/lang/String;)Landroid/net/VpnService$Builder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 448
    goto :goto_1

    .line 446
    :catchall_0
    move-exception v7

    .line 447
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

    .line 449
    :goto_1
    goto :goto_0

    .line 450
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

    .line 452
    :try_start_3
    invoke-virtual {v2, v6}, Landroid/net/VpnService$Builder;->addSearchDomain(Ljava/lang/String;)Landroid/net/VpnService$Builder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 454
    goto :goto_3

    .line 453
    :catchall_1
    move-exception v6

    .line 455
    :goto_3
    goto :goto_2

    .line 456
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

    .line 458
    :try_start_6
    iget-object v8, v6, Lcom/termux/app/ux/UxOvpn3Client$Route;->address:Ljava/lang/String;

    iget v9, v6, Lcom/termux/app/ux/UxOvpn3Client$Route;->prefix:I

    invoke-virtual {v2, v8, v9}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 462
    goto :goto_5

    .line 459
    :catchall_2
    move-exception v8

    .line 460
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

    .line 461
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 460
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 463
    :goto_5
    goto :goto_4

    .line 468
    :cond_6
    nop

    .line 469
    nop

    .line 470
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

    .line 471
    iget v12, v10, Lcom/termux/app/ux/UxOvpn3Client$Route;->prefix:I

    if-nez v12, :cond_8

    .line 472
    iget-boolean v10, v10, Lcom/termux/app/ux/UxOvpn3Client$Route;->ipv6:Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    if-eqz v10, :cond_7

    .line 473
    move v9, v11

    goto :goto_7

    .line 475
    :cond_7
    move v8, v11

    .line 478
    :cond_8
    :goto_7
    goto :goto_6

    .line 479
    :cond_9
    if-nez v8, :cond_a

    .line 484
    :try_start_8
    const-string v5, "0.0.0.0"

    invoke-virtual {v2, v5, v11}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 485
    const-string v5, "128.0.0.0"

    invoke-virtual {v2, v5, v11}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 486
    const-string v5, "\u5168\u5c40\u8def\u7531 0.0.0.0/1 + 128.0.0.0/1 \u5df2\u6dfb\u52a0"

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 489
    goto :goto_8

    .line 487
    :catchall_3
    move-exception v5

    .line 488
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

    .line 491
    :cond_a
    :goto_8
    iget-object v5, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    if-eqz v5, :cond_b

    if-nez v9, :cond_b

    .line 493
    :try_start_a
    const-string v5, "::"

    invoke-virtual {v2, v5, v11}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 494
    const-string v5, "8000::"

    invoke-virtual {v2, v5, v11}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 495
    const-string v5, "\u5168\u5c40\u8def\u7531 ::/1 + 8000::/1 \u5df2\u6dfb\u52a0"

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 498
    goto :goto_9

    .line 496
    :catchall_4
    move-exception v5

    .line 497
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

    .line 500
    :cond_b
    :goto_9
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x21

    if-lt v5, v8, :cond_c

    .line 501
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

    .line 503
    :try_start_c
    new-instance v9, Landroid/net/IpPrefix;

    iget-object v10, v8, Lcom/termux/app/ux/UxOvpn3Client$Route;->address:Ljava/lang/String;

    .line 504
    invoke-static {v10}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v10

    iget v11, v8, Lcom/termux/app/ux/UxOvpn3Client$Route;->prefix:I

    invoke-direct {v9, v10, v11}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    .line 503
    invoke-virtual {v2, v9}, Landroid/net/VpnService$Builder;->excludeRoute(Landroid/net/IpPrefix;)Landroid/net/VpnService$Builder;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 508
    goto :goto_b

    .line 505
    :catchall_5
    move-exception v9

    .line 506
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

    .line 507
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 506
    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 509
    :goto_b
    goto :goto_a

    .line 512
    :cond_c
    :try_start_e
    invoke-virtual {v2, v1}, Landroid/net/VpnService$Builder;->setUnderlyingNetworks([Landroid/net/Network;)Landroid/net/VpnService$Builder;

    .line 513
    invoke-virtual {v2, v6}, Landroid/net/VpnService$Builder;->setMetered(Z)Landroid/net/VpnService$Builder;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 515
    goto :goto_c

    .line 514
    :catchall_6
    move-exception v1

    .line 517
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

    .line 518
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

    .line 519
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

    .line 517
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxOvpn3Client;->log(Ljava/lang/String;)V

    .line 521
    invoke-virtual {v2}, Landroid/net/VpnService$Builder;->establish()Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    .line 522
    if-nez v1, :cond_e

    .line 523
    const-string v1, "VpnService.Builder.establish() \u8fd4\u56de null"

    iput-object v1, p0, Lcom/termux/app/ux/UxOvpn3Client;->builderError:Ljava/lang/String;

    .line 524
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

    .line 525
    return v4

    .line 527
    :cond_e
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v1

    .line 528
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

    .line 529
    return v1

    .line 530
    :catchall_7
    move-exception v1

    .line 531
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 532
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

    .line 533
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

    .line 534
    return v4
.end method

.method public tun_builder_exclude_route(Ljava/lang/String;IIZ)Z
    .locals 1

    .line 332
    iget-object p3, p0, Lcom/termux/app/ux/UxOvpn3Client;->excludedRoutes:Ljava/util/List;

    new-instance v0, Lcom/termux/app/ux/UxOvpn3Client$Route;

    invoke-direct {v0, p1, p2, p4}, Lcom/termux/app/ux/UxOvpn3Client$Route;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 333
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_get_local_networks(Z)Lnet/openvpn/ovpn3/ClientAPI_StringVec;
    .locals 0

    .line 419
    new-instance p1, Lnet/openvpn/ovpn3/ClientAPI_StringVec;

    invoke-direct {p1}, Lnet/openvpn/ovpn3/ClientAPI_StringVec;-><init>()V

    return-object p1
.end method

.method public tun_builder_new()Z
    .locals 1

    .line 267
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp:Ljava/lang/String;

    .line 268
    iput-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->localIp6:Ljava/lang/String;

    .line 269
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix:I

    .line 270
    iput v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->localPrefix6:I

    .line 271
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 272
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->excludedRoutes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 273
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->dnsServers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 274
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->searchDomains:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 275
    const/16 v0, 0x5dc

    iput v0, p0, Lcom/termux/app/ux/UxOvpn3Client;->mtu:I

    .line 276
    const/4 v0, 0x1

    return v0
.end method

.method public tun_builder_reroute_gw(ZZJ)Z
    .locals 1

    .line 310
    const/4 p3, 0x0

    if-eqz p1, :cond_0

    .line 311
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    new-instance p4, Lcom/termux/app/ux/UxOvpn3Client$Route;

    const-string v0, "0.0.0.0"

    invoke-direct {p4, v0, p3, p3}, Lcom/termux/app/ux/UxOvpn3Client$Route;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {p1, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 313
    :cond_0
    const/4 p1, 0x1

    if-eqz p2, :cond_1

    .line 314
    iget-object p2, p0, Lcom/termux/app/ux/UxOvpn3Client;->routes:Ljava/util/List;

    new-instance p4, Lcom/termux/app/ux/UxOvpn3Client$Route;

    const-string v0, "::"

    invoke-direct {p4, v0, p3, p1}, Lcom/termux/app/ux/UxOvpn3Client$Route;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {p2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 316
    :cond_1
    return p1
.end method

.method public tun_builder_set_allow_family(IZ)Z
    .locals 0

    .line 409
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_allow_local_dns(Z)Z
    .locals 0

    .line 414
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_dns_options(Lnet/openvpn/ovpn3/DnsOptions;)Z
    .locals 7

    .line 338
    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 339
    return v0

    .line 342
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

    .line 343
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsDomain;->getDomain()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsDomain;->getDomain()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 344
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->searchDomains:Ljava/util/List;

    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsDomain;->getDomain()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 346
    :cond_1
    goto :goto_0

    .line 347
    :cond_2
    new-instance v1, Ljava/util/TreeMap;

    invoke-virtual {p1}, Lnet/openvpn/ovpn3/DnsOptions;->getServers()Lnet/openvpn/ovpn3/DnsOptions_ServersMap;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/util/TreeMap;-><init>(Ljava/util/Map;)V

    .line 348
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

    .line 349
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/openvpn/ovpn3/DnsServer;

    .line 350
    if-nez v1, :cond_3

    .line 351
    goto :goto_1

    .line 353
    :cond_3
    sget-object v2, Lnet/openvpn/ovpn3/DnsServer$Security;->Yes:Lnet/openvpn/ovpn3/DnsServer$Security;

    invoke-virtual {v1}, Lnet/openvpn/ovpn3/DnsServer;->getDnssec()Lnet/openvpn/ovpn3/DnsServer$Security;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 354
    goto :goto_1

    .line 356
    :cond_4
    sget-object v2, Lnet/openvpn/ovpn3/DnsServer$Transport;->Unset:Lnet/openvpn/ovpn3/DnsServer$Transport;

    invoke-virtual {v1}, Lnet/openvpn/ovpn3/DnsServer;->getTransport()Lnet/openvpn/ovpn3/DnsServer$Transport;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    sget-object v2, Lnet/openvpn/ovpn3/DnsServer$Transport;->Plain:Lnet/openvpn/ovpn3/DnsServer$Transport;

    .line 357
    invoke-virtual {v1}, Lnet/openvpn/ovpn3/DnsServer;->getTransport()Lnet/openvpn/ovpn3/DnsServer$Transport;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 359
    goto :goto_1

    .line 361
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

    .line 362
    if-nez v2, :cond_6

    .line 363
    goto :goto_2

    .line 365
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

    .line 366
    :cond_7
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->dnsServers:Ljava/util/List;

    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsAddress;->getAddress()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 367
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpn3Client;->dnsServers:Ljava/util/List;

    invoke-virtual {v2}, Lnet/openvpn/ovpn3/DnsAddress;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 370
    :cond_8
    goto :goto_2

    .line 371
    :cond_9
    goto :goto_1

    .line 372
    :cond_a
    return v0

    .line 373
    :catchall_0
    move-exception p1

    .line 374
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

    .line 375
    return v0
.end method

.method public tun_builder_set_layer(I)Z
    .locals 1

    .line 281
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

    .line 381
    if-lez p1, :cond_0

    .line 382
    iput p1, p0, Lcom/termux/app/ux/UxOvpn3Client;->mtu:I

    .line 384
    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_proxy_http(Ljava/lang/String;I)Z
    .locals 0

    .line 394
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_proxy_https(Ljava/lang/String;I)Z
    .locals 0

    .line 399
    const/4 p1, 0x0

    return p1
.end method

.method public tun_builder_set_remote_address(Ljava/lang/String;Z)Z
    .locals 0

    .line 286
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_route_metric_default(I)Z
    .locals 0

    .line 304
    const/4 p1, 0x1

    return p1
.end method

.method public tun_builder_set_session_name(Ljava/lang/String;)Z
    .locals 0

    .line 389
    const/4 p1, 0x1

    return p1
.end method
