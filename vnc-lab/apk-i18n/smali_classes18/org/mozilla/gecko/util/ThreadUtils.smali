.class public final Lorg/mozilla/gecko/util/ThreadUtils;
.super Ljava/lang/Object;
.source "ThreadUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "ThreadUtils"

.field public static sGeckoHandler:Landroid/os/Handler;

.field public static volatile sGeckoThread:Ljava/lang/Thread;

.field private static final sUiHandler:Landroid/os/Handler;

.field private static final sUiThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiThread:Ljava/lang/Thread;

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static assertOnGeckoThread()V
    .locals 2

    .line 86
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoThread:Ljava/lang/Thread;

    sget-object v1, Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;->THROW:Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnThread(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V

    .line 87
    return-void
.end method

.method public static assertOnHandlerThread()V
    .locals 2

    .line 91
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 94
    return-void

    .line 92
    :cond_0
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    const-string v1, "Must be ran on a thread with a Handler!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static assertOnThread(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V
    .locals 1

    .line 104
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnThreadComparison(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;Z)V

    .line 105
    return-void
.end method

.method private static assertOnThreadComparison(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;Z)V
    .locals 7

    .line 109
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 110
    if-ne v0, p0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ne v1, p2, :cond_1

    .line 111
    return-void

    .line 114
    :cond_1
    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->getThreadId(Ljava/lang/Thread;)J

    move-result-wide v1

    .line 115
    invoke-static {p0}, Lorg/mozilla/gecko/util/ThreadUtils;->getThreadId(Ljava/lang/Thread;)J

    move-result-wide v3

    .line 118
    const-string v5, " (\""

    if-eqz p2, :cond_2

    .line 119
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Expected thread "

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 123
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "\"), but running on thread "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 127
    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "\")"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 130
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Expected anything but "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 134
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "\"), but running there."

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 138
    :goto_1
    new-instance p2, Ljava/lang/IllegalThreadStateException;

    invoke-direct {p2, p0}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    .line 140
    invoke-virtual {p1}, Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;->ordinal()I

    move-result p0

    packed-switch p0, :pswitch_data_0

    .line 144
    const-string p0, "ThreadUtils"

    const-string p1, "Method called on wrong thread!"

    invoke-static {p0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 146
    return-void

    .line 142
    :pswitch_0
    throw p2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public static assertOnUiThread()V
    .locals 2

    .line 82
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiThread()Ljava/lang/Thread;

    move-result-object v0

    sget-object v1, Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;->THROW:Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnThread(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V

    .line 83
    return-void
.end method

.method public static assertOnUiThread(Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V
    .locals 1

    .line 78
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnThread(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V

    .line 79
    return-void
.end method

.method public static getBackgroundHandler()Landroid/os/Handler;
    .locals 1

    .line 70
    invoke-static {}, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method public static getThreadId(Ljava/lang/Thread;)J
    .locals 2

    .line 154
    invoke-virtual {p0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getUiHandler()Landroid/os/Handler;
    .locals 1

    .line 38
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public static getUiThread()Ljava/lang/Thread;
    .locals 1

    .line 34
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiThread:Ljava/lang/Thread;

    return-object v0
.end method

.method public static isOnThread(Ljava/lang/Thread;)Z
    .locals 1

    .line 158
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isOnUiThread()Z
    .locals 1

    .line 149
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnThread(Ljava/lang/Thread;)Z

    move-result v0

    return v0
.end method

.method public static postToBackgroundThread(Ljava/lang/Runnable;)V
    .locals 0

    .line 74
    invoke-static {p0}, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->post(Ljava/lang/Runnable;)V

    .line 75
    return-void
.end method

.method public static postToUiThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 58
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 59
    return-void
.end method

.method public static postToUiThreadDelayed(Ljava/lang/Runnable;J)V
    .locals 1

    .line 62
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 63
    return-void
.end method

.method public static removeUiThreadCallbacks(Ljava/lang/Runnable;)V
    .locals 1

    .line 66
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 67
    return-void
.end method

.method public static runOnUiThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 49
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnUiThread()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 50
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 51
    return-void

    .line 54
    :cond_0
    invoke-static {p0}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThread(Ljava/lang/Runnable;)V

    .line 55
    return-void
.end method

.method public static warnOnHandlerThread()V
    .locals 2

    .line 98
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    .line 99
    const-string v0, "ThreadUtils"

    const-string v1, "The GeckoResult cannot be checked on this thread!"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    :cond_0
    return-void
.end method
