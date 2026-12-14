.class Lcom/termux/app/ux/UxFilesView$27;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->performPaste(Ljava/util/List;Ljava/io/File;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$dir:Ljava/io/File;

.field final synthetic val$move:Z

.field final synthetic val$pd:Landroid/app/ProgressDialog;

.field final synthetic val$sources:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;Ljava/io/File;ZLandroid/app/ProgressDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1571
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$27;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$27;->val$sources:Ljava/util/List;

    iput-object p3, p0, Lcom/termux/app/ux/UxFilesView$27;->val$dir:Ljava/io/File;

    iput-boolean p4, p0, Lcom/termux/app/ux/UxFilesView$27;->val$move:Z

    iput-object p5, p0, Lcom/termux/app/ux/UxFilesView$27;->val$pd:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 1573
    const/4 v0, 0x3

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput v2, v1, v2

    const/4 v3, 0x1

    aput v2, v1, v3

    const/4 v4, 0x2

    aput v2, v1, v4

    .line 1574
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView$27;->val$sources:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    .line 1575
    new-instance v7, Ljava/io/File;

    iget-object v8, p0, Lcom/termux/app/ux/UxFilesView$27;->val$dir:Ljava/io/File;

    iget-object v9, p0, Lcom/termux/app/ux/UxFilesView$27;->val$dir:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/termux/app/ux/UxFilesView;->access$4300(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1576
    nop

    .line 1578
    :try_start_0
    iget-boolean v8, p0, Lcom/termux/app/ux/UxFilesView$27;->val$move:Z

    if-eqz v8, :cond_1

    .line 1579
    invoke-virtual {v6, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v8

    .line 1580
    if-nez v8, :cond_2

    invoke-static {v6, v7}, Lcom/termux/app/ux/UxFilesView;->access$4400(Ljava/io/File;Ljava/io/File;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1581
    invoke-static {v6}, Lcom/termux/app/ux/UxFilesView;->access$4000(Ljava/io/File;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v8, v3

    goto :goto_1

    :cond_0
    move v8, v0

    goto :goto_1

    .line 1584
    :cond_1
    invoke-static {v6, v7}, Lcom/termux/app/ux/UxFilesView;->access$4400(Ljava/io/File;Ljava/io/File;)Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1588
    :cond_2
    :goto_1
    goto :goto_2

    .line 1586
    :catchall_0
    move-exception v6

    .line 1587
    move v8, v2

    .line 1589
    :goto_2
    if-ne v8, v3, :cond_3

    .line 1590
    aget v6, v1, v2

    add-int/2addr v6, v3

    aput v6, v1, v2

    goto :goto_3

    .line 1591
    :cond_3
    if-ne v8, v0, :cond_4

    .line 1592
    aget v6, v1, v4

    add-int/2addr v6, v3

    aput v6, v1, v4

    goto :goto_3

    .line 1594
    :cond_4
    aget v6, v1, v3

    add-int/2addr v6, v3

    aput v6, v1, v3

    .line 1596
    :goto_3
    aget v6, v1, v2

    aget v7, v1, v3

    add-int/2addr v6, v7

    aget v7, v1, v4

    add-int/2addr v6, v7

    .line 1597
    iget-object v7, p0, Lcom/termux/app/ux/UxFilesView$27;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesView;->access$3100(Lcom/termux/app/ux/UxFilesView;)Landroid/os/Handler;

    move-result-object v7

    new-instance v8, Lcom/termux/app/ux/UxFilesView$27$1;

    invoke-direct {v8, p0, v6}, Lcom/termux/app/ux/UxFilesView$27$1;-><init>(Lcom/termux/app/ux/UxFilesView$27;I)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1603
    goto :goto_0

    .line 1604
    :cond_5
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$27;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$3100(Lcom/termux/app/ux/UxFilesView;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/termux/app/ux/UxFilesView$27$2;

    invoke-direct {v2, p0, v1}, Lcom/termux/app/ux/UxFilesView$27$2;-><init>(Lcom/termux/app/ux/UxFilesView$27;[I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1623
    return-void
.end method
