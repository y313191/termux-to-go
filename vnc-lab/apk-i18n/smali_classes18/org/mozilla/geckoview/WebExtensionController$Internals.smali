.class Lorg/mozilla/geckoview/WebExtensionController$Internals;
.super Ljava/lang/Object;
.source "WebExtensionController.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;
.implements Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtensionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Internals"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/WebExtensionController;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 130
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$Internals;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtensionController$Internals-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController$Internals;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 135
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$Internals;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, p3, v1}, Lorg/mozilla/geckoview/WebExtensionController;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 136
    return-void
.end method

.method public onNewExtension(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1

    .line 140
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$Internals;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method
