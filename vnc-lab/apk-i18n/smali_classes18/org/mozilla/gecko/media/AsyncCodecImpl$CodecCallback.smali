.class Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;
.super Landroid/media/MediaCodec$Callback;
.source "AsyncCodecImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/AsyncCodecImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CodecCallback"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;
    }
.end annotation


# instance fields
.field private final mForwarder:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;

.field final synthetic this$0:Lorg/mozilla/gecko/media/AsyncCodecImpl;


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/media/AsyncCodecImpl;Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;Landroid/os/Handler;)V
    .locals 1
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

    .line 92
    iput-object p1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;->this$0:Lorg/mozilla/gecko/media/AsyncCodecImpl;

    invoke-direct {p0}, Landroid/media/MediaCodec$Callback;-><init>()V

    .line 93
    const/4 p1, 0x0

    if-nez p3, :cond_0

    move-object p3, p1

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p3

    .line 94
    :goto_0
    if-nez p3, :cond_1

    .line 96
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p3

    .line 98
    :cond_1
    if-nez p3, :cond_2

    .line 100
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    .line 103
    :cond_2
    new-instance v0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;

    invoke-direct {v0, p0, p3, p2, p1}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;-><init>(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;Landroid/os/Looper;Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder-IA;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;->mForwarder:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;

    .line 104
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/AsyncCodecImpl;Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;Landroid/os/Handler;Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;-><init>(Lorg/mozilla/gecko/media/AsyncCodecImpl;Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaCodec;Landroid/media/MediaCodec$CodecException;)V
    .locals 0

    .line 128
    iget-object p1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;->mForwarder:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;

    invoke-static {p1, p2}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->-$$Nest$monError(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;Landroid/media/MediaCodec$CodecException;)V

    .line 129
    return-void
.end method

.method public onInputBufferAvailable(Landroid/media/MediaCodec;I)V
    .locals 0

    .line 108
    iget-object p1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;->mForwarder:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;

    invoke-static {p1, p2}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->-$$Nest$monInput(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;I)V

    .line 109
    return-void
.end method

.method public onOutputBufferAvailable(Landroid/media/MediaCodec;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 0

    .line 116
    iget-object p1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;->mForwarder:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;

    invoke-static {p1, p2, p3}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->-$$Nest$monOutput(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;ILandroid/media/MediaCodec$BufferInfo;)V

    .line 117
    return-void
.end method

.method public onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .locals 0

    .line 122
    iget-object p1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;->mForwarder:Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;

    invoke-static {p1, p2}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;->-$$Nest$monOutputFormatChanged(Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback$Forwarder;Landroid/media/MediaFormat;)V

    .line 123
    return-void
.end method
