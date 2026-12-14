.class Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;
.super Ljava/lang/Object;
.source "WebExtensionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtensionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ExtensionStore"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;
    }
.end annotation


# instance fields
.field private final mData:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation
.end field

.field private mObserver:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;


# direct methods
.method public static synthetic $r8$lambda$STCiGn6ZeYEja2T9fBBBOXuTIUU(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->lambda$get$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .locals 1

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mData:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;-><init>()V

    return-void
.end method

.method private synthetic lambda$get$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mObserver:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;->onNewExtension(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    .line 101
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mData:Ljava/util/Map;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    return-object p1
.end method


# virtual methods
.method public get(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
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

    .line 88
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mData:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/WebExtension;

    .line 89
    if-eqz v0, :cond_0

    .line 90
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 93
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 94
    const-string v1, "extensionId"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 97
    const-string v1, "GeckoView:WebExtension:Get"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;)V

    .line 98
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 96
    return-object p1
.end method

.method public remove(Ljava/lang/String;)V
    .locals 1

    .line 111
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mData:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    return-void
.end method

.method public setObserver(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mObserver:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;

    .line 108
    return-void
.end method

.method public update(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 1

    .line 121
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mData:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    return-void
.end method
