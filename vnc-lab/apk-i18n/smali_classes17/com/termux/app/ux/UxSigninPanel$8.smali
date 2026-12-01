.class Lcom/termux/app/ux/UxSigninPanel$8;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel;->refreshAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSigninPanel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel;)V
    .locals 0

    .line 373
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$8;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 378
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->probe()Lcom/termux/app/ux/UxSigninStore$Snap;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 382
    nop

    .line 383
    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel$8;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v2, v0}, Lcom/termux/app/ux/UxSigninPanel;->access$1002(Lcom/termux/app/ux/UxSigninPanel;Z)Z

    .line 384
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$8;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxSigninPanel;->access$1200(Lcom/termux/app/ux/UxSigninPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v0

    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$8$1;

    invoke-direct {v2, p0, v1}, Lcom/termux/app/ux/UxSigninPanel$8$1;-><init>(Lcom/termux/app/ux/UxSigninPanel$8;Lcom/termux/app/ux/UxSigninStore$Snap;)V

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 390
    return-void

    .line 379
    :catchall_0
    move-exception v1

    .line 380
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$8;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxSigninPanel;->access$1002(Lcom/termux/app/ux/UxSigninPanel;Z)Z

    .line 381
    return-void
.end method
