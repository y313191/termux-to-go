.class Lcom/termux/app/ux/UxEnvRebuildHelper$2$1;
.super Ljava/lang/Object;
.source "UxEnvRebuildHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxEnvRebuildHelper$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$2;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxEnvRebuildHelper$2;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$2$1;->this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 155
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$2$1;->this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$2;

    iget-object v0, v0, Lcom/termux/app/ux/UxEnvRebuildHelper$2;->val$act:Landroid/app/Activity;

    new-instance v1, Lcom/termux/app/ux/UxEnvRebuildHelper$2$1$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxEnvRebuildHelper$2$1$1;-><init>(Lcom/termux/app/ux/UxEnvRebuildHelper$2$1;)V

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$300(Landroid/app/Activity;Lcom/termux/app/ux/UxEnvRebuildHelper$Task;)V

    .line 160
    return-void
.end method
