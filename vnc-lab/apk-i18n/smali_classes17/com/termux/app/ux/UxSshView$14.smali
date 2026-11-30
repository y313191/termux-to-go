.class Lcom/termux/app/ux/UxSshView$14;
.super Ljava/lang/Object;
.source "UxSshView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSshView;->testConnection(Lcom/termux/app/ux/UxSshView$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSshView;

.field final synthetic val$h:Lcom/termux/app/ux/UxSshView$Host;

.field final synthetic val$port:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 592
    iput-object p1, p0, Lcom/termux/app/ux/UxSshView$14;->this$0:Lcom/termux/app/ux/UxSshView;

    iput-object p2, p0, Lcom/termux/app/ux/UxSshView$14;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    iput p3, p0, Lcom/termux/app/ux/UxSshView$14;->val$port:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 594
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView$14;->this$0:Lcom/termux/app/ux/UxSshView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView$14;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    iget-object v1, v1, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/UxSshView$14;->val$port:I

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxSshView;->access$1300(Lcom/termux/app/ux/UxSshView;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 595
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView$14;->this$0:Lcom/termux/app/ux/UxSshView;

    invoke-static {v1}, Lcom/termux/app/ux/UxSshView;->access$1600(Lcom/termux/app/ux/UxSshView;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxSshView$14$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxSshView$14$1;-><init>(Lcom/termux/app/ux/UxSshView$14;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 606
    return-void
.end method
