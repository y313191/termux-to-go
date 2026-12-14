.class public final Lorg/mozilla/geckoview/GeckoSessionSettings;
.super Ljava/lang/Object;
.source "GeckoSessionSettings.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSessionSettings$Key;,
        Lorg/mozilla/geckoview/GeckoSessionSettings$ViewportMode;,
        Lorg/mozilla/geckoview/GeckoSessionSettings$UserAgentMode;,
        Lorg/mozilla/geckoview/GeckoSessionSettings$DisplayMode;,
        Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    }
.end annotation


# static fields
.field private static final ALLOW_JAVASCRIPT:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final CHROME_URI:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/GeckoSessionSettings;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEBUG:Z = false

.field private static final DISPLAY_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final DISPLAY_MODE_BROWSER:I = 0x0

.field public static final DISPLAY_MODE_FULLSCREEN:I = 0x3

.field public static final DISPLAY_MODE_MINIMAL_UI:I = 0x1

.field public static final DISPLAY_MODE_STANDALONE:I = 0x2

.field private static final FULL_ACCESSIBILITY_TREE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final IS_EXTENSION_POPUP:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoSessionSettings"

.field private static final PICTURE_IN_PICTURE_TOKEN:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SCREEN_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final SUSPEND_MEDIA_WHEN_INACTIVE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final UNSAFE_CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final USER_AGENT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final USER_AGENT_MODE_DESKTOP:I = 0x1

.field public static final USER_AGENT_MODE_MOBILE:I = 0x0

.field public static final USER_AGENT_MODE_VR:I = 0x2

.field private static final USER_AGENT_OVERRIDE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final USE_PRIVATE_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final USE_TRACKING_PROTECTION:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final VIEWPORT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final VIEWPORT_MODE_DESKTOP:I = 0x1

.field public static final VIEWPORT_MODE_MOBILE:I


