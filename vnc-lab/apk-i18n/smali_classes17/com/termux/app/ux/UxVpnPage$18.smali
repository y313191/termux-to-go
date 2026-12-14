.class Lcom/termux/app/ux/UxVpnPage$18;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnPage;

.field final synthetic val$onOk:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1001
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$18;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxVpnPage$18;->val$onOk:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1004
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$18;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxVpnPage;->access$1000(Lcom/termux/app/ux/UxVpnPage;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1005
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$18;->val$onOk:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1006
    return-void
.end method
