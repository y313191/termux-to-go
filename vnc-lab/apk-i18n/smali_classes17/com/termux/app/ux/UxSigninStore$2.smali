.class Lcom/termux/app/ux/UxSigninStore$2;
.super Ljava/lang/Object;
.source "UxSigninStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninStore;->run([Ljava/lang/String;Lcom/termux/app/ux/UxSigninStore$Sink;J)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$proc:Ljava/lang/Process;

.field final synthetic val$timeoutMs:J


# direct methods
.method constructor <init>(JLjava/lang/Process;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 397
    iput-wide p1, p0, Lcom/termux/app/ux/UxSigninStore$2;->val$timeoutMs:J

    iput-object p3, p0, Lcom/termux/app/ux/UxSigninStore$2;->val$proc:Ljava/lang/Process;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 400
    :try_start_0
    iget-wide v0, p0, Lcom/termux/app/ux/UxSigninStore$2;->val$timeoutMs:J

    const-wide/16 v2, 0x7530

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 401
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninStore$2;->val$proc:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 403
    goto :goto_0

    .line 402
    :catchall_0
    move-exception v0

    .line 404
    :goto_0
    return-void
.end method
