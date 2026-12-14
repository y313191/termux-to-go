.class Lorg/mozilla/gecko/GeckoThread$1;
.super Ljava/lang/Object;
.source "GeckoThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 126
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 129
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->-$$Nest$sfgetsUiThreadCallbackTime()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    const-wide v1, 0x7fffffffffffffffL

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 131
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->runUiThreadCallback()J

    move-result-wide v0

    .line 132
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    .line 133
    invoke-static {v0, v1}, Lorg/mozilla/gecko/GeckoThread;->-$$Nest$smscheduleAndroidUiThreadCallback(J)V

    .line 135
    :cond_0
    return-void
.end method
