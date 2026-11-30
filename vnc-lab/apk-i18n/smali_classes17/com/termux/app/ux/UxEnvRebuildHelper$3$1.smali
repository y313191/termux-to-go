.class Lcom/termux/app/ux/UxEnvRebuildHelper$3$1;
.super Ljava/lang/Object;
.source "UxEnvRebuildHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxEnvRebuildHelper$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$3;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxEnvRebuildHelper$3;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$3$1;->this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 175
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$3$1;->this$0:Lcom/termux/app/ux/UxEnvRebuildHelper$3;

    iget-object v0, v0, Lcom/termux/app/ux/UxEnvRebuildHelper$3;->val$act:Landroid/app/Activity;

    new-instance v1, Lcom/termux/app/ux/UxEnvRebuildHelper$3$1$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxEnvRebuildHelper$3$1$1;-><init>(Lcom/termux/app/ux/UxEnvRebuildHelper$3$1;)V

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->access$300(Landroid/app/Activity;Lcom/termux/app/ux/UxEnvRebuildHelper$Task;)V

    .line 180
    return-void
.end method
