.class Lcom/termux/app/ux/UxLinuxActivity$11$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$11;

.field final synthetic val$running:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$11;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 697
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$11;

    iput-boolean p2, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->val$running:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 700
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3602(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 701
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->val$running:Z

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$11;

    iget-object v1, v1, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1200(Lcom/termux/app/ux/UxLinuxActivity;)Z

    move-result v1

    if-eq v0, v1, :cond_0

    .line 702
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->val$running:Z

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1202(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 703
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$1400(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 705
    :cond_0
    return-void
.end method
