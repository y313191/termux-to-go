.class Lorg/webrtc/VideoSource$1;
.super Ljava/lang/Object;
.source "VideoSource.java"

# interfaces
.implements Lorg/webrtc/CapturerObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/VideoSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/webrtc/VideoSource;


# direct methods
.method public static synthetic $r8$lambda$BjyChM6mcZJ-72cBesXTlOa5rnU(Lorg/webrtc/VideoSource$1;Lorg/webrtc/VideoFrame;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/webrtc/VideoSource$1;->lambda$onFrameCaptured$0(Lorg/webrtc/VideoFrame;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Qov49E64Rj34d7bPnfzDrDFUfVs(Lorg/webrtc/VideoSource$1;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/webrtc/VideoSource$1;->lambda$onCapturerStarted$0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$iVpnQqoUJAnjYvxm_bz9O_IRyX0(Lorg/webrtc/VideoSource$1;)V
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/VideoSource$1;->lambda$onCapturerStopped$0()V

    return-void
.end method

.method constructor <init>(Lorg/webrtc/VideoSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 38
    iput-object p1, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onCapturerStarted$0(Z)V
    .locals 2

    .line 43
    iget-object v0, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v0}, Lorg/webrtc/VideoSource;->-$$Nest$fgetnativeAndroidVideoTrackSource(Lorg/webrtc/VideoSource;)Lorg/webrtc/NativeAndroidVideoTrackSource;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/webrtc/NativeAndroidVideoTrackSource;->setState(Z)V

    .line 44
    iget-object v0, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v0}, Lorg/webrtc/VideoSource;->-$$Nest$fgetvideoProcessorLock(Lorg/webrtc/VideoSource;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 45
    :try_start_0
    iget-object v1, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v1, p1}, Lorg/webrtc/VideoSource;->-$$Nest$fputisCapturerRunning(Lorg/webrtc/VideoSource;Z)V

    .line 46
    iget-object v1, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v1}, Lorg/webrtc/VideoSource;->-$$Nest$fgetvideoProcessor(Lorg/webrtc/VideoSource;)Lorg/webrtc/VideoProcessor;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 47
    iget-object v1, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v1}, Lorg/webrtc/VideoSource;->-$$Nest$fgetvideoProcessor(Lorg/webrtc/VideoSource;)Lorg/webrtc/VideoProcessor;

    move-result-object v1

    invoke-interface {v1, p1}, Lorg/webrtc/VideoProcessor;->onCapturerStarted(Z)V

    .line 49
    :cond_0
    monitor-exit v0

    .line 50
    return-void

    .line 49
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private synthetic lambda$onCapturerStopped$0()V
    .locals 3

    .line 57
    iget-object v0, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v0}, Lorg/webrtc/VideoSource;->-$$Nest$fgetnativeAndroidVideoTrackSource(Lorg/webrtc/VideoSource;)Lorg/webrtc/NativeAndroidVideoTrackSource;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeAndroidVideoTrackSource;->setState(Z)V

    .line 58
    iget-object v0, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v0}, Lorg/webrtc/VideoSource;->-$$Nest$fgetvideoProcessorLock(Lorg/webrtc/VideoSource;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 59
    :try_start_0
    iget-object v2, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v2, v1}, Lorg/webrtc/VideoSource;->-$$Nest$fputisCapturerRunning(Lorg/webrtc/VideoSource;Z)V

    .line 60
    iget-object v1, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v1}, Lorg/webrtc/VideoSource;->-$$Nest$fgetvideoProcessor(Lorg/webrtc/VideoSource;)Lorg/webrtc/VideoProcessor;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 61
    iget-object v1, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v1}, Lorg/webrtc/VideoSource;->-$$Nest$fgetvideoProcessor(Lorg/webrtc/VideoSource;)Lorg/webrtc/VideoProcessor;

    move-result-object v1

    invoke-interface {v1}, Lorg/webrtc/VideoProcessor;->onCapturerStopped()V

    .line 63
    :cond_0
    monitor-exit v0

    .line 64
    return-void

    .line 63
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private synthetic lambda$onFrameCaptured$0(Lorg/webrtc/VideoFrame;)V
    .locals 3

    .line 71
    iget-object v0, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v0}, Lorg/webrtc/VideoSource;->-$$Nest$fgetnativeAndroidVideoTrackSource(Lorg/webrtc/VideoSource;)Lorg/webrtc/NativeAndroidVideoTrackSource;

    move-result-object v0

    .line 72
    invoke-virtual {v0, p1}, Lorg/webrtc/NativeAndroidVideoTrackSource;->adaptFrame(Lorg/webrtc/VideoFrame;)Lorg/webrtc/VideoProcessor$FrameAdaptationParameters;

    move-result-object v0

    .line 73
    iget-object v1, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v1}, Lorg/webrtc/VideoSource;->-$$Nest$fgetvideoProcessorLock(Lorg/webrtc/VideoSource;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 74
    :try_start_0
    iget-object v2, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v2}, Lorg/webrtc/VideoSource;->-$$Nest$fgetvideoProcessor(Lorg/webrtc/VideoSource;)Lorg/webrtc/VideoProcessor;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 75
    iget-object v2, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v2}, Lorg/webrtc/VideoSource;->-$$Nest$fgetvideoProcessor(Lorg/webrtc/VideoSource;)Lorg/webrtc/VideoProcessor;

    move-result-object v2

    invoke-interface {v2, p1, v0}, Lorg/webrtc/VideoProcessor;->onFrameCaptured(Lorg/webrtc/VideoFrame;Lorg/webrtc/VideoProcessor$FrameAdaptationParameters;)V

    .line 76
    monitor-exit v1

    return-void

    .line 78
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    nop

    .line 81
    invoke-static {p1, v0}, Lorg/webrtc/VideoProcessor;->applyFrameAdaptationParameters(Lorg/webrtc/VideoFrame;Lorg/webrtc/VideoProcessor$FrameAdaptationParameters;)Lorg/webrtc/VideoFrame;

    move-result-object p1

    .line 82
    if-eqz p1, :cond_1

    .line 83
    iget-object v0, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    invoke-static {v0}, Lorg/webrtc/VideoSource;->-$$Nest$fgetnativeAndroidVideoTrackSource(Lorg/webrtc/VideoSource;)Lorg/webrtc/NativeAndroidVideoTrackSource;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/webrtc/NativeAndroidVideoTrackSource;->onFrameCaptured(Lorg/webrtc/VideoFrame;)V

    .line 84
    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->release()V

    .line 86
    :cond_1
    return-void

    .line 78
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method


