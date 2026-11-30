.class Lcom/termux/app/ux/UxFilesView$12;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->load()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$dir:Ljava/io/File;

.field final synthetic val$seq:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 823
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$12;->val$dir:Ljava/io/File;

    iput p3, p0, Lcom/termux/app/ux/UxFilesView$12;->val$seq:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 825
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 826
    nop

    .line 828
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$12;->val$dir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$12;->val$dir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    .line 831
    :cond_0
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$12;->val$dir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 832
    if-nez v2, :cond_1

    .line 833
    goto :goto_3

    .line 835
    :cond_1
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 836
    invoke-static {v5}, Lcom/termux/app/ux/UxFilesView$Entry;->of(Ljava/io/File;)Lcom/termux/app/ux/UxFilesView$Entry;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 835
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 838
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxFilesView$Entry;

    .line 839
    iget-boolean v4, v3, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v4, :cond_3

    .line 840
    iget-object v4, v3, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-static {v4}, Lcom/termux/app/ux/UxFilesView;->access$1700(Ljava/io/File;)I

    move-result v4

    iput v4, v3, Lcom/termux/app/ux/UxFilesView$Entry;->childCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 842
    :cond_3
    goto :goto_1

    .line 838
    :cond_4
    const/4 v1, 0x1

    goto :goto_3

    .line 829
    :cond_5
    :goto_2
    nop

    .line 847
    :goto_3
    goto :goto_4

    .line 845
    :catchall_0
    move-exception v2

    .line 846
    nop

    .line 848
    :goto_4
    nop

    .line 849
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v2}, Lcom/termux/app/ux/UxFilesView;->access$2400(Lcom/termux/app/ux/UxFilesView;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/termux/app/ux/UxFilesView$12$1;

    invoke-direct {v3, p0, v1, v0}, Lcom/termux/app/ux/UxFilesView$12$1;-><init>(Lcom/termux/app/ux/UxFilesView$12;ZLjava/util/List;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 864
    return-void
.end method
