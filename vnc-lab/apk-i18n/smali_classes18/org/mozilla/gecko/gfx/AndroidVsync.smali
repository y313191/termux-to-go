.class final Lorg/mozilla/gecko/gfx/AndroidVsync;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "AndroidVsync.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "AndroidVsync"


# instance fields
.field mChoreographer:Landroid/view/Choreographer;

.field private volatile mObservingVsync:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmObservingVsync(Lorg/mozilla/gecko/gfx/AndroidVsync;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mObservingVsync:Z

    return p0
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 27
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 28
    new-instance v1, Lorg/mozilla/gecko/gfx/AndroidVsync$1;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/gfx/AndroidVsync$1;-><init>(Lorg/mozilla/gecko/gfx/AndroidVsync;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 38
    return-void
.end method

.method private native nativeNotifyVsync(J)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        stubName = "NotifyVsync"
    .end annotation
.end method


# virtual methods
.method protected native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public doFrame(J)V
    .locals 1

    .line 45
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mObservingVsync:Z

    if-eqz v0, :cond_0

    .line 46
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mChoreographer:Landroid/view/Choreographer;

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 47
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/gfx/AndroidVsync;->nativeNotifyVsync(J)V

    .line 49
    :cond_0
    return-void
.end method

.method public declared-synchronized observeVsync(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 59
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mObservingVsync:Z

    if-eq v0, p1, :cond_1

    .line 60
    iput-boolean p1, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mObservingVsync:Z

    .line 62
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mChoreographer:Landroid/view/Choreographer;

    if-eqz v0, :cond_1

    .line 63
    if-eqz p1, :cond_0

    .line 64
    iget-object p1, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mChoreographer:Landroid/view/Choreographer;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    goto :goto_0

    .line 66
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mChoreographer:Landroid/view/Choreographer;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 70
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mObservingVsync:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    .line 58
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
