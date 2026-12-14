.class Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;
.super Landroid/os/Handler;
.source "AsyncCodecImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Forwarder"
.end annotation


# static fields
.field private static final MSG_ERROR:I = 0x4

.field private static final MSG_INPUT_BUFFER_AVAILABLE:I = 0x1

.field private static final MSG_OUTPUT_BUFFER_AVAILABLE:I = 0x2

.field private static final MSG_OUTPUT_FORMAT_CHANGE:I = 0x3


# instance fields
.field private final mTarget:Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;

.field final synthetic this$1:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;


# direct methods
.method static bridge synthetic -$$Nest$monError(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;Landroid/media/MediaCodec$CodecException;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->onError(Landroid/media/MediaCodec$CodecException;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monInput(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;I)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->onInput(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monOutput(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->onOutput(ILandroid/media/MediaCodec$BufferInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monOutputFormatChanged(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;Landroid/media/MediaFormat;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->onOutputFormatChanged(Landroid/media/MediaFormat;)V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;Landroid/os/Looper;Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->this$1:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;

    .line 37
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 38
    iput-object p3, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->mTarget:Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;

    .line 39
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;Landroid/os/Looper;Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;-><init>(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;Landroid/os/Looper;Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;)V

    return-void
.end method

.method private notify(Landroid/os/Message;)V
    .locals 2

    .line 70
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {p0}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 71
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->handleMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 73
    :cond_0
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->sendMessage(Landroid/os/Message;)Z

    .line 75
    :goto_0
    return-void
.end method

.method private onError(Landroid/media/MediaCodec$CodecException;)V
    .locals 1

    .line 87
    invoke-virtual {p1}, Landroid/media/MediaCodec$CodecException;->printStackTrace()V

    .line 88
    invoke-virtual {p1}, Landroid/media/MediaCodec$CodecException;->getErrorCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->notify(Landroid/os/Message;)V

    .line 89
    return-void
.end method

.method private onInput(I)V
    .locals 2

    .line 66
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->notify(Landroid/os/Message;)V

    .line 67
    return-void
.end method

.method private onOutput(ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 2

    .line 78
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1, p2}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 79
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->notify(Landroid/os/Message;)V

    .line 80
    return-void
.end method

.method private onOutputFormatChanged(Landroid/media/MediaFormat;)V
    .locals 1

    .line 83
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->notify(Landroid/os/Message;)V

    .line 84
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 43
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 61
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 58
    :pswitch_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->mTarget:Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;

    iget-object v1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->this$1:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;

    iget-object v1, v1, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;->this$0:Lorg/mozilla/gecko/media/AsyncCodecImpl;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-interface {v0, v1, p1}, Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;->onError(Lorg/mozilla/gecko/media/AsyncCodec;I)V

    .line 59
    goto :goto_0

    .line 54
    :pswitch_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->mTarget:Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;

    iget-object v1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->this$1:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;

    iget-object v1, v1, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;->this$0:Lorg/mozilla/gecko/media/AsyncCodecImpl;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/media/MediaFormat;

    invoke-interface {v0, v1, p1}, Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;->onOutputFormatChanged(Lorg/mozilla/gecko/media/AsyncCodec;Landroid/media/MediaFormat;)V

    .line 56
    goto :goto_0

    .line 48
    :pswitch_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->mTarget:Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;

    iget-object v1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->this$1:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;

    iget-object v1, v1, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;->this$0:Lorg/mozilla/gecko/media/AsyncCodecImpl;

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/media/MediaCodec$BufferInfo;

    invoke-interface {v0, v1, v2, p1}, Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;->onOutputBufferAvailable(Lorg/mozilla/gecko/media/AsyncCodec;ILandroid/media/MediaCodec$BufferInfo;)V

    .line 52
    goto :goto_0

    .line 45
    :pswitch_3
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->mTarget:Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;

    iget-object v1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->this$1:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;

    iget-object v1, v1, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;->this$0:Lorg/mozilla/gecko/media/AsyncCodecImpl;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-interface {v0, v1, p1}, Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;->onInputBufferAvailable(Lorg/mozilla/gecko/media/AsyncCodec;I)V

    .line 46
    nop

    .line 63
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
