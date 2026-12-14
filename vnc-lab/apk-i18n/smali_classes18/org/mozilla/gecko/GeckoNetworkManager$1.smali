.class Lorg/mozilla/gecko/GeckoNetworkManager$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "GeckoNetworkManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/GeckoNetworkManager;->registerNetworkCallback(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/GeckoNetworkManager;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/GeckoNetworkManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 490
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->this$0:Lorg/mozilla/gecko/GeckoNetworkManager;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .locals 1

    .line 494
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_0

    .line 495
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->this$0:Lorg/mozilla/gecko/GeckoNetworkManager;

    invoke-virtual {p2}, Landroid/net/LinkProperties;->isPrivateDnsActive()Z

    move-result p2

    invoke-static {p1, p2}, Lorg/mozilla/gecko/GeckoNetworkManager;->-$$Nest$mupdatePrivateDnsState(Lorg/mozilla/gecko/GeckoNetworkManager;Z)V

    .line 497
    :cond_0
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 1

    .line 501
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->this$0:Lorg/mozilla/gecko/GeckoNetworkManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->-$$Nest$mupdatePrivateDnsState(Lorg/mozilla/gecko/GeckoNetworkManager;Z)V

    .line 502
    return-void
.end method
