.class Lcom/termux/app/ux/UxVpnPage$16;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage;->showPasteImport()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnPage;

.field final synthetic val$name:Landroid/widget/EditText;

.field final synthetic val$text:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 874
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$16;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxVpnPage$16;->val$text:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxVpnPage$16;->val$name:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 877
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$16;->val$text:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 878
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage$16;->val$name:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 879
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 880
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u914d\u7f6e"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage$16;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object v2, v2, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxVpnProfileStore;->all(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 882
    :cond_0
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage$16;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {v2, v1, v0}, Lcom/termux/app/ux/UxVpnPage;->access$1300(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;Ljava/lang/String;)V

    .line 883
    return-void
.end method
