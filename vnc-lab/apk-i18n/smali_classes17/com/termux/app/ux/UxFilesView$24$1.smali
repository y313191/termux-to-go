.class Lcom/termux/app/ux/UxFilesView$24$1;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView$24;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxFilesView$24;

.field final synthetic val$done:[I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView$24;[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1417
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$24$1;->this$1:Lcom/termux/app/ux/UxFilesView$24;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$24$1;->val$done:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1420
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$24$1;->this$1:Lcom/termux/app/ux/UxFilesView$24;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$24;->val$pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1422
    goto :goto_0

    .line 1421
    :catchall_0
    move-exception v0

    .line 1423
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$24$1;->this$1:Lcom/termux/app/ux/UxFilesView$24;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$24;->this$0:Lcom/termux/app/ux/UxFilesView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5220\u9664 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$24$1;->val$done:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$24$1;->this$1:Lcom/termux/app/ux/UxFilesView$24;

    iget-object v2, v2, Lcom/termux/app/ux/UxFilesView$24;->val$picked:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u9879"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1424
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$24$1;->this$1:Lcom/termux/app/ux/UxFilesView$24;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$24;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxFilesView;->access$1300(Lcom/termux/app/ux/UxFilesView;Z)V

    .line 1425
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$24$1;->this$1:Lcom/termux/app/ux/UxFilesView$24;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$24;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$200(Lcom/termux/app/ux/UxFilesView;)V

    .line 1426
    return-void
.end method
