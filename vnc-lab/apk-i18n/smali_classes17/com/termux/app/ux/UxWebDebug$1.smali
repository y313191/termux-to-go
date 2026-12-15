.class Lcom/termux/app/ux/UxWebDebug$1;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$MessageDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxWebDebug;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 0

    .line 94
    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug;->access$000(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 95
    return-void
.end method
