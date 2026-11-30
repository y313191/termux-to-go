.class Lcom/termux/app/ux/UxLinuxActivity$19;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->dropPartialRootfs()V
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

    .line 1115
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$19;->val$dir:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1118
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$19;->val$dir:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$4200(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V

    .line 1119
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$3500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$19$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$19$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$19;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1126
    return-void
.end method
