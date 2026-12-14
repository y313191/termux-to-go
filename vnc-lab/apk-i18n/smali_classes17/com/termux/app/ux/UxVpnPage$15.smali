.class Lcom/termux/app/ux/UxVpnPage$15;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage;->askCredentialsIfNeeded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnPage;

.field final synthetic val$key:Landroid/widget/EditText;

.field final synthetic val$pass:Landroid/widget/EditText;

.field final synthetic val$user:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 825
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$15;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$user:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$pass:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$key:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 828
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$15;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$user:Landroid/widget/EditText;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$user:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 829
    :goto_0
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$pass:Landroid/widget/EditText;

    if-nez v3, :cond_1

    move-object v3, v2

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$pass:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 830
    :goto_1
    iget-object v4, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$key:Landroid/widget/EditText;

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$key:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 828
    :goto_2
    invoke-static {v0, v1, v3, v2}, Lcom/termux/app/ux/UxVpnPage;->access$1200(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 831
    return-void
.end method
