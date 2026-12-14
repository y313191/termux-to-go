.class final Lorg/mozilla/gecko/media/SamplePool;
.super Ljava/lang/Object;
.source "SamplePool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/SamplePool$Impl;
    }
.end annotation


# instance fields
.field private final mInputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

.field private final mOutputs:Lorg/mozilla/gecko/media/SamplePool$Impl;


# direct methods
.method constructor <init>(Ljava/lang/String;Z)V
    .locals 4

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    new-instance v0, Lorg/mozilla/gecko/media/SamplePool$Impl;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " input sample pool"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/gecko/media/SamplePool$Impl;-><init>(Ljava/lang/String;ZLorg/mozilla/gecko/media/SamplePool$Impl-IA;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mInputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    .line 135
    new-instance v0, Lorg/mozilla/gecko/media/SamplePool$Impl;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " output sample pool"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2, v3}, Lorg/mozilla/gecko/media/SamplePool$Impl;-><init>(Ljava/lang/String;ZLorg/mozilla/gecko/media/SamplePool$Impl-IA;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mOutputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    .line 136
    return-void
.end method


# virtual methods
.method getInputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 1

    .line 173
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mInputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->-$$Nest$mgetBuffer(Lorg/mozilla/gecko/media/SamplePool$Impl;I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object p1

    return-object p1
.end method

.method getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 1

    .line 177
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mOutputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->-$$Nest$mgetBuffer(Lorg/mozilla/gecko/media/SamplePool$Impl;I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object p1

    return-object p1
.end method

.method obtainInput(I)Lorg/mozilla/gecko/media/Sample;
    .locals 6

    .line 147
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mInputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->-$$Nest$mobtain(Lorg/mozilla/gecko/media/SamplePool$Impl;I)Lorg/mozilla/gecko/media/Sample;

    move-result-object p1

    .line 148
    iget-object v0, p1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 149
    return-object p1
.end method

.method obtainOutput(Landroid/media/MediaCodec$BufferInfo;)Lorg/mozilla/gecko/media/Sample;
    .locals 7

    .line 153
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mOutputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    iget v1, p1, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-static {v0, v1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->-$$Nest$mobtain(Lorg/mozilla/gecko/media/SamplePool$Impl;I)Lorg/mozilla/gecko/media/Sample;

    move-result-object v0

    .line 154
    iget-object v1, v0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v3, p1, Landroid/media/MediaCodec$BufferInfo;->size:I

    iget-wide v4, p1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget v6, p1, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v2, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 155
    return-object v0
.end method

.method recycleInput(Lorg/mozilla/gecko/media/Sample;)V
    .locals 1

    .line 159
    const/4 v0, 0x0

    iput-object v0, p1, Lorg/mozilla/gecko/media/Sample;->cryptoInfo:Landroid/media/MediaCodec$CryptoInfo;

    .line 160
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mInputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->-$$Nest$mrecycle(Lorg/mozilla/gecko/media/SamplePool$Impl;Lorg/mozilla/gecko/media/Sample;)V

    .line 161
    return-void
.end method

.method recycleOutput(Lorg/mozilla/gecko/media/Sample;)V
    .locals 1

    .line 164
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mOutputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->-$$Nest$mrecycle(Lorg/mozilla/gecko/media/SamplePool$Impl;Lorg/mozilla/gecko/media/Sample;)V

    .line 165
    return-void
.end method

.method reset()V
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mInputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    invoke-static {v0}, Lorg/mozilla/gecko/media/SamplePool$Impl;->-$$Nest$mclear(Lorg/mozilla/gecko/media/SamplePool$Impl;)V

    .line 169
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mOutputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    invoke-static {v0}, Lorg/mozilla/gecko/media/SamplePool$Impl;->-$$Nest$mclear(Lorg/mozilla/gecko/media/SamplePool$Impl;)V

    .line 170
    return-void
.end method

.method setInputBufferSize(I)V
    .locals 1

    .line 139
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mInputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->-$$Nest$msetDefaultBufferSize(Lorg/mozilla/gecko/media/SamplePool$Impl;I)V

    .line 140
    return-void
.end method

.method setOutputBufferSize(I)V
    .locals 1

    .line 143
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool;->mOutputs:Lorg/mozilla/gecko/media/SamplePool$Impl;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->-$$Nest$msetDefaultBufferSize(Lorg/mozilla/gecko/media/SamplePool$Impl;I)V

    .line 144
    return-void
.end method
