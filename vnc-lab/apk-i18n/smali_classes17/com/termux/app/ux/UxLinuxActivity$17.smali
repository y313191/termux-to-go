.class Lcom/termux/app/ux/UxLinuxActivity$17;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->startDesktopInstall()V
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

    .line 1124
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$17;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1127
    nop

    .line 1129
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$17;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v1, "install"

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$4900(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1132
    goto :goto_0

    .line 1130
    :catchall_0
    move-exception v0

    .line 1131
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$17;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "! "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$4100(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    const/4 v0, -0x1

    .line 1133
    :goto_0
    nop

    .line 1134
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$17;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3200(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$17$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$17$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$17;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1159
    return-void
.end method
