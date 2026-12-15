.class Lcom/termux/app/ux/UxWebDebug$1$1;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$MessageDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$1;->accept(Lorg/mozilla/geckoview/WebExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$1;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$1;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$1$1;->this$0:Lcom/termux/app/ux/UxWebDebug$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 0

    .line 112
    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug;->access$000(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 113
    return-void
.end method
