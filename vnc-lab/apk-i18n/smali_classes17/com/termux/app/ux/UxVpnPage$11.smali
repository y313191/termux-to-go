.class Lcom/termux/app/ux/UxVpnPage$11;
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

    .line 582
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$11;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxVpnPage$11;->val$activeTarget:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 585
    new-instance p1, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {p1}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 586
    const-string v0, "\u5220\u9664"

    iput-object v0, p1, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 587
    const-string v0, "\u53d6\u6d88"

    iput-object v0, p1, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 588
    new-instance v0, Lcom/termux/app/ux/UxVpnPage$11$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxVpnPage$11$1;-><init>(Lcom/termux/app/ux/UxVpnPage$11;)V

    iput-object v0, p1, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 599
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$11;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5220\u9664\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage$11;->val$activeTarget:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u5220\u9664\u914d\u7f6e"

    invoke-static {v0, v2, v1, p1}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 601
    return-void
.end method
