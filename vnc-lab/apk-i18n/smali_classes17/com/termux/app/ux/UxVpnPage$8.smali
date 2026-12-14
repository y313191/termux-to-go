.class Lcom/termux/app/ux/UxVpnPage$8;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage;->renderProfiles(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnPage;

.field final synthetic val$activeTarget:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 419
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$8;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxVpnPage$8;->val$activeTarget:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 422
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$8;->val$activeTarget:Ljava/lang/String;

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$8;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnProfileStore;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 423
    return-void

    .line 425
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$8;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$8;->val$activeTarget:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxVpnProfileStore;->setActive(Landroid/content/Context;Ljava/lang/String;)V

    .line 426
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$8;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxVpnPage;->access$000(Lcom/termux/app/ux/UxVpnPage;)V

    .line 427
    return-void
.end method
