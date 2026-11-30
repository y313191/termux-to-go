.class Lcom/termux/app/ux/ServicePanelView$20;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView;->restoreAsync(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1085
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$20;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1088
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$20;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/ServerRoot;->init(Landroid/content/Context;)V

    .line 1089
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$20;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->init(Landroid/content/Context;)V

    .line 1090
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$20;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->init(Landroid/content/Context;)V

    .line 1091
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$20;->val$a:Landroid/app/Activity;

    const-string v1, "filesvc"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1092
    const-string v1, "web"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 1093
    const-string v3, "ftp"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 1094
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->autoStart()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 1095
    :goto_0
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->autoStart()Z

    move-result v5

    if-nez v1, :cond_1

    if-nez v0, :cond_1

    if-nez v3, :cond_1

    if-nez v5, :cond_1

    goto :goto_1

    .line 1099
    :cond_1
    invoke-static {}, Lcom/termux/app/ux/ServerRoot;->mode()I

    move-result v6

    if-nez v6, :cond_2

    iget-object v6, p0, Lcom/termux/app/ux/ServicePanelView$20;->val$a:Landroid/app/Activity;

    const-string v7, "android.permission.READ_EXTERNAL_STORAGE"

    .line 1100
    invoke-virtual {v6, v7}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_3

    :cond_2
    const/4 v2, 0x1

    :cond_3
    if-eqz v2, :cond_5

    if-eqz v1, :cond_4

    .line 1104
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->startServer()Ljava/lang/String;

    :cond_4
    if-eqz v0, :cond_5

    .line 1107
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->startServer()I

    :cond_5
    if-eqz v3, :cond_6

    .line 1111
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$20;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->start(Landroid/content/Context;)Z

    :cond_6
    if-eqz v5, :cond_9

    if-nez v2, :cond_7

    goto :goto_1

    .line 1118
    :cond_7
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->isRunning()Z

    move-result v0

    if-nez v0, :cond_8

    .line 1119
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->startServer()Ljava/lang/String;

    .line 1121
    :cond_8
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$20;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->start(Landroid/content/Context;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_9
    :goto_1
    return-void
.end method
