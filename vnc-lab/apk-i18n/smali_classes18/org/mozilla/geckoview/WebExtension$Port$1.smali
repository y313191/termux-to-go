.class Lorg/mozilla/geckoview/WebExtension$Port$1;
.super Ljava/lang/Object;
.source "WebExtension.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension$Port;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/WebExtension$Port;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 507
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port$1;->this$0:Lorg/mozilla/geckoview/WebExtension$Port;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 511
    const-string v0, "GeckoView:WebExtension:Disconnect"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 512
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port$1;->this$0:Lorg/mozilla/geckoview/WebExtension$Port;

    invoke-static {p1, p3}, Lorg/mozilla/geckoview/WebExtension$Port;->-$$Nest$mdisconnectFromExtension(Lorg/mozilla/geckoview/WebExtension$Port;Lorg/mozilla/gecko/util/EventCallback;)V

    goto :goto_0

    .line 513
    :cond_0
    const-string v0, "GeckoView:WebExtension:PortMessage"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 514
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port$1;->this$0:Lorg/mozilla/geckoview/WebExtension$Port;

    invoke-static {p1, p2, p3}, Lorg/mozilla/geckoview/WebExtension$Port;->-$$Nest$mportMessage(Lorg/mozilla/geckoview/WebExtension$Port;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 516
    :cond_1
    :goto_0
    return-void
.end method
