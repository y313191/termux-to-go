.class Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;
.super Ljava/lang/Object;
.source "UxEnvRebuildHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxEnvRebuildHelper$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$6;

.field final synthetic val$fail:Ljava/lang/String;

.field final synthetic val$total:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxEnvRebuildHelper$6;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 300
    iput-object p1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;->this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$6;

    iput-object p2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;->val$fail:Ljava/lang/String;

    iput p3, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;->val$total:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 303
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;->this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$6;

    iget-object v0, v0, Lcom/termux/app/ux/UxEnvRebuildHelper$6;->val$pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 305
    goto :goto_0

    .line 304
    :catchall_0
    move-exception v0

    .line 306
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;->val$fail:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 307
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;->this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$6;

    iget-object v0, v0, Lcom/termux/app/ux/UxEnvRebuildHelper$6;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u65e0\u6cd5\u6e05\u7406 $PREFIX\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;->val$fail:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u6e05\u7406\u5931\u8d25"

    invoke-static {v0, v2, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$700(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    return-void

    .line 310
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "prefix wiped: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;->val$total:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UxEnvRebuild"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;->this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$6;

    iget-object v0, v0, Lcom/termux/app/ux/UxEnvRebuildHelper$6;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5220\u9664 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$6$1;->val$total:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u9879\u3002\u70b9\u300c\u91cd\u542f\u5e94\u7528\u300d\u540e\u81ea\u52a8\u91cd\u88c5\uff08\u7ea6\u5341\u51e0\u79d2\uff09\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u57fa\u7840\u73af\u5883\u5df2\u6e05\u7a7a"

    invoke-static {v0, v2, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$700(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    return-void
.end method
