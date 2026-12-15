.class Lcom/termux/app/ux/UxVpnPage$14;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage;->onConnectClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 765
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$14;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 768
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$14;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnPage;->access$1100(Lcom/termux/app/ux/UxVpnPage;)V

    .line 769
    return-void
.end method
