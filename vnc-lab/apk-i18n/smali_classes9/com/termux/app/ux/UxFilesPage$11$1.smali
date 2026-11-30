.class Lcom/termux/app/ux/UxFilesPage$11$1;
.super Ljava/lang/Object;
.source "UxFilesPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesPage$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxFilesPage$11;

.field final synthetic val$scanned:Ljava/util/List;

.field final synthetic val$success:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesPage$11;ZLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 741
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iput-boolean p2, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->val$success:Z

    iput-object p3, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->val$scanned:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 743
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iget v0, v0, Lcom/termux/app/ux/UxFilesPage$11;->val$seq:I

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iget-object v1, v1, Lcom/termux/app/ux/UxFilesPage$11;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxFilesPage;->access$1700(Lcom/termux/app/ux/UxFilesPage;)I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    .line 746
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesPage$11;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->val$success:Z

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->access$1802(Lcom/termux/app/ux/UxFilesPage;Z)Z

    .line 747
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesPage$11;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesPage;->access$1900(Lcom/termux/app/ux/UxFilesPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 748
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesPage$11;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesPage;->access$1900(Lcom/termux/app/ux/UxFilesPage;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->val$scanned:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 749
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesPage$11;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesPage;->access$2000(Lcom/termux/app/ux/UxFilesPage;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 750
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesPage$11;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesPage;->access$2000(Lcom/termux/app/ux/UxFilesPage;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 752
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesPage$11;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iget-object v1, v1, Lcom/termux/app/ux/UxFilesPage$11;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iget-object v2, v2, Lcom/termux/app/ux/UxFilesPage$11;->val$dir:Ljava/io/File;

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesPage;->access$2200(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxFilesPage;->access$2102(Lcom/termux/app/ux/UxFilesPage;J)J

    .line 753
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$11$1;->this$1:Lcom/termux/app/ux/UxFilesPage$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesPage$11;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->access$1000(Lcom/termux/app/ux/UxFilesPage;Z)V

    return-void
.end method
