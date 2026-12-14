.class Lcom/termux/app/ux/UxFilesView$20$1;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView$20;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxFilesView$20;

.field final synthetic val$result:[I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView$20;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1343
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$20$1;->this$1:Lcom/termux/app/ux/UxFilesView$20;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$20$1;->val$result:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1346
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20$1;->this$1:Lcom/termux/app/ux/UxFilesView$20;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$20;->val$pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1348
    goto :goto_0

    .line 1347
    :catchall_0
    move-exception v0

    .line 1349
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20$1;->val$result:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20$1;->val$result:[I

    aget v0, v0, v1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_2

    .line 1354
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20$1;->val$result:[I

    aget v0, v0, v1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 1355
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20$1;->this$1:Lcom/termux/app/ux/UxFilesView$20;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string v1, "\u5df2\u590d\u5236\uff0c\u4f46\u539f\u6587\u4ef6\u65e0\u6cd5\u5220\u9664"

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    goto :goto_4

    .line 1357
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20$1;->this$1:Lcom/termux/app/ux/UxFilesView$20;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView$20$1;->this$1:Lcom/termux/app/ux/UxFilesView$20;

    iget-boolean v1, v1, Lcom/termux/app/ux/UxFilesView$20;->val$move:Z

    if-eqz v1, :cond_2

    const-string v1, "\u79fb\u52a8\u5931\u8d25"

    goto :goto_1

    :cond_2
    const-string v1, "\u590d\u5236\u5931\u8d25"

    :goto_1
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    goto :goto_4

    .line 1350
    :cond_3
    :goto_2
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20$1;->this$1:Lcom/termux/app/ux/UxFilesView$20;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$20$1;->this$1:Lcom/termux/app/ux/UxFilesView$20;

    iget-boolean v2, v2, Lcom/termux/app/ux/UxFilesView$20;->val$move:Z

    if-eqz v2, :cond_4

    const-string v2, "\u5df2\u79fb\u52a8\u5230\u300c"

    goto :goto_3

    :cond_4
    const-string v2, "\u5df2\u590d\u5236\u4e3a\u300c"

    :goto_3
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$20$1;->this$1:Lcom/termux/app/ux/UxFilesView$20;

    iget-object v2, v2, Lcom/termux/app/ux/UxFilesView$20;->val$dest:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1351
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20$1;->this$1:Lcom/termux/app/ux/UxFilesView$20;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxFilesView$20;->val$move:Z

    if-eqz v0, :cond_5

    .line 1352
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20$1;->this$1:Lcom/termux/app/ux/UxFilesView$20;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$3300(Lcom/termux/app/ux/UxFilesView;)V

    .line 1359
    :cond_5
    :goto_4
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20$1;->this$1:Lcom/termux/app/ux/UxFilesView$20;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$200(Lcom/termux/app/ux/UxFilesView;)V

    .line 1360
    return-void
.end method
