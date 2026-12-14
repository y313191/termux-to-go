.class public Lorg/mozilla/geckoview/WebExtensionController;
.super Ljava/lang/Object;
.source "WebExtensionController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;,
        Lorg/mozilla/geckoview/WebExtensionController$Message;,
        Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$Internals;,
        Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;,
        Lorg/mozilla/geckoview/WebExtensionController$EnableSource;,
        Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;,
        Lorg/mozilla/geckoview/WebExtensionController$EnableSources;,
        Lorg/mozilla/geckoview/WebExtensionController$InstallationMethod;,
        Lorg/mozilla/geckoview/WebExtensionController$DelegateController;
    }
.end annotation


# static fields
.field public static final INSTALLATION_METHOD_FROM_FILE:Ljava/lang/String; = "install-from-file"

.field public static final INSTALLATION_METHOD_MANAGER:Ljava/lang/String; = "manager"

.field public static final INSTALLATION_METHOD_ONBOARDING:Ljava/lang/String; = "onboarding"

.field public static final INSTALLATION_METHOD_RTAMO:Ljava/lang/String; = "rtamo"

.field private static final LOGTAG:Ljava/lang/String; = "WebExtension"


# instance fields
.field private mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

.field private mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

.field final mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

.field private final mDownloads:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/geckoview/WebExtension$Download;",
            ">;"
        }
    .end annotation
.end field

.field private mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

.field private mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

.field private mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

.field private final mListener:Lorg/mozilla/geckoview/WebExtension$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/WebExtension$Listener<",
            "Lorg/mozilla/geckoview/WebExtension$TabDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingDownload:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingMessages:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingNewTab:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;


