.class Lorg/mozilla/geckoview/WebExtensionController$1;
.super Ljava/lang/Object;
.source "WebExtensionController.java"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtensionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/WebExtensionController;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$1;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public controllerFor(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DelegateController;
    .locals 2

    .line 246
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$1;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;)V

    return-object v0
.end method
