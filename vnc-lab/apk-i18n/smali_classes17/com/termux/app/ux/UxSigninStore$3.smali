.class Lcom/termux/app/ux/UxSigninStore$3;
.super Ljava/lang/Object;
.source "UxSigninStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninStore;->exec(J[Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:Ljava/lang/Process;

.field final synthetic val$timeoutMs:J


# direct methods
.method constructor <init>(JLjava/lang/Process;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 434
    iput-wide p1, p0, Lcom/termux/app/ux/UxSigninStore$3;->val$timeoutMs:J

    iput-object p3, p0, Lcom/termux/app/ux/UxSigninStore$3;->val$p:Ljava/lang/Process;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 437
    :try_start_0
    iget-wide v0, p0, Lcom/termux/app/ux/UxSigninStore$3;->val$timeoutMs:J

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 438
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninStore$3;->val$p:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 440
    goto :goto_0

    .line 439
    :catchall_0
    move-exception v0

    .line 441
    :goto_0
    return-void
.end method