# direct methods
.method public static synthetic $r8$lambda$0I7jWsDsAz1Dc-LgPHfIsuM0V3k(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$installBuiltIn$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$EFbL9jJ5422BVWLgbQhY2If8fEc(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->listFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ElxZmOSRqELUsOxhL57XFvc-9tA(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$ensureBuiltIn$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OS5K2DY4IrshrQqOhahfBPib_Vg(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$disable$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$PZYPWhZppMM_q89u9MFk7AiZQGw(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$newTab$0(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$PojBM3Zj1VwhoEtBhfr2j2IOk0c(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$enable$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Ri3XX_dV7M1UQ-U8R_Rfb_4-vTg(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$update$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$chZqAVmHTX33oHwWIC8D-kN8aiA(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$setAllowedInPrivateBrowsing$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$dYm5HSs5BidQjvvaSZ0_Qzqk8nM(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$addOptionalPermissions$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fm8EIN3-EqGchhsa7KOyfT_XH7Y(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$handleMessage$0(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oFY9b_DVRdxazIMZ9Gw33cIGu1o(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$uninstall$0(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qqEOXzOXCCllREy9V6haLDE_9yk(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$removeOptionalPermissions$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yodSLcHGX_ynqvQAXetgoKELudc(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$install$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmListener(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingBrowsingData(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/gecko/MultiMap;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingDownload(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/gecko/MultiMap;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lorg/mozilla/gecko/MultiMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingNewTab(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/gecko/MultiMap;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lorg/mozilla/gecko/MultiMap;

    return-object p0
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 2

    .line 1054
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;-><init>(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    .line 127
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$Internals;

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/WebExtensionController$Internals;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtensionController$Internals-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 242
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$1;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 1055
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 1056
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    .line 1057
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lorg/mozilla/gecko/MultiMap;

    .line 1058
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    .line 1059
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lorg/mozilla/gecko/MultiMap;

    .line 1060
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->setObserver(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;)V

    .line 1061
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    .line 1062
    return-void
.end method

.method private actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;
    .locals 0

    .line 1857
    if-nez p2, :cond_0

    .line 1858
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object p1

    return-object p1

    .line 1861
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object p1

    return-object p1
.end method

.method private actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V
    .locals 4

    .line 1868
    if-nez p2, :cond_0

    .line 1869
    return-void

    .line 1872
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, v0}, Lorg/mozilla/geckoview/WebExtensionController;->actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object v0

    .line 1873
    if-nez v0, :cond_1

    .line 1874
    return-void

    .line 1877
    :cond_1
    new-instance v1, Lorg/mozilla/geckoview/WebExtension$Action;

    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1878
    const-string v3, "action"

    invoke-virtual {v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    invoke-direct {v1, p3, v2, p2}, Lorg/mozilla/geckoview/WebExtension$Action;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1879
    const/4 v2, 0x1

    if-ne p3, v2, :cond_2

    .line 1880
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, p2, p1, v1}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onBrowserAction(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$Action;)V

    goto :goto_0

    .line 1881
    :cond_2
    const/4 v2, 0x2

    if-ne p3, v2, :cond_3

    .line 1882
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, p2, p1, v1}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onPageAction(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$Action;)V

    .line 1884
    :cond_3
    :goto_0
    return-void
.end method

.method private browsingDataClear(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4

    .line 1482
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    move-result-object v0

    .line 1483
    if-nez v0, :cond_0

    .line 1484
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1485
    return-void

    .line 1488
    :cond_0
    iget-object p2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "since"

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 1489
    iget-object p2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v3, "dataType"

    invoke-virtual {p2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1492
    const-string v3, "downloads"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1493
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearDownloads(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1494
    :cond_1
    const-string v3, "formData"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1495
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearFormData(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1496
    :cond_2
    const-string v3, "history"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1497
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearHistory(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1498
    :cond_3
    const-string v3, "passwords"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1499
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearPasswords(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1504
    :goto_0
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1505
    return-void

    .line 1501
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Illegal clear data type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private connect(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V
    .locals 2

    .line 1783
    const-wide/16 v0, -0x1

    cmp-long v0, p2, v0

    if-nez v0, :cond_0

    .line 1784
    iget-object p1, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string p2, "Missing portId."

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1785
    return-void

    .line 1788
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Port;

    invoke-direct {v0, p1, p2, p3, p5}, Lorg/mozilla/geckoview/WebExtension$Port;-><init>(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtension$MessageSender;)V

    .line 1790
    iget-object p2, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    invoke-direct {p0, p1, p5, p2}, Lorg/mozilla/geckoview/WebExtensionController;->getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object p2

    .line 1791
    if-nez p2, :cond_1

    .line 1792
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    new-instance p3, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    iget-object v0, p5, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    iget-object p5, p5, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p3, p1, v0, p5}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    invoke-virtual {p2, p3, p4}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1794
    return-void

    .line 1797
    :cond_1
    invoke-interface {p2, v0}, Lorg/mozilla/geckoview/WebExtension$MessageDelegate;->onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 1798
    iget-object p1, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 1799
    return-void
.end method

.method private extensionFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 1830
    const-string v0, "extensionId"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1831
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->get(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private fromBundle(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$MessageSender;
    .locals 11

    .line 1664
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1666
    return-object v0

    .line 1669
    :cond_0
    const-string v1, "envType"

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1672
    const-string v2, "content_child"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    .line 1673
    const/4 v1, 0x2

    move v9, v1

    goto :goto_0

    .line 1674
    :cond_1
    const-string v2, "addon_child"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1676
    move v9, v4

    goto :goto_0

    .line 1678
    :cond_2
    move v9, v3

    .line 1681
    :goto_0
    if-nez v9, :cond_3

    .line 1686
    return-object v0

    .line 1689
    :cond_3
    const-string v1, "url"

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1691
    if-eqz p3, :cond_9

    if-ne v9, v4, :cond_4

    goto :goto_3

    .line 1699
    :cond_4
    nop

    .line 1700
    const-string v2, "frameId"

    invoke-virtual {p2, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_5

    invoke-virtual {p2, v2, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-eq v5, v6, :cond_5

    move v5, v4

    goto :goto_1

    :cond_5
    move v5, v3

    .line 1701
    :goto_1
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    .line 1702
    if-eqz v5, :cond_8

    if-nez v1, :cond_6

    goto :goto_2

    .line 1713
    :cond_6
    invoke-virtual {p2, v2, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    if-nez p2, :cond_7

    move v3, v4

    :cond_7
    move v10, v3

    goto :goto_4

    .line 1710
    :cond_8
    :goto_2
    return-object v0

    .line 1693
    :cond_9
    :goto_3
    move v10, v4

    .line 1716
    :goto_4
    new-instance p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;

    move-object v5, p2

    move-object v6, p1

    move-object v7, p3

    invoke-direct/range {v5 .. v10}, Lorg/mozilla/geckoview/WebExtension$MessageSender;-><init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;IZ)V

    return-object p2
.end method

.method private getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;
    .locals 4

    .line 1723
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    iget-wide v0, v0, Lorg/mozilla/geckoview/WebExtension;->flags:J

    const-wide/16 v2, 0x1

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget v0, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    .line 1725
    const-string p1, "This NativeApp can\'t receive messages from Content Scripts."

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1726
    return-object v1

    .line 1729
    :cond_0
    nop

    .line 1731
    iget-object p3, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz p3, :cond_1

    .line 1732
    iget-object p3, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1735
    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object p3

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 1736
    invoke-virtual {p3, p2, p1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object v1

    goto :goto_0

    .line 1737
    :cond_1
    iget p3, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    const/4 v0, 0x1

    if-ne p3, v0, :cond_2

    .line 1738
    iget-object p3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    invoke-virtual {p3, p2, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object v1

    .line 1741
    :cond_2
    :goto_0
    return-object v1
.end method

.method static getMenu(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension$Menu;",
            ">;>;"
        }
    .end annotation

    .line 1889
    const/4 p0, 0x0

    return-object p0
.end method

.method private getSettings(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 1

    .line 1466
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    move-result-object v0

    .line 1467
    if-nez v0, :cond_0

    .line 1468
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1469
    return-void

    .line 1472
    :cond_0
    nop

    .line 1473
    invoke-interface {v0}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onGetSettings()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1474
    if-nez p2, :cond_1

    .line 1475
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string p2, "browsingData.settings is not supported"

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1476
    return-void

    .line 1478
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1479
    return-void
.end method

.method private installPromptRequest(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 5

    .line 1218
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 1219
    const-string v1, "WebExtension"

    if-eqz v0, :cond_3

    .line 1220
    const-string v2, "webExtensionId"

    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1221
    const-string v2, "locationURI"

    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 1230
    :cond_0
    new-instance v2, Lorg/mozilla/geckoview/WebExtension;

    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v2, v3, v0}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1232
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v0, :cond_1

    .line 1233
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Tried to install extension "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, v2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " but no delegate is registered"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1235
    return-void

    .line 1238
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 1241
    const-string v1, "permissions"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1242
    const-string v3, "origins"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 1243
    const-string v4, "dataCollectionPermissions"

    invoke-virtual {p1, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1239
    invoke-interface {v0, v2, v1, v3, p1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onInstallPromptRequest(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1245
    if-nez p1, :cond_2

    .line 1246
    return-void

    .line 1249
    :cond_2
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda10;-><init>()V

    .line 1250
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1249
    invoke-interface {p2, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1260
    return-void

    .line 1226
    :cond_3
    :goto_0
    const-string p1, "Missing webExtensionId or locationURI"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1227
    return-void
.end method

.method private synthetic lambda$addOptionalPermissions$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 786
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$closeTab$0(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1636
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_0

    .line 1637
    const/4 p0, 0x0

    return-object p0

    .line 1639
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "tabs.remove is not supported"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$disable$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 987
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$download$0(Lorg/mozilla/geckoview/WebExtension$DownloadInitData;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1532
    if-eqz p0, :cond_0

    .line 1537
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->initData:Lorg/mozilla/geckoview/WebExtension$Download$Info;

    .line 1538
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtension$Download;->downloadInfoToBundle(Lorg/mozilla/geckoview/WebExtension$Download$Info;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 1539
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->download:Lorg/mozilla/geckoview/WebExtension$Download;

    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$Download;->id:I

    const-string v1, "id"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 1541
    return-object v0

    .line 1533
    :cond_0
    const-string p0, "WebExtension"

    const-string v0, "onDownload returned invalid null value"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1534
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "downloads.download is not supported"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$enable$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 963
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$ensureBuiltIn$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 884
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$getSettings$0(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1478
    invoke-virtual {p0}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$handleMessage$0(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 7

    .line 1143
    const-string v0, "GeckoView:WebExtension:NewTab"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1144
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->newTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1145
    return-void

    .line 1146
    :cond_0
    const-string v0, "GeckoView:WebExtension:UpdateTab"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1147
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->updateTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1148
    return-void

    .line 1149
    :cond_1
    const-string v0, "GeckoView:WebExtension:CloseTab"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1150
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->closeTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1151
    return-void

    .line 1152
    :cond_2
    const-string v0, "GeckoView:BrowserAction:Update"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 1153
    invoke-direct {p0, p2, p6, v1}, Lorg/mozilla/geckoview/WebExtensionController;->actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 1154
    return-void

    .line 1155
    :cond_3
    const-string v0, "GeckoView:PageAction:Update"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_4

    .line 1156
    invoke-direct {p0, p2, p6, v2}, Lorg/mozilla/geckoview/WebExtensionController;->actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 1157
    return-void

    .line 1158
    :cond_4
    const-string v0, "GeckoView:BrowserAction:OpenPopup"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1159
    invoke-direct {p0, p2, p6, v1}, Lorg/mozilla/geckoview/WebExtensionController;->openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 1160
    return-void

    .line 1161
    :cond_5
    const-string v0, "GeckoView:PageAction:OpenPopup"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1162
    invoke-direct {p0, p2, p6, v2}, Lorg/mozilla/geckoview/WebExtensionController;->openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 1163
    return-void

    .line 1164
    :cond_6
    const-string v0, "GeckoView:WebExtension:OpenOptionsPage"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1165
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->openOptionsPage(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1166
    return-void

    .line 1167
    :cond_7
    const-string v0, "GeckoView:BrowsingData:GetSettings"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1168
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->getSettings(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1169
    return-void

    .line 1170
    :cond_8
    const-string v0, "GeckoView:BrowsingData:Clear"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1171
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->browsingDataClear(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1172
    return-void

    .line 1173
    :cond_9
    const-string v0, "GeckoView:WebExtension:Download"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1174
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->download(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1175
    return-void

    .line 1176
    :cond_a
    const-string v0, "GeckoView:WebExtension:OptionalPrompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1177
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->optionalPrompt(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1178
    return-void

    .line 1183
    :cond_b
    const-string v0, "nativeApp"

    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1184
    if-nez v2, :cond_c

    .line 1188
    const-string p1, "Missing nativeApp parameter."

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1189
    return-void

    .line 1192
    :cond_c
    const-string v0, "sender"

    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 1193
    nop

    .line 1194
    invoke-direct {p0, p6, v1, p5}, Lorg/mozilla/geckoview/WebExtensionController;->fromBundle(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$MessageSender;

    move-result-object v6

    .line 1195
    if-nez v6, :cond_e

    .line 1196
    if-eqz p4, :cond_d

    .line 1204
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Could not find recipient for "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1206
    :cond_d
    return-void

    .line 1209
    :cond_e
    const-string p4, "GeckoView:WebExtension:Connect"

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_f

    .line 1210
    const-string p1, "portId"

    const-wide/16 p4, -0x1

    invoke-virtual {p3, p1, p4, p5}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    move-object v1, p0

    move-object v5, p2

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/WebExtensionController;->connect(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V

    goto :goto_0

    .line 1211
    :cond_f
    const-string p3, "GeckoView:WebExtension:Message"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 1212
    invoke-direct {p0, v2, p2, v6}, Lorg/mozilla/geckoview/WebExtensionController;->message(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V

    .line 1214
    :cond_10
    :goto_0
    return-void
.end method

.method private synthetic lambda$install$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 666
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$installBuiltIn$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 848
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$installPromptRequest$0(Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1252
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1253
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPermissionsGranted:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "allow"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1254
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPrivateModeGranted:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "privateBrowsingAllowed"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1255
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isTechnicalAndInteractionDataGranted:Ljava/lang/Boolean;

    .line 1257
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    .line 1255
    const-string v1, "isTechnicalAndInteractionDataGranted"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1258
    return-object v0
.end method

.method private synthetic lambda$newTab$0(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1584
    if-nez p2, :cond_0

    .line 1585
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 1588
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1592
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {p2, v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V

    .line 1593
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 1589
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Must use an unopened GeckoSession instance"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$optionalPrompt$0(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1319
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1320
    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/AllowOrDeny;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-string v1, "allow"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1321
    return-object v0
.end method

.method private synthetic lambda$removeOptionalPermissions$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 816
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$setAllowedInPrivateBrowsing$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 756
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$uninstall$0(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 907
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private synthetic lambda$update$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1049
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$updatePrompt$0(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1286
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1287
    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/AllowOrDeny;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-string v1, "allow"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1288
    return-object v0
.end method

.method static synthetic lambda$updateTab$0(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1614
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_0

    .line 1615
    const/4 p0, 0x0

    return-object p0

    .line 1617
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "tabs.update is not supported"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private listFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 992
    const-string v0, "extensions"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 993
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 995
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 996
    new-instance v4, Lorg/mozilla/geckoview/WebExtension;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v4, v5, v3}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 997
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/WebExtensionController;->registerWebExtension(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 995
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1000
    :cond_0
    return-object v0
.end method

.method private message(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V
    .locals 3

    .line 1803
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 1807
    :try_start_0
    iget-object v1, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v1}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "data"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1811
    nop

    .line 1813
    invoke-direct {p0, p1, p3, v0}, Lorg/mozilla/geckoview/WebExtensionController;->getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object v2

    .line 1814
    if-nez v2, :cond_0

    .line 1815
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    iget-object v2, p3, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    iget-object v2, v2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    iget-object p3, p3, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v1, p1, v2, p3}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    invoke-virtual {v0, v1, p2}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1817
    return-void

    .line 1820
    :cond_0
    invoke-interface {v2, p1, v1, p3}, Lorg/mozilla/geckoview/WebExtension$MessageDelegate;->onMessage(Ljava/lang/String;Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$MessageSender;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1821
    if-nez p1, :cond_1

    .line 1822
    const/4 p1, 0x0

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 1823
    return-void

    .line 1826
    :cond_1
    invoke-interface {v0, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1827
    return-void

    .line 1808
    :catch_0
    move-exception p1

    .line 1809
    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1810
    return-void
.end method

.method private onDisabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1368
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1369
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1370
    return-void

    .line 1373
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1374
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1375
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onDisabled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1376
    return-void
.end method

.method private onDisabledProcessSpawning()V
    .locals 2

    .line 1456
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    if-nez v0, :cond_0

    .line 1457
    const-string v0, "WebExtension"

    const-string v1, "no extension process delegate registered"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1458
    return-void

    .line 1461
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    invoke-interface {v0}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;->onDisabledProcessSpawning()V

    .line 1462
    return-void
.end method

.method private onDisabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1346
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1347
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1348
    return-void

    .line 1351
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1352
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1353
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onDisabling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1354
    return-void
.end method

.method private onEnabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1390
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1391
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1392
    return-void

    .line 1395
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1396
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1397
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onEnabled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1398
    return-void
.end method

.method private onEnabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1379
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1380
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1381
    return-void

    .line 1384
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1385
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1386
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onEnabling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1387
    return-void
.end method

.method private onInstallationFailed(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6

    .line 1326
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1327
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1328
    return-void

    .line 1331
    :cond_0
    const-string v0, "error"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 1332
    const-string v1, "extension"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 1333
    nop

    .line 1334
    const-string v2, "addonId"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1335
    const-string v3, "addonName"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1336
    const-string v4, "addonVersion"

    invoke-virtual {p1, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1338
    if-eqz v1, :cond_1

    .line 1339
    new-instance v4, Lorg/mozilla/geckoview/WebExtension;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v4, v5, v1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    .line 1338
    :cond_1
    const/4 v4, 0x0

    .line 1341
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    new-instance v5, Lorg/mozilla/geckoview/WebExtension$InstallException;

    invoke-direct {v5, v0, v2, v3, p1}, Lorg/mozilla/geckoview/WebExtension$InstallException;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v4, v5}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstallationFailed(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$InstallException;)V

    .line 1343
    return-void
.end method

.method private onInstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1434
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1435
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1436
    return-void

    .line 1439
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1440
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1441
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstalled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1442
    return-void
.end method

.method private onInstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1423
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1424
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1425
    return-void

    .line 1428
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1429
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1430
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstalling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1431
    return-void
.end method

.method private onOptionalPermissionsChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1357
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1358
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1359
    return-void

    .line 1362
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1363
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1364
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onOptionalPermissionsChanged(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1365
    return-void
.end method

.method private onReady(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1445
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1446
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1447
    return-void

    .line 1450
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1451
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1452
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onReady(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1453
    return-void
.end method

.method private onUninstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1412
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1413
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1414
    return-void

    .line 1417
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1418
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1419
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onUninstalled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1420
    return-void
.end method

.method private onUninstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1401
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1402
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1403
    return-void

    .line 1406
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1407
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1408
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onUninstalling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1409
    return-void
.end method

.method private openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V
    .locals 3

    .line 1838
    if-nez p2, :cond_0

    .line 1839
    return-void

    .line 1842
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Action;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1843
    const-string v2, "action"

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    invoke-direct {v0, p3, v1, p2}, Lorg/mozilla/geckoview/WebExtension$Action;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1844
    iget-object p3, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "popupUri"

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1846
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p1}, Lorg/mozilla/geckoview/WebExtensionController;->actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object p1

    .line 1847
    if-nez p1, :cond_1

    .line 1848
    return-void

    .line 1851
    :cond_1
    invoke-interface {p1, p2, v0}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onOpenPopup(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$Action;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1852
    invoke-virtual {v0, p1, p3}, Lorg/mozilla/geckoview/WebExtension$Action;->openPopup(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;)V

    .line 1853
    return-void
.end method

.method private optionalPrompt(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4

    .line 1293
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v0, :cond_0

    .line 1294
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Tried to request optional permissions for extension "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " but no delegate is registered"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WebExtension"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1299
    return-void

    .line 1302
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1303
    const-string v1, "permissions"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1304
    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    const-string v3, "origins"

    invoke-virtual {v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1305
    iget-object v3, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1306
    invoke-virtual {v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    const-string v3, "data_collection"

    invoke-virtual {v1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1308
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 1309
    invoke-interface {v3, p2, v0, v2, v1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onOptionalPrompt(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1312
    if-nez p2, :cond_1

    .line 1313
    return-void

    .line 1316
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda15;-><init>()V

    .line 1317
    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1316
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1323
    return-void
.end method

.method private updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 1263
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 1264
    const-string v2, "extension"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1265
    const-string v1, "newPermissions"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1266
    const-string v2, "newOrigins"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1267
    nop

    .line 1268
    const-string v3, "newDataCollectionPermissions"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1270
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v3, :cond_0

    .line 1271
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Tried to update extension "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, v0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " but no delegate is registered"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WebExtension"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1272
    return-void

    .line 1275
    :cond_0
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 1276
    invoke-interface {v3, v0, v1, v2, p1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onUpdatePrompt(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1279
    if-nez p1, :cond_1

    .line 1280
    return-void

    .line 1283
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda13;-><init>()V

    .line 1284
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1283
    invoke-interface {p2, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1290
    return-void
.end method


# virtual methods
.method public addOptionalPermissions(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 777
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 778
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 779
    const-string v1, "extensionId"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 780
    const-string p1, "permissions"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 781
    const-string p1, "origins"

    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 782
    const-string p1, "dataCollectionPermissions"

    invoke-virtual {v0, p1, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 784
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 785
    const-string p2, "GeckoView:WebExtension:AddOptionalPermissions"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 786
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 787
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 784
    return-object p1
.end method

.method closeTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2

    .line 1623
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1624
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;

    move-result-object v0

    .line 1627
    if-eqz v0, :cond_0

    .line 1628
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, p2, v1}, Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;->onCloseTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1630
    :cond_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->deny()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1633
    :goto_0
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda14;-><init>()V

    .line 1634
    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1633
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1642
    return-void
.end method

.method public createDownload(I)Lorg/mozilla/geckoview/WebExtension$Download;
    .locals 2

    .line 1902
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-gez v0, :cond_0

    .line 1905
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Download;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Download;-><init>(I)V

    .line 1906
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1908
    return-object v0

    .line 1903
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Download with this id already exists"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public disable(Lorg/mozilla/geckoview/WebExtension;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 980
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 981
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 982
    const-string v1, "webExtensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 983
    const-string p1, "source"

    invoke-static {p2}, Lorg/mozilla/geckoview/WebExtensionController$EnableSource;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 985
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 986
    const-string p2, "GeckoView:WebExtension:Disable"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda18;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda18;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 987
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 988
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 985
    return-object p1
.end method

.method public disableExtensionProcessSpawning()V
    .locals 3

    .line 599
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:WebExtension:DisableProcessSpawning"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 600
    return-void
.end method

.method download(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    .line 1511
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getDownloadDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;

    move-result-object v0

    .line 1512
    if-nez v0, :cond_0

    .line 1513
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1514
    return-void

    .line 1517
    :cond_0
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v2, "options"

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 1519
    nop

    .line 1520
    invoke-static {v1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest;

    move-result-object v1

    .line 1522
    nop

    .line 1523
    invoke-interface {v0, p2, v1}, Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;->onDownload(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$DownloadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1524
    if-nez p2, :cond_1

    .line 1525
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string p2, "downloads.download is not supported"

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1526
    return-void

    .line 1529
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda8;-><init>()V

    .line 1530
    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1529
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1543
    return-void
.end method

.method public enable(Lorg/mozilla/geckoview/WebExtension;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 956
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 957
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 958
    const-string v1, "webExtensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 959
    const-string p1, "source"

    invoke-static {p2}, Lorg/mozilla/geckoview/WebExtensionController$EnableSource;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 961
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 962
    const-string p2, "GeckoView:WebExtension:Enable"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda19;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda19;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 963
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 964
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 961
    return-object p1
.end method

.method public enableExtensionProcessSpawning()V
    .locals 3

    .line 584
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:WebExtension:EnableProcessSpawning"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 585
    return-void
.end method

.method public ensureBuiltIn(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 876
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 877
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 878
    const-string v1, "locationUri"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 879
    const-string p1, "webExtensionId"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 881
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 882
    const-string p2, "GeckoView:WebExtension:EnsureBuiltIn"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;-><init>()V

    .line 883
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 886
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 881
    return-object p1
.end method

.method public getPromptDelegate()Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;
    .locals 1

    .line 457
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    return-object v0
.end method

.method handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 9

    .line 1079
    new-instance v3, Lorg/mozilla/geckoview/WebExtensionController$Message;

    invoke-direct {v3, p1, p2, p3, p4}, Lorg/mozilla/geckoview/WebExtensionController$Message;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1081
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebExtension"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1084
    :try_start_0
    const-string v0, "GeckoView:WebExtension:InstallPrompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1085
    invoke-direct {p0, p2, p3}, Lorg/mozilla/geckoview/WebExtensionController;->installPromptRequest(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 1086
    return-void

    .line 1087
    :cond_0
    const-string v0, "GeckoView:WebExtension:UpdatePrompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1088
    invoke-direct {p0, p2, p3}, Lorg/mozilla/geckoview/WebExtensionController;->updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 1089
    return-void

    .line 1090
    :cond_1
    const-string v0, "GeckoView:WebExtension:DebuggerListUpdated"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1091
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    if-eqz p2, :cond_2

    .line 1092
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    invoke-interface {p2}, Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;->onExtensionListUpdated()V

    .line 1094
    :cond_2
    return-void

    .line 1095
    :cond_3
    const-string v0, "GeckoView:WebExtension:OnDisabling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1096
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabling(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1097
    return-void

    .line 1098
    :cond_4
    const-string v0, "GeckoView:WebExtension:OnOptionalPermissionsChanged"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1099
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onOptionalPermissionsChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1100
    return-void

    .line 1101
    :cond_5
    const-string v0, "GeckoView:WebExtension:OnDisabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1102
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabled(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1103
    return-void

    .line 1104
    :cond_6
    const-string v0, "GeckoView:WebExtension:OnEnabling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1105
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onEnabling(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1106
    return-void

    .line 1107
    :cond_7
    const-string v0, "GeckoView:WebExtension:OnEnabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1108
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onEnabled(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1109
    return-void

    .line 1110
    :cond_8
    const-string v0, "GeckoView:WebExtension:OnUninstalling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1111
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onUninstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1112
    return-void

    .line 1113
    :cond_9
    const-string v0, "GeckoView:WebExtension:OnUninstalled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1114
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onUninstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1115
    return-void

    .line 1116
    :cond_a
    const-string v0, "GeckoView:WebExtension:OnInstalling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1117
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1118
    return-void

    .line 1119
    :cond_b
    const-string v0, "GeckoView:WebExtension:OnInstalled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1120
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1121
    return-void

    .line 1122
    :cond_c
    const-string v0, "GeckoView:WebExtension:OnDisabledProcessSpawning"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1123
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabledProcessSpawning()V

    .line 1124
    return-void

    .line 1125
    :cond_d
    const-string v0, "GeckoView:WebExtension:OnInstallationFailed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1126
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstallationFailed(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1127
    return-void

    .line 1128
    :cond_e
    const-string v0, "GeckoView:WebExtension:OnReady"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1129
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onReady(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_0
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1130
    return-void

    .line 1138
    :cond_f
    nop

    .line 1140
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->extensionFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v7

    new-instance v8, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1141
    invoke-virtual {v7, v8}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 1215
    return-void

    .line 1132
    :catch_0
    move-exception p2

    .line 1133
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unexpected invalid bundle data on event "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {v1, p4, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1134
    if-eqz p3, :cond_10

    .line 1135
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Unexpected invalid WebExtensions metaData on event "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1137
    :cond_10
    return-void
.end method

.method public install(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 707
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 708
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/WebExtensionController;->install(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public install(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 655
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 656
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;-><init>()V

    .line 657
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 658
    const-string v2, "locationUri"

    invoke-virtual {v1, v2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 659
    const-string p1, "installId"

    iget-object v2, v0, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;->installId:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 660
    const-string p1, "installMethod"

    invoke-virtual {v1, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 663
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 664
    const-string p2, "GeckoView:WebExtension:Install"

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda21;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda21;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;-><init>()V

    .line 665
    invoke-virtual {p1, p2, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 668
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 669
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->setCancellationDelegate(Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;)V

    .line 670
    return-object p1
.end method

.method public installBuiltIn(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 841
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 842
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 843
    const-string v1, "locationUri"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 845
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 846
    const-string v1, "GeckoView:WebExtension:InstallBuiltIn"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;-><init>()V

    .line 847
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 850
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 845
    return-object p1
.end method

.method public list()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;>;"
        }
    .end annotation

    .line 1014
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 1015
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 1016
    const-string v1, "GeckoView:WebExtension:List"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 1017
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 1015
    return-object v0
.end method

.method newTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4

    .line 1561
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1563
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v1, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/WebExtension$TabDelegate;

    .line 1564
    new-instance v2, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;

    .line 1565
    const-string v3, "createProperties"

    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-direct {v2, v0}, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1568
    if-eqz v1, :cond_1

    .line 1569
    invoke-interface {v1, p2, v2}, Lorg/mozilla/geckoview/WebExtension$TabDelegate;->onNewTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1575
    if-nez p2, :cond_0

    .line 1576
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 1577
    return-void

    .line 1580
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "newSessionId"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1581
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;)V

    .line 1582
    invoke-virtual {p2, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1581
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1595
    return-void

    .line 1571
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1572
    return-void
.end method

.method openOptionsPage(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 1

    .line 1546
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1547
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/WebExtension$TabDelegate;

    .line 1549
    if-eqz v0, :cond_0

    .line 1550
    invoke-interface {v0, p2}, Lorg/mozilla/geckoview/WebExtension$TabDelegate;->onOpenOptionsPage(Lorg/mozilla/geckoview/WebExtension;)V

    goto :goto_0

    .line 1552
    :cond_0
    iget-object p2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string v0, "runtime.openOptionsPage is not supported"

    invoke-interface {p2, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1555
    :goto_0
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 1556
    return-void
.end method

.method registerWebExtension(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension;
    .locals 2

    .line 1065
    if-eqz p1, :cond_0

    .line 1066
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->update(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1068
    :cond_0
    return-object p1
.end method

.method releasePendingMessages(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "releasePendingMessages: extension="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " nativeApp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebExtension"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-direct {v1, p2, p1, p3}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 156
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/MultiMap;->remove(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 157
    if-nez p1, :cond_0

    .line 158
    return-void

    .line 161
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/geckoview/WebExtensionController$Message;

    .line 162
    iget-object p3, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->event:Ljava/lang/String;

    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v1, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0, p3, v0, v1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 164
    goto :goto_0

    .line 165
    :cond_1
    return-void
.end method

.method public removeOptionalPermissions(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 807
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 808
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 809
    const-string v1, "extensionId"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 810
    const-string p1, "permissions"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 811
    const-string p1, "origins"

    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 812
    const-string p1, "dataCollectionPermissions"

    invoke-virtual {v0, p1, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 814
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 815
    const-string p2, "GeckoView:WebExtension:RemoveOptionalPermissions"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda20;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda20;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 816
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 817
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 814
    return-object p1
.end method

.method public setAddonManagerDelegate(Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;)V
    .locals 13

    .line 516
    if-nez p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-eqz v0, :cond_0

    .line 517
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    const-string v11, "GeckoView:WebExtension:OnInstalled"

    const-string v12, "GeckoView:WebExtension:OnReady"

    const-string v2, "GeckoView:WebExtension:OnOptionalPermissionsChanged"

    const-string v3, "GeckoView:WebExtension:OnDisabling"

    const-string v4, "GeckoView:WebExtension:OnDisabled"

    const-string v5, "GeckoView:WebExtension:OnEnabling"

    const-string v6, "GeckoView:WebExtension:OnEnabled"

    const-string v7, "GeckoView:WebExtension:OnUninstalling"

    const-string v8, "GeckoView:WebExtension:OnUninstalled"

    const-string v9, "GeckoView:WebExtension:OnInstalling"

    const-string v10, "GeckoView:WebExtension:OnInstallationFailed"

    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v2

    .line 518
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    .line 531
    :cond_0
    if-eqz p1, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_1

    .line 532
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    const-string v11, "GeckoView:WebExtension:OnInstalled"

    const-string v12, "GeckoView:WebExtension:OnReady"

    const-string v2, "GeckoView:WebExtension:OnOptionalPermissionsChanged"

    const-string v3, "GeckoView:WebExtension:OnDisabling"

    const-string v4, "GeckoView:WebExtension:OnDisabled"

    const-string v5, "GeckoView:WebExtension:OnEnabling"

    const-string v6, "GeckoView:WebExtension:OnEnabled"

    const-string v7, "GeckoView:WebExtension:OnUninstalling"

    const-string v8, "GeckoView:WebExtension:OnUninstalled"

    const-string v9, "GeckoView:WebExtension:OnInstalling"

    const-string v10, "GeckoView:WebExtension:OnInstallationFailed"

    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v2

    .line 533
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 548
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 549
    return-void
.end method

.method public setAllowedInPrivateBrowsing(Lorg/mozilla/geckoview/WebExtension;Z)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "Z)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 749
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 750
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 751
    const-string v1, "extensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 752
    const-string p1, "allowed"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 754
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 755
    const-string p2, "GeckoView:WebExtension:SetPBAllowed"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda11;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda11;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 756
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 757
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 754
    return-object p1
.end method

.method public setDebuggerDelegate(Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;)V
    .locals 3

    .line 496
    const-string v0, "GeckoView:WebExtension:DebuggerListUpdated"

    if-nez p1, :cond_0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    if-eqz v1, :cond_0

    .line 497
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 498
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    .line 499
    :cond_0
    if-eqz p1, :cond_1

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    if-nez v1, :cond_1

    .line 500
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 501
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 504
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    .line 505
    return-void
.end method

.method public setExtensionProcessDelegate(Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;)V
    .locals 3

    .line 560
    const-string v0, "GeckoView:WebExtension:OnDisabledProcessSpawning"

    if-nez p1, :cond_0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    if-eqz v1, :cond_0

    .line 561
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 562
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    .line 564
    :cond_0
    if-eqz p1, :cond_1

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    if-nez v1, :cond_1

    .line 565
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 566
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 569
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    .line 570
    return-void
.end method

.method public setPromptDelegate(Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;)V
    .locals 5

    .line 469
    const-string v0, "GeckoView:WebExtension:OptionalPrompt"

    const-string v1, "GeckoView:WebExtension:UpdatePrompt"

    const-string v2, "GeckoView:WebExtension:InstallPrompt"

    if-nez p1, :cond_0

    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-eqz v3, :cond_0

    .line 470
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v2, v1, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 471
    invoke-virtual {v3, v4, v0}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    .line 476
    :cond_0
    if-eqz p1, :cond_1

    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v3, :cond_1

    .line 477
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    filled-new-array {v2, v1, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 478
    invoke-virtual {v3, v4, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 485
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 486
    return-void
.end method

.method public setTabActive(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 2

    .line 1652
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1653
    const-string v1, "active"

    invoke-virtual {v0, v1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1654
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:WebExtension:SetTabActive"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1655
    return-void
.end method

.method public uninstall(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 901
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 902
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 903
    const-string v1, "webExtensionId"

    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 905
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    .line 906
    const-string v2, "GeckoView:WebExtension:Uninstall"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda9;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;)V

    .line 907
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 905
    return-object p1
.end method

.method unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2

    .line 1658
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->remove(Ljava/lang/String;)V

    .line 1659
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1660
    return-void
.end method

.method public update(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 1042
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 1043
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1044
    const-string v1, "webExtensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1046
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 1047
    const-string v1, "GeckoView:WebExtension:Update"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;-><init>()V

    .line 1048
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 1051
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1046
    return-object p1
.end method

.method updateTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 5

    .line 1598
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1599
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;

    move-result-object v0

    .line 1600
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 1602
    if-nez v0, :cond_0

    .line 1603
    const-string p1, "tabs.update is not supported"

    invoke-interface {v1, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1604
    return-void

    .line 1607
    :cond_0
    new-instance v2, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;

    iget-object v3, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1608
    const-string v4, "updateProperties"

    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1609
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1611
    invoke-interface {v0, p2, p1, v2}, Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;->onUpdateTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda12;

    invoke-direct {p2}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda12;-><init>()V

    .line 1612
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1609
    invoke-interface {v1, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1620
    return-void
.end method
