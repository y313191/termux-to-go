.class Lcom/termux/app/ux/UxLinuxActivity$16;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->deleteRootfs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity;

.field final synthetic val$dir:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 942
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$16;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$16;->val$dir:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 947
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$16;->val$dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->pidsInRootfs(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 948
    const-string v2, "-KILL"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v2, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3800(Ljava/lang/String;I)V

    .line 949
    goto :goto_0

    .line 950
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$16;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$16;->val$dir:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$4200(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V

    .line 951
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$16;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$3500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$16$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$16$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$16;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 969
    return-void
.end method
