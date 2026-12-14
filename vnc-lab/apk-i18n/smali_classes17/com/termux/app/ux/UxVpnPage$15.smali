.class Lcom/termux/app/ux/UxVpnPage$15;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage;->showEditProfile(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnPage;

.field final synthetic val$nameField:Landroid/widget/EditText;

.field final synthetic val$p:Lcom/termux/app/ux/UxVpnProfileStore$Profile;

.field final synthetic val$text:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Lcom/termux/app/ux/UxVpnProfileStore$Profile;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 839
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$15;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$nameField:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$p:Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    iput-object p4, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$text:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 842
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$nameField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 843
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 844
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$p:Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    iget-object v0, v0, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    .line 846
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$text:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 847
    invoke-static {v1}, Lcom/termux/app/ux/UxOvpnConfig;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 848
    if-eqz v2, :cond_1

    .line 849
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$15;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 850
    return-void

    .line 852
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$p:Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    iget-object v2, v2, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 853
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage$15;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object v2, v2, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage$15;->val$p:Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    iget-object v3, v3, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxVpnProfileStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    .line 855
    :cond_2
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage$15;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object v2, v2, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2, v0, v1}, Lcom/termux/app/ux/UxVpnProfileStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 856
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage$15;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object v1, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxVpnProfileStore;->setActive(Landroid/content/Context;Ljava/lang/String;)V

    .line 857
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage$15;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object v1, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u4fdd\u5b58\u300c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u300d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 858
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$15;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnPage;->access$000(Lcom/termux/app/ux/UxVpnPage;)V

    .line 859
    return-void
.end method
