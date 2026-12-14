.class Lcom/termux/app/ux/UxFilesView$12$1;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxFilesView$12;

.field final synthetic val$scanned:Ljava/util/List;

.field final synthetic val$success:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView$12;ZLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 851
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iput-boolean p2, p0, Lcom/termux/app/ux/UxFilesView$12$1;->val$success:Z

    iput-object p3, p0, Lcom/termux/app/ux/UxFilesView$12$1;->val$scanned:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 853
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iget v0, v0, Lcom/termux/app/ux/UxFilesView$12;->val$seq:I

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iget-object v1, v1, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v1}, Lcom/termux/app/ux/UxFilesView;->access$1800(Lcom/termux/app/ux/UxFilesView;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 854
    return-void

    .line 856
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesView$12$1;->val$success:Z

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$1902(Lcom/termux/app/ux/UxFilesView;Z)Z

    .line 857
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$2000(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 858
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$2000(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView$12$1;->val$scanned:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 859
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$2100(Lcom/termux/app/ux/UxFilesView;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 860
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$2100(Lcom/termux/app/ux/UxFilesView;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 862
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iget-object v1, v1, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iget-object v2, v2, Lcom/termux/app/ux/UxFilesView$12;->val$dir:Ljava/io/File;

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesView;->access$2300(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxFilesView;->access$2202(Lcom/termux/app/ux/UxFilesView;J)J

    .line 863
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$12$1;->this$1:Lcom/termux/app/ux/UxFilesView$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$12;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$1100(Lcom/termux/app/ux/UxFilesView;Z)V

    .line 864
    return-void
.end method
