.class Lorg/webrtc/HardwareVideoEncoder$1;
.super Ljava/lang/Thread;
.source "HardwareVideoEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/webrtc/HardwareVideoEncoder;->createOutputThread(Lorg/webrtc/MediaCodecWrapper;Ljava/util/concurrent/CountDownLatch;)Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/webrtc/HardwareVideoEncoder;

.field final synthetic val$deliveryStopped:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$threadCodec:Lorg/webrtc/MediaCodecWrapper;


# direct methods
.method constructor <init>(Lorg/webrtc/HardwareVideoEncoder;Ljava/util/concurrent/CountDownLatch;Lorg/webrtc/MediaCodecWrapper;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 581
    iput-object p2, p0, Lorg/webrtc/HardwareVideoEncoder$1;->val$deliveryStopped:Ljava/util/concurrent/CountDownLatch;

    iput-object p3, p0, Lorg/webrtc/HardwareVideoEncoder$1;->val$threadCodec:Lorg/webrtc/MediaCodecWrapper;

    iput-object p1, p0, Lorg/webrtc/HardwareVideoEncoder$1;->this$0:Lorg/webrtc/HardwareVideoEncoder;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 585
    nop

    :goto_0
    :try_start_0
    iget-object v0, p0, Lorg/webrtc/HardwareVideoEncoder$1;->this$0:Lorg/webrtc/HardwareVideoEncoder;

    invoke-static {v0}, Lorg/webrtc/HardwareVideoEncoder;->-$$Nest$fgetrunning(Lorg/webrtc/HardwareVideoEncoder;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 586
    iget-object v0, p0, Lorg/webrtc/HardwareVideoEncoder$1;->this$0:Lorg/webrtc/HardwareVideoEncoder;

    invoke-virtual {v0}, Lorg/webrtc/HardwareVideoEncoder;->deliverEncodedImage()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 590
    :cond_0
    iget-object v0, p0, Lorg/webrtc/HardwareVideoEncoder$1;->val$deliveryStopped:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 591
    nop

    .line 592
    iget-object v0, p0, Lorg/webrtc/HardwareVideoEncoder$1;->this$0:Lorg/webrtc/HardwareVideoEncoder;

    iget-object v1, p0, Lorg/webrtc/HardwareVideoEncoder$1;->val$threadCodec:Lorg/webrtc/MediaCodecWrapper;

    invoke-static {v0, v1}, Lorg/webrtc/HardwareVideoEncoder;->-$$Nest$mreleaseCodecOnOutputThread(Lorg/webrtc/HardwareVideoEncoder;Lorg/webrtc/MediaCodecWrapper;)V

    .line 593
    return-void

    .line 590
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/webrtc/HardwareVideoEncoder$1;->val$deliveryStopped:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 591
    throw v0
.end method
