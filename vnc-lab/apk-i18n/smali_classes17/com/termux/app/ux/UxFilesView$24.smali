.class Lcom/termux/app/ux/UxFilesView$24;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->deleteSelected(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$pd:Landroid/app/ProgressDialog;

.field final synthetic val$picked:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;Landroid/app/ProgressDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1406
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$24;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$24;->val$picked:Ljava/util/List;

    iput-object p3, p0, Lcom/termux/app/ux/UxFilesView$24;->val$pd:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1408
    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput v2, v1, v2

    .line 1409
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView$24;->val$picked:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 1411
    :try_start_0
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-static {v4}, Lcom/termux/app/ux/UxFilesView;->access$4000(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_0
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1412
    :goto_1
    aget v4, v1, v2

    add-int/2addr v4, v0

    aput v4, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1415
    :cond_1
    goto :goto_2

    .line 1414
    :catchall_0
    move-exception v4

    .line 1416
    :goto_2
    goto :goto_0

    .line 1417
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$24;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$3100(Lcom/termux/app/ux/UxFilesView;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/termux/app/ux/UxFilesView$24$1;

    invoke-direct {v2, p0, v1}, Lcom/termux/app/ux/UxFilesView$24$1;-><init>(Lcom/termux/app/ux/UxFilesView$24;[I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1428
    return-void
.end method
