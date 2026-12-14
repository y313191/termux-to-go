.class Lcom/termux/app/ux/ServicePanelView$19;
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

    .line 1228
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$19;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1231
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$19;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/ServerRoot;->init(Landroid/content/Context;)V

    .line 1232
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$19;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->init(Landroid/content/Context;)V

    .line 1233
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$19;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->init(Landroid/content/Context;)V

    .line 1234
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$19;->val$a:Landroid/app/Activity;

    const-string v1, "filesvc"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1235
    const-string v1, "web"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 1236
    const-string v3, "ftp"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 1237
    const-string v4, "tunnel_engine"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 1238
    const-string v5, "tunnel_on"

    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 1239
    if-nez v1, :cond_0

    if-nez v3, :cond_0

    if-nez v0, :cond_0

    .line 1240
    return-void

    .line 1242
    :cond_0
    iget-object v5, p0, Lcom/termux/app/ux/ServicePanelView$19;->val$a:Landroid/app/Activity;

    const-string v6, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {v5, v6}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_1

    move v5, v6

    goto :goto_0

    :cond_1
    move v5, v2

    .line 1244
    :goto_0
    invoke-static {v2}, Lcom/termux/app/ux/ServerRoot;->mode(I)I

    move-result v7

    if-nez v7, :cond_3

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    move v7, v2

    goto :goto_2

    :cond_3
    :goto_1
    move v7, v6

    .line 1246
    :goto_2
    invoke-static {v6}, Lcom/termux/app/ux/ServerRoot;->mode(I)I

    move-result v8

    if-nez v8, :cond_4

    if-eqz v5, :cond_5

    :cond_4
    move v2, v6

    .line 1248
    :cond_5
    if-eqz v1, :cond_6

    if-eqz v7, :cond_6

    .line 1249
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->startServer()Ljava/lang/String;

    .line 1251
    :cond_6
    if-eqz v3, :cond_7

    if-eqz v2, :cond_7

    .line 1252
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->startServer()I

    .line 1254
    :cond_7
    if-eqz v0, :cond_a

    .line 1255
    if-ne v4, v6, :cond_8

    .line 1256
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    .line 1257
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$19;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->start(Landroid/content/Context;)Z

    goto :goto_3

    .line 1259
    :cond_8
    if-eqz v7, :cond_a

    .line 1261
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->isRunning()Z

    move-result v0

    if-nez v0, :cond_9

    .line 1262
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->startServer()Ljava/lang/String;

    .line 1264
    :cond_9
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$19;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->start(Landroid/content/Context;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1268
    :cond_a
    :goto_3
    goto :goto_4

    .line 1267
    :catchall_0
    move-exception v0

    .line 1269
    :goto_4
    return-void
.end method
