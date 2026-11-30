.class Lcom/termux/app/ux/UxEnvRebuildHelper$10$2;
.super Ljava/lang/Object;
.source "UxEnvRebuildHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxEnvRebuildHelper$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$10;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxEnvRebuildHelper$10;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 502
    iput-object p1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$10$2;->this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$10;

    iput-object p2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$10$2;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 504
    const-string v0, "showing dialog"

    const-string v1, "UxEnvRebuild"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$10$2;->this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxEnvRebuildHelper$10;->val$act:Landroid/app/Activity;

    iget-object v2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$10$2;->val$msg:Ljava/lang/String;

    invoke-static {v2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$1100(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 507
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 511
    :catchall_0
    :try_start_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$10$2;->this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$10;

    iget-object v2, v2, Lcom/termux/app/ux/UxEnvRebuildHelper$10;->val$act:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u5b8c\u6210"

    .line 512
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$10$2;->val$msg:Ljava/lang/String;

    .line 513
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u597d\u7684"

    const/4 v3, 0x0

    .line 514
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 515
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    .line 517
    const-string v2, "dialog failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
