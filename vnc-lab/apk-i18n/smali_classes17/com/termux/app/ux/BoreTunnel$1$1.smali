.class Lcom/termux/app/ux/BoreTunnel$1$1;
.super Ljava/lang/Object;
.source "BoreTunnel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/BoreTunnel$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/BoreTunnel$1;

.field final synthetic val$cur:Ljava/lang/Process;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/BoreTunnel$1;Ljava/lang/Process;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 280
    iput-object p1, p0, Lcom/termux/app/ux/BoreTunnel$1$1;->this$0:Lcom/termux/app/ux/BoreTunnel$1;

    iput-object p2, p0, Lcom/termux/app/ux/BoreTunnel$1$1;->val$cur:Ljava/lang/Process;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 283
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/BoreTunnel$1$1;->val$cur:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    goto :goto_0

    .line 284
    :catchall_0
    move-exception v0

    .line 286
    :goto_0
    return-void
.end method
