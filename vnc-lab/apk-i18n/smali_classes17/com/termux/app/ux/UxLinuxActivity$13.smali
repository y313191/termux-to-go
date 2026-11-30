.class Lcom/termux/app/ux/UxLinuxActivity$13;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->doStopContainer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity;

.field final synthetic val$rootfs:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 845
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$13;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$13;->val$rootfs:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 848
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$13;->val$rootfs:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->pidsInRootfs(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 849
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xc

    if-ge v1, v2, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 850
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 851
    const-string v3, "-TERM"

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v3, v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$3800(Ljava/lang/String;I)V

    .line 852
    goto :goto_1

    .line 854
    :cond_0
    const-wide/16 v2, 0x12c

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 857
    nop

    .line 858
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$13;->val$rootfs:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->pidsInRootfs(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 849
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 855
    :catch_0
    move-exception v0

    .line 856
    nop

    .line 860
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$13;->val$rootfs:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->pidsInRootfs(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 861
    const-string v2, "-KILL"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v2, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3800(Ljava/lang/String;I)V

    .line 862
    goto :goto_2

    .line 863
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$13;->val$rootfs:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->pidsInRootfs(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    .line 864
    xor-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$13;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$13$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$13$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$13;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 872
    return-void
.end method