# instance fields
.field private final mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method static bridge synthetic -$$Nest$msetChromeUri(Lorg/mozilla/geckoview/GeckoSessionSettings;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setChromeUri(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetContextId(Lorg/mozilla/geckoview/GeckoSessionSettings;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setContextId(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetScreenId(Lorg/mozilla/geckoview/GeckoSessionSettings;I)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setScreenId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUsePrivateMode(Lorg/mozilla/geckoview/GeckoSessionSettings;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUsePrivateMode(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 9

    .line 297
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v1, "chromeUri"

    const/4 v2, 0x1

    .line 317
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 297
    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CHROME_URI:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 301
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v1, "screenId"

    invoke-direct {v0, v1, v2, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SCREEN_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 305
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v1, "useTrackingProtection"

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_TRACKING_PROTECTION:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 309
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v1, "usePrivateMode"

    invoke-direct {v0, v1, v2, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_PRIVATE_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 313
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 317
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v3, v6}, [Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    const-string v8, "userAgentMode"

    invoke-direct {v0, v8, v1, v7}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 323
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v7, "userAgentOverride"

    invoke-direct {v0, v7, v1, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_OVERRIDE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 327
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 331
    filled-new-array {v5, v3}, [Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    const-string v8, "viewportMode"

    invoke-direct {v0, v8, v1, v7}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->VIEWPORT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 334
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 339
    nop

    .line 340
    const/4 v7, 0x3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v3, v6, v7}, [Ljava/lang/Integer;

    move-result-object v3

    .line 338
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v5, "displayMode"

    invoke-direct {v0, v5, v1, v3}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->DISPLAY_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 343
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v3, "suspendMediaWhenInactive"

    invoke-direct {v0, v3, v1, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SUSPEND_MEDIA_WHEN_INACTIVE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 347
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v3, "allowJavascript"

    invoke-direct {v0, v3, v1, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->ALLOW_JAVASCRIPT:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 351
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v3, "fullAccessibilityTree"

    invoke-direct {v0, v3, v1, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->FULL_ACCESSIBILITY_TREE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 358
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v3, "isExtensionPopup"

    invoke-direct {v0, v3, v1, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->IS_EXTENSION_POPUP:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 362
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v1, "sessionContextId"

    invoke-direct {v0, v1, v2, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 366
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v1, "unsafeSessionContextId"

    invoke-direct {v0, v1, v2, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->UNSAFE_CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 369
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    const-string v1, "pictureInPictureToken"

    invoke-direct {v0, v1, v2, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->PICTURE_IN_PICTURE_TOKEN:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 755
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSessionSettings$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 377
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 378
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V
    .locals 1

    .line 386
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 387
    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoSessionSettings;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 3

    .line 390
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 391
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 393
    if-eqz p1, :cond_0

    .line 394
    new-instance p2, Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 395
    return-void

    .line 398
    :cond_0
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 399
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->CHROME_URI:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->SCREEN_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 401
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_TRACKING_PROTECTION:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 402
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_PRIVATE_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 403
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->SUSPEND_MEDIA_WHEN_INACTIVE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 404
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->ALLOW_JAVASCRIPT:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {p1, p2, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 405
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->FULL_ACCESSIBILITY_TREE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 406
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->IS_EXTENSION_POPUP:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 407
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 408
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_OVERRIDE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->VIEWPORT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 410
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->DISPLAY_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 411
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->UNSAFE_CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object p2, Lorg/mozilla/geckoview/GeckoSessionSettings;->PICTURE_IN_PICTURE_TOKEN:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    return-void
.end method

.method private dispatchUpdate()V
    .locals 3

    .line 730
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 731
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:UpdateSettings"

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 733
    :cond_0
    return-void
.end method

.method private getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 535
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    monitor-enter v0

    .line 536
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    monitor-exit v0

    return p1

    .line 537
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private getInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 629
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    monitor-enter v0

    .line 630
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    monitor-exit v0

    return p1

    .line 631
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private getString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 692
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    monitor-enter v0

    .line 693
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    monitor-exit v0

    return-object p1

    .line 694
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    .line 467
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    monitor-enter v0

    .line 468
    :try_start_0
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->valueChangedLocked(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 469
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {v1, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 470
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->dispatchUpdate()V

    .line 472
    :cond_0
    monitor-exit v0

    .line 473
    return-void

    .line 472
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private setChromeUri(Ljava/lang/String;)V
    .locals 1

    .line 640
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CHROME_URI:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/String;)V

    .line 641
    return-void
.end method

.method private setContextId(Ljava/lang/String;)V
    .locals 1

    .line 654
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->UNSAFE_CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/String;)V

    .line 655
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-static {p1}, Lorg/mozilla/geckoview/StorageController;->createSafeSessionContextId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/String;)V

    .line 656
    return-void
.end method

.method private setInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .line 580
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    monitor-enter v0

    .line 581
    :try_start_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->valueChangedLocked(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 582
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {v1, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 583
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->dispatchUpdate()V

    .line 585
    :cond_0
    monitor-exit v0

    .line 586
    return-void

    .line 585
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private setScreenId(I)V
    .locals 1

    .line 546
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SCREEN_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;I)V

    .line 547
    return-void
.end method

.method private setString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 663
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    monitor-enter v0

    .line 664
    :try_start_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->valueChangedLocked(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 665
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {v1, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 666
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->dispatchUpdate()V

    .line 668
    :cond_0
    monitor-exit v0

    .line 669
    return-void

    .line 668
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private setUsePrivateMode(Z)V
    .locals 1

    .line 432
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_PRIVATE_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 433
    return-void
.end method

.method private valueChangedLocked(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "TT;>;TT;)Z"
        }
    .end annotation

    .line 719
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->initOnly:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    goto :goto_0

    .line 720
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Read-only property"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 721
    :cond_1
    :goto_0
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->values:Ljava/util/Collection;

    if-eqz v0, :cond_3

    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->values:Ljava/util/Collection;

    invoke-interface {v0, p2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 722
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid value"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 725
    :cond_3
    :goto_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 726
    if-eq p1, p2, :cond_5

    if-eqz p1, :cond_4

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    :cond_4
    const/4 p1, 0x1

    goto :goto_2

    :cond_5
    const/4 p1, 0x0

    :goto_2
    return p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 737
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 709
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoSessionSettings;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    check-cast p1, Lorg/mozilla/geckoview/GeckoSessionSettings;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 710
    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 709
    :goto_0
    return p1
.end method

.method public getAllowJavascript()Z
    .locals 1

    .line 518
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->ALLOW_JAVASCRIPT:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    move-result v0

    return v0
.end method

.method public getChromeUri()Ljava/lang/String;
    .locals 1

    .line 678
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CHROME_URI:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getContextId()Ljava/lang/String;
    .locals 1

    .line 500
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->UNSAFE_CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayMode()I
    .locals 1

    .line 615
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->DISPLAY_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)I

    move-result v0

    return v0
.end method

.method public getFullAccessibilityTree()Z
    .locals 1

    .line 527
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->FULL_ACCESSIBILITY_TREE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    move-result v0

    return v0
.end method

.method getIsExtensionPopup()Z
    .locals 1

    .line 531
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->IS_EXTENSION_POPUP:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    move-result v0

    return v0
.end method

.method public getScreenId()I
    .locals 1

    .line 595
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SCREEN_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)I

    move-result v0

    return v0
.end method

.method public getSuspendMediaWhenInactive()Z
    .locals 1

    .line 509
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SUSPEND_MEDIA_WHEN_INACTIVE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    move-result v0

    return v0
.end method

.method public getUsePrivateMode()Z
    .locals 1

    .line 490
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_PRIVATE_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    move-result v0

    return v0
.end method

.method public getUseTrackingProtection()Z
    .locals 1

    .line 481
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_TRACKING_PROTECTION:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    move-result v0

    return v0
.end method

.method public getUserAgentMode()I
    .locals 1

    .line 605
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)I

    move-result v0

    return v0
.end method

.method public getUserAgentOverride()Ljava/lang/String;
    .locals 1

    .line 688
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_OVERRIDE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getViewportMode()I
    .locals 1

    .line 625
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->VIEWPORT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)I

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 715
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0}, Lorg/mozilla/gecko/util/GeckoBundle;->hashCode()I

    move-result v0

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 751
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->readFromParcel(Landroid/os/Parcel;)V

    .line 752
    return-void
.end method

.method public setAllowJavascript(Z)V
    .locals 1

    .line 450
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->ALLOW_JAVASCRIPT:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 451
    return-void
.end method

.method public setDisplayMode(I)V
    .locals 1

    .line 566
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->DISPLAY_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;I)V

    .line 567
    return-void
.end method

.method public setFullAccessibilityTree(Z)V
    .locals 1

    .line 459
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->FULL_ACCESSIBILITY_TREE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 460
    return-void
.end method

.method setIsExtensionPopup(Z)V
    .locals 1

    .line 463
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->IS_EXTENSION_POPUP:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 464
    return-void
.end method

.method setPictureInPictureToken(Ljava/lang/String;)V
    .locals 1

    .line 659
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->PICTURE_IN_PICTURE_TOKEN:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/String;)V

    .line 660
    return-void
.end method

.method public setSuspendMediaWhenInactive(Z)V
    .locals 1

    .line 441
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SUSPEND_MEDIA_WHEN_INACTIVE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 442
    return-void
.end method

.method public setUseTrackingProtection(Z)V
    .locals 1

    .line 423
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_TRACKING_PROTECTION:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 424
    return-void
.end method

.method public setUserAgentMode(I)V
    .locals 1

    .line 556
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;I)V

    .line 557
    return-void
.end method

.method public setUserAgentOverride(Ljava/lang/String;)V
    .locals 1

    .line 650
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_OVERRIDE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/String;)V

    .line 651
    return-void
.end method

.method public setViewportMode(I)V
    .locals 1

    .line 576
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->VIEWPORT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;I)V

    .line 577
    return-void
.end method

.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 699
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 704
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0}, Lorg/mozilla/gecko/util/GeckoBundle;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 742
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 743
    return-void
.end method
