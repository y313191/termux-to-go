.class Lcom/termux/app/ux/UxEnvRebuildHelper$6;
.super Ljava/lang/Object;
.source "UxEnvRebuildHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxEnvRebuildHelper;->reinstallBootstrap(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$pd:Landroid/app/ProgressDialog;

.field final synthetic val$prefix:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;Landroid/app/Activity;Landroid/app/ProgressDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 283
    iput-object p1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6;->val$prefix:Ljava/io/File;

    iput-object p2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6;->val$pd:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 285
    const-string v0, "UxEnvRebuild"

    .line 286
    nop

    .line 288
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6;->val$prefix:Ljava/io/File;

    invoke-static {v2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$600(Ljava/io/File;)I

    move-result v1

    .line 290
    iget-object v2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6;->val$prefix:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 291
    iget-object v2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6;->val$prefix:Ljava/io/File;

    invoke-static {v2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$600(Ljava/io/File;)I

    move-result v2

    add-int/2addr v1, v2

    .line 293
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "prefix removed entries: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 297
    const/4 v0, 0x0

    goto :goto_0

    .line 294
    :catchall_0
    move-exception v2

    .line 295
    const-string v3, "prefix delete failed"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 296
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 298
    :goto_0
    nop

    .line 299
    nop

    .line 300
    iget-object v2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6;->val$act:Landroid/app/Activity;

    new-instance v3, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;-><init>(Lcom/termux/app/ux/UxEnvRebuildHelper$6;Ljava/lang/String;I)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 315
    return-void
.end method
