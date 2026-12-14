.class public Lorg/mozilla/geckoview/IPProtectionController;
.super Ljava/lang/Object;
.source "IPProtectionController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;,
        Lorg/mozilla/geckoview/IPProtectionController$EventListener;,
        Lorg/mozilla/geckoview/IPProtectionController$Delegate;,
        Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;,
        Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;,
        Lorg/mozilla/geckoview/IPProtectionController$Country;,
        Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;,
        Lorg/mozilla/geckoview/IPProtectionController$ProxyState;,
        Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;,
        Lorg/mozilla/geckoview/IPProtectionController$ServiceState;
    }
.end annotation


# static fields
.field private static final ERROR_LOGIN_NEEDED:Ljava/lang/String; = "login_needed"

.field private static final ERROR_NO_AUTH_PROVIDER:Ljava/lang/String; = "no_auth_provider"

.field private static final ERROR_NO_GPI_PROVIDER:Ljava/lang/String; = "no_gpi_provider"

.field private static final ERROR_NO_GPI_TOKEN:Ljava/lang/String; = "no_gpi_token"

.field private static final LOGTAG:Ljava/lang/String; = "IPProtectionController"

.field public static final SERVICE_STATE_READY:I = 0x4

.field public static final SERVICE_STATE_UNAUTHENTICATED:I = 0x2

.field public static final SERVICE_STATE_UNAVAILABLE:I = 0x1

.field public static final SERVICE_STATE_UNINITIALIZED:I


# instance fields
.field private mAuthProvider:Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

.field private mDelegate:Lorg/mozilla/geckoview/IPProtectionController$Delegate;

.field private final mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

.field private mGpiProvider:Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;


