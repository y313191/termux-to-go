.class Lcom/termux/app/ux/UxLinuxActivity$20;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 1265
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$20;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1268
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$20;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5200(Lcom/termux/app/ux/UxLinuxActivity;)Z

    move-result v0

    .line 1269
    nop

    .line 1271
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$20;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$5300(Lcom/termux/app/ux/UxLinuxActivity;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1273
    goto :goto_0

    .line 1272
    :catchall_0
    move-exception v1

    const/4 v1, 0x0

    .line 1274
    :goto_0
    nop

    .line 1275
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$20;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$3500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/termux/app/ux/UxLinuxActivity$20$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity$20$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$20;ZZ)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1284
    return-void
.end method