# virtual methods
.method public onCapturerStarted(Z)V
    .locals 2

    .line 41
    iget-object v0, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    new-instance v1, Lorg/webrtc/VideoSource$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/webrtc/VideoSource$1$$ExternalSyntheticLambda0;-><init>(Lorg/webrtc/VideoSource$1;Z)V

    invoke-virtual {v0, v1}, Lorg/webrtc/VideoSource;->runWithReference(Ljava/lang/Runnable;)V

    .line 51
    return-void
.end method

.method public onCapturerStopped()V
    .locals 2

    .line 55
    iget-object v0, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    new-instance v1, Lorg/webrtc/VideoSource$1$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lorg/webrtc/VideoSource$1$$ExternalSyntheticLambda2;-><init>(Lorg/webrtc/VideoSource$1;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/VideoSource;->runWithReference(Ljava/lang/Runnable;)V

    .line 65
    return-void
.end method

.method public onFrameCaptured(Lorg/webrtc/VideoFrame;)V
    .locals 2

    .line 69
    iget-object v0, p0, Lorg/webrtc/VideoSource$1;->this$0:Lorg/webrtc/VideoSource;

    new-instance v1, Lorg/webrtc/VideoSource$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lorg/webrtc/VideoSource$1$$ExternalSyntheticLambda1;-><init>(Lorg/webrtc/VideoSource$1;Lorg/webrtc/VideoFrame;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/VideoSource;->runWithReference(Ljava/lang/Runnable;)V

    .line 87
    return-void
.end method
