.class Lcom/termux/app/ux/UxFilesView$27$1;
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

.field final synthetic val$n:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView$27;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1597
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$27$1;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iput p2, p0, Lcom/termux/app/ux/UxFilesView$27$1;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1599
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$27$1;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$27;->val$pd:Landroid/app/ProgressDialog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6b63\u5728"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$27$1;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iget-boolean v2, v2, Lcom/termux/app/ux/UxFilesView$27;->val$move:Z

    if-eqz v2, :cond_0

    const-string v2, "\u79fb\u52a8"

    goto :goto_0

    :cond_0
    const-string v2, "\u590d\u5236"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/UxFilesView$27$1;->val$n:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$27$1;->this$1:Lcom/termux/app/ux/UxFilesView$27;

    iget-object v2, v2, Lcom/termux/app/ux/UxFilesView$27;->val$sources:Ljava/util/List;

    .line 1600
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1599
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 1601
    return-void
.end method
