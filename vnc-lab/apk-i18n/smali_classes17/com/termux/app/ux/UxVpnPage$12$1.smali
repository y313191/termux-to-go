.class Lcom/termux/app/ux/UxVpnPage$12$1;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage$12;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxVpnPage$12;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage$12;)V
    .locals 0

    .line 610
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$12$1;->this$1:Lcom/termux/app/ux/UxVpnPage$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 613
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$12$1;->this$1:Lcom/termux/app/ux/UxVpnPage$12;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage$12;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p2, p0, Lcom/termux/app/ux/UxVpnPage$12$1;->this$1:Lcom/termux/app/ux/UxVpnPage$12;

    iget-object p2, p2, Lcom/termux/app/ux/UxVpnPage$12;->val$activeTarget:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxVpnProfileStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    .line 614
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$12$1;->this$1:Lcom/termux/app/ux/UxVpnPage$12;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage$12;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxVpnProfileStore;->all(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 615
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$12$1;->this$1:Lcom/termux/app/ux/UxVpnPage$12;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage$12;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string p2, "\u5bfc\u5165 .ovpn \u914d\u7f6e\u540e\u70b9\u51fb\u8fde\u63a5"

    const-string v0, ""

    const-string v1, "off"

    invoke-static {p1, v1, p2, v0}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$12$1;->this$1:Lcom/termux/app/ux/UxVpnPage$12;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage$12;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxVpnPage;->access$000(Lcom/termux/app/ux/UxVpnPage;)V

    .line 619
    return-void
.end method
