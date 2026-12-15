.class Lcom/termux/app/ux/UxOvpnEditor$5$1;
.super Ljava/lang/Object;
.source "UxOvpnEditor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxOvpnEditor$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxOvpnEditor$5;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxOvpnEditor$5;)V
    .locals 0

    .line 533
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor$5$1;->this$1:Lcom/termux/app/ux/UxOvpnEditor$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 536
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnEditor$5$1;->this$1:Lcom/termux/app/ux/UxOvpnEditor$5;

    iget-object v0, v0, Lcom/termux/app/ux/UxOvpnEditor$5;->val$pick:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9009\u62e9\u5e94\u7528\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnEditor$5$1;->this$1:Lcom/termux/app/ux/UxOvpnEditor$5;

    iget-object v2, v2, Lcom/termux/app/ux/UxOvpnEditor$5;->this$0:Lcom/termux/app/ux/UxOvpnEditor;

    invoke-static {v2}, Lcom/termux/app/ux/UxOvpnEditor;->access$400(Lcom/termux/app/ux/UxOvpnEditor;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxVpnAppStore;->apps(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 537
    return-void
.end method
