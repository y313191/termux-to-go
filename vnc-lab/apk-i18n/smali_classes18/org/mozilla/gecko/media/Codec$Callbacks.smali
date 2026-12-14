.class final Lorg/mozilla/gecko/media/Codec$Callbacks;
.super Ljava/lang/Object;
.source "Codec.java"

# interfaces
.implements Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/Codec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Callbacks"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/media/Codec;


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/media/Codec;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 35
    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec$Callbacks;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec$Callbacks-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Codec$Callbacks;-><init>(Lorg/mozilla/gecko/media/Codec;)V

    return-void
.end method


# virtual methods
.method public onError(Lorg/mozilla/gecko/media/AsyncCodec;I)V
    .locals 4

    .line 49
    iget-object p1, p0, Lorg/mozilla/gecko/media/Codec$Callbacks;->this$0:Lorg/mozilla/gecko/media/Codec;

    sget-object v0, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "codec error:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0, v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$mreportError(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V

    .line 50
    return-void
.end method

.method public onInputBufferAvailable(Lorg/mozilla/gecko/media/AsyncCodec;I)V
    .locals 0

    .line 38
    iget-object p1, p0, Lorg/mozilla/gecko/media/Codec$Callbacks;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {p1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmInputProcessor(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/Codec$InputProcessor;

    move-result-object p1

    invoke-static {p1, p2}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$monBuffer(Lorg/mozilla/gecko/media/Codec$InputProcessor;I)V

    .line 39
    return-void
.end method

.method public onOutputBufferAvailable(Lorg/mozilla/gecko/media/AsyncCodec;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 0

    .line 44
    iget-object p1, p0, Lorg/mozilla/gecko/media/Codec$Callbacks;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {p1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmOutputProcessor(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    move-result-object p1

    invoke-static {p1, p2, p3}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$monBuffer(Lorg/mozilla/gecko/media/Codec$OutputProcessor;ILandroid/media/MediaCodec$BufferInfo;)V

    .line 45
    return-void
.end method

.method public onOutputFormatChanged(Lorg/mozilla/gecko/media/AsyncCodec;Landroid/media/MediaFormat;)V
    .locals 0

    .line 54
    iget-object p1, p0, Lorg/mozilla/gecko/media/Codec$Callbacks;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {p1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmOutputProcessor(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    move-result-object p1

    invoke-static {p1, p2}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$monFormatChanged(Lorg/mozilla/gecko/media/Codec$OutputProcessor;Landroid/media/MediaFormat;)V

    .line 55
    return-void
.end method
