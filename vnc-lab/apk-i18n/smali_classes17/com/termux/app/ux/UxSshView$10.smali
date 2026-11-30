.class Lcom/termux/app/ux/UxSshView$10;
.super Ljava/lang/Object;
.source "UxSshView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSshView;->hostMenu(Lcom/termux/app/ux/UxSshView$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSshView;

.field final synthetic val$h:Lcom/termux/app/ux/UxSshView$Host;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 478
    iput-object p1, p0, Lcom/termux/app/ux/UxSshView$10;->this$0:Lcom/termux/app/ux/UxSshView;

    iput-object p2, p0, Lcom/termux/app/ux/UxSshView$10;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 480
    if-nez p2, :cond_0

    .line 481
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView$10;->this$0:Lcom/termux/app/ux/UxSshView;

    iget-object p2, p0, Lcom/termux/app/ux/UxSshView$10;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSshView;->access$600(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    goto :goto_0

    .line 482
    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 483
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView$10;->this$0:Lcom/termux/app/ux/UxSshView;

    iget-object p2, p0, Lcom/termux/app/ux/UxSshView$10;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSshView;->access$800(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    goto :goto_0

    .line 484
    :cond_1
    const/4 p1, 0x2

    if-ne p2, p1, :cond_2

    .line 485
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView$10;->this$0:Lcom/termux/app/ux/UxSshView;

    iget-object p2, p0, Lcom/termux/app/ux/UxSshView$10;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSshView;->access$000(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    goto :goto_0

    .line 487
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView$10;->this$0:Lcom/termux/app/ux/UxSshView;

    invoke-static {p1}, Lcom/termux/app/ux/UxSshView;->access$900(Lcom/termux/app/ux/UxSshView;)Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxSshView$10;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    invoke-interface {p1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 488
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView$10;->this$0:Lcom/termux/app/ux/UxSshView;

    invoke-static {p1}, Lcom/termux/app/ux/UxSshView;->access$1000(Lcom/termux/app/ux/UxSshView;)V

    .line 489
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView$10;->this$0:Lcom/termux/app/ux/UxSshView;

    invoke-static {p1}, Lcom/termux/app/ux/UxSshView;->access$1100(Lcom/termux/app/ux/UxSshView;)V

    .line 490
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView$10;->this$0:Lcom/termux/app/ux/UxSshView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u5220\u9664 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/termux/app/ux/UxSshView$10;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    iget-object v0, v0, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSshView;->access$1200(Lcom/termux/app/ux/UxSshView;Ljava/lang/String;)V

    .line 492
    :goto_0
    return-void
.end method
