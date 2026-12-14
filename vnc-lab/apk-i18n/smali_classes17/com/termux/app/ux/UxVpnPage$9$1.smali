.class Lcom/termux/app/ux/UxVpnPage$9$1;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxVpnPage$9;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage$9;)V
    .locals 0

    .line 439
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$9$1;->this$1:Lcom/termux/app/ux/UxVpnPage$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 442
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$9$1;->this$1:Lcom/termux/app/ux/UxVpnPage$9;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage$9;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p2, p0, Lcom/termux/app/ux/UxVpnPage$9$1;->this$1:Lcom/termux/app/ux/UxVpnPage$9;

    iget-object p2, p2, Lcom/termux/app/ux/UxVpnPage$9;->val$activeTarget:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxVpnProfileStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    .line 443
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$9$1;->this$1:Lcom/termux/app/ux/UxVpnPage$9;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage$9;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxVpnPage;->access$000(Lcom/termux/app/ux/UxVpnPage;)V

    .line 444
    return-void
.end method
