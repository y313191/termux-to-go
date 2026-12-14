.class Lcom/termux/app/ux/UxFilesView$27$2;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView$27;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxFilesView$27;

.field final synthetic val$done:[I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView$27;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1604
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$27$2;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$27$2;->val$done:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 1607
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$27$2;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$27;->val$pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1609
    goto :goto_0

    .line 1608
    :catchall_0
    move-exception v0

    .line 1610
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$27$2;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxFilesView$27;->val$move:Z

    if-eqz v0, :cond_0

    const-string v0, "\u5df2\u79fb\u52a8 "

    goto :goto_1

    :cond_0
    const-string v0, "\u5df2\u590d\u5236 "

    .line 1611
    :goto_1
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView$27$2;->val$done:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    const-string v3, " \u9879"

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-gtz v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView$27$2;->val$done:[I

    aget v1, v1, v5

    if-lez v1, :cond_1

    goto :goto_2

    .line 1615
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView$27$2;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iget-object v1, v1, Lcom/termux/app/ux/UxFilesView$27;->this$0:Lcom/termux/app/ux/UxFilesView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$27$2;->val$done:[I

    aget v2, v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    goto :goto_4

    .line 1612
    :cond_2
    :goto_2
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView$27$2;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iget-object v1, v1, Lcom/termux/app/ux/UxFilesView$27;->this$0:Lcom/termux/app/ux/UxFilesView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, p0, Lcom/termux/app/ux/UxFilesView$27$2;->val$done:[I

    aget v4, v6, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u9879\uff0c\u5931\u8d25 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView$27$2;->val$done:[I

    aget v2, v4, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1613
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$27$2;->val$done:[I

    aget v2, v2, v5

    if-lez v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\uff0c\u53e6\u6709 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView$27$2;->val$done:[I

    aget v3, v3, v5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u9879\u539f\u6587\u4ef6\u672a\u80fd\u5220\u9664"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_3
    const-string v2, ""

    :goto_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1612
    invoke-static {v1, v0}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1617
    :goto_4
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$27$2;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxFilesView$27;->val$move:Z

    if-eqz v0, :cond_4

    .line 1618
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$27$2;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$27;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$4100(Lcom/termux/app/ux/UxFilesView;)V

    .line 1620
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$27$2;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$27;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$200(Lcom/termux/app/ux/UxFilesView;)V

    .line 1621
    return-void
.end method