# direct methods
.method public static synthetic $r8$lambda$038qXkgWfraVnAsar9V1PJx310o(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->toIPProxyException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAuthProvider(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mAuthProvider:Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$Delegate;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mDelegate:Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmGpiProvider(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mGpiProvider:Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcountriesFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->countriesFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smparseServiceState(Ljava/lang/String;)I
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->parseServiceState(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method constructor <init>()V
    .locals 10

    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 310
    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;-><init>(Lorg/mozilla/geckoview/IPProtectionController;Lorg/mozilla/geckoview/IPProtectionController$EventListener-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    .line 311
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/IPProtectionController;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    const-string v8, "GeckoView:IPProtection:GPI:WarmUp"

    const-string v9, "GeckoView:IPProtection:GPI:RequestToken"

    const-string v2, "GeckoView:IPProtection:IPProtectionService:StateChanged"

    const-string v3, "GeckoView:IPProtection:IPPProxyManager:StateChanged"

    const-string v4, "GeckoView:IPProtection:IPPProxyManager:UsageChanged"

    const-string v5, "GeckoView:IPProtection:ServerList:ListChanged"

    const-string v6, "GeckoView:IPProtection:GetToken"

    const-string v7, "GeckoView:IPProtection:TokenRejected"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v2

    .line 312
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 322
    return-void
.end method

.method private static countriesFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/IPProtectionController$Country;",
            ">;"
        }
    .end annotation

    .line 484
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 485
    const-string v1, "countries"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 486
    if-eqz p0, :cond_0

    .line 487
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    .line 488
    new-instance v4, Lorg/mozilla/geckoview/IPProtectionController$Country;

    invoke-direct {v4, v3}, Lorg/mozilla/geckoview/IPProtectionController$Country;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 487
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 491
    :cond_0
    return-object v0
.end method

.method static synthetic lambda$enroll$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 566
    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;

    if-eqz p0, :cond_0

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    :cond_0
    invoke-direct {v0}, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;-><init>()V

    :goto_0
    return-object v0
.end method

.method static synthetic lambda$getProxyState$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/IPProtectionController$ProxyState;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 504
    if-eqz p0, :cond_0

    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method static synthetic lambda$getServiceState$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Integer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 466
    const-string v0, "state"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->parseServiceState(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private static parseServiceState(Ljava/lang/String;)I
    .locals 5

    .line 56
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "ready"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_1
    const-string v0, "unavailable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :sswitch_2
    const-string v0, "uninitialized"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v3

    goto :goto_1

    :sswitch_3
    const-string v0, "unauthenticated"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :goto_0
    move p0, v4

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 66
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    invoke-direct {p0, v4}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    throw p0

    .line 64
    :pswitch_0
    const/4 p0, 0x4

    return p0

    .line 62
    :pswitch_1
    return v1

    .line 60
    :pswitch_2
    return v2

    .line 58
    :pswitch_3
    return v3

    nop

    :sswitch_data_0
    .sparse-switch
        -0x753d19ca -> :sswitch_3
        -0x663b5165 -> :sswitch_2
        -0x27aa27b0 -> :sswitch_1
        0x675d9a3 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static toIPProxyException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;
    .locals 1

    .line 550
    instance-of v0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    if-eqz v0, :cond_0

    .line 551
    check-cast p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 552
    :cond_0
    const/4 p0, 0x0

    .line 549
    :goto_0
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;->fromErrorString(Ljava/lang/String;)Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public activate()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 516
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/geckoview/IPProtectionController;->activate(ZZLjava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public activate(ZZLjava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 536
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 537
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 538
    const-string v1, "userAction"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 539
    const-string p1, "inPrivateBrowsing"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 540
    if-eqz p3, :cond_0

    .line 541
    const-string p1, "country"

    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 544
    const-string p2, "GeckoView:IPProtection:Activate"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda1;-><init>()V

    .line 545
    const/4 p3, 0x0

    invoke-virtual {p1, p3, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 543
    return-object p1
.end method

.method public deactivate()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 577
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 578
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 579
    const-string v1, "GeckoView:IPProtection:Deactivate"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda1;-><init>()V

    .line 580
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 578
    return-object v0
.end method

.method public enroll()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;",
            ">;"
        }
    .end annotation

    .line 563
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 564
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 565
    const-string v1, "GeckoView:IPProtection:Enroll"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda3;-><init>()V

    .line 566
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 564
    return-object v0
.end method

.method public getAuthProvider()Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;
    .locals 1

    .line 384
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 385
    iget-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mAuthProvider:Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    return-object v0
.end method

.method public getCountryList()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 478
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 479
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 480
    const-string v1, "GeckoView:IPProtection:ServerList:GetCountryList"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 479
    return-object v0
.end method

.method public getDelegate()Lorg/mozilla/geckoview/IPProtectionController$Delegate;
    .locals 1

    .line 354
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 355
    iget-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mDelegate:Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    return-object v0
.end method

.method public getGpiProvider()Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;
    .locals 1

    .line 408
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 409
    iget-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mGpiProvider:Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    return-object v0
.end method

.method public getProxyState()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/IPProtectionController$ProxyState;",
            ">;"
        }
    .end annotation

    .line 501
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 502
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 503
    const-string v1, "GeckoView:IPProtection:IPPProxyManager:GetState"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda2;-><init>()V

    .line 504
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 502
    return-object v0
.end method

.method public getServiceState()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 463
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 464
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 465
    const-string v1, "GeckoView:IPProtection:IPProtectionService:GetState"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda0;-><init>()V

    .line 466
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 464
    return-object v0
.end method

.method public init()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 331
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 332
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:IPProtection:Init"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public notifySignInStateChanged(Z)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 432
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 433
    if-eqz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mAuthProvider:Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    if-nez v0, :cond_0

    .line 434
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "notifySignInStateChanged(true) requires an AuthProvider; call setAuthProvider first"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 438
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 439
    const-string v1, "isSignedIn"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 440
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 441
    const-string v1, "GeckoView:IPProtection:AuthStateChanged"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 440
    return-object p1
.end method

.method public refreshUsage()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 592
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 593
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 594
    const-string v1, "GeckoView:IPProtection:RefreshUsage"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/mozilla/geckoview/IPProtectionController$$ExternalSyntheticLambda1;-><init>()V

    .line 595
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 593
    return-object v0
.end method

.method public setAuthProvider(Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;)V
    .locals 0

    .line 372
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 373
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController;->mAuthProvider:Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    .line 374
    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 0

    .line 342
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 343
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController;->mDelegate:Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    .line 344
    return-void
.end method

.method public setGpiProvider(Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;)V
    .locals 0

    .line 396
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 397
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController;->mGpiProvider:Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    .line 398
    return-void
.end method

.method public uninit()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 451
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 452
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:IPProtection:Uninit"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method
