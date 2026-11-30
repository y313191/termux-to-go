.class Lcom/termux/app/ux/UxSshView$11$1;
.super Ljava/lang/Object;
.source "UxSshView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSshView$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxSshView$11;

.field final synthetic val$err:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSshView$11;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 509
    iput-object p1, p0, Lcom/termux/app/ux/UxSshView$11$1;->this$1:Lcom/termux/app/ux/UxSshView$11;

    iput-object p2, p0, Lcom/termux/app/ux/UxSshView$11$1;->val$err:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 511
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView$11$1;->val$err:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 512
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView$11$1;->this$1:Lcom/termux/app/ux/UxSshView$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxSshView$11;->this$0:Lcom/termux/app/ux/UxSshView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView$11$1;->this$1:Lcom/termux/app/ux/UxSshView$11;

    iget-object v1, v1, Lcom/termux/app/ux/UxSshView$11;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSshView;->access$1400(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    goto :goto_0

    .line 514
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView$11$1;->this$1:Lcom/termux/app/ux/UxSshView$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxSshView$11;->this$0:Lcom/termux/app/ux/UxSshView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView$11$1;->this$1:Lcom/termux/app/ux/UxSshView$11;

    iget-object v1, v1, Lcom/termux/app/ux/UxSshView$11;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView$11$1;->this$1:Lcom/termux/app/ux/UxSshView$11;

    iget v2, v2, Lcom/termux/app/ux/UxSshView$11;->val$port:I

    iget-object v3, p0, Lcom/termux/app/ux/UxSshView$11$1;->val$err:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/termux/app/ux/UxSshView;->access$1500(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;ILjava/lang/String;)V

    .line 516
    :goto_0
    return-void
.end method
