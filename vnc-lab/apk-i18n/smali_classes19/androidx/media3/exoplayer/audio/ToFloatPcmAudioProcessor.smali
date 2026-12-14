.class public final Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;
.super Landroidx/media3/common/audio/BaseAudioProcessor;
.source "ToFloatPcmAudioProcessor.java"


# static fields
.field private static final PCM_32_BIT_INT_TO_PCM_32_BIT_FLOAT_FACTOR:D = 4.656612875245797E-10


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Landroidx/media3/common/audio/BaseAudioProcessor;-><init>()V

    return-void
.end method

.method private static writePcm32BitFloat(ILjava/nio/ByteBuffer;)V
    .locals 4
    .param p0, "pcm32BitInt"    # I
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    .line 162
    const-wide v0, 0x3e00000000200000L    # 4.656612875245797E-10

    int-to-double v2, p0

    mul-double/2addr v2, v0

    double-to-float v0, v2

    .line 163
    .local v0, "pcm32BitFloat":F
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    :goto_0
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 164
    return-void
.end method


# virtual methods
.method public onConfigure(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    .locals 5
    .param p1, "inputAudioFormat"    # Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/audio/AudioProcessor$UnhandledAudioFormatException;
        }
    .end annotation

    .line 53
    iget v0, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    .line 54
    .local v0, "encoding":I
    invoke-static {v0}, Landroidx/media3/common/util/Util;->isEncodingLinearPcm(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 57
    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 58
    new-instance v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v3, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    iget v4, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    invoke-direct {v2, v3, v4, v1}, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;-><init>(III)V

    goto :goto_0

    .line 60
    :cond_0
    sget-object v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->NOT_SET:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    .line 57
    :goto_0
    return-object v2

    .line 55
    :cond_1
    new-instance v1, Landroidx/media3/common/audio/AudioProcessor$UnhandledAudioFormatException;

    invoke-direct {v1, p1}, Landroidx/media3/common/audio/AudioProcessor$UnhandledAudioFormatException;-><init>(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)V

    throw v1
.end method

.method public queueInput(Ljava/nio/ByteBuffer;)V
    .locals 9
    .param p1, "inputBuffer"    # Ljava/nio/ByteBuffer;

    .line 65
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 66
    .local v0, "position":I
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    .line 67
    .local v1, "limit":I
    sub-int v2, v1, v0

    .line 70
    .local v2, "size":I
    iget-object v3, p0, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->inputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v3, v3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    const/4 v4, 0x0

    sparse-switch v3, :sswitch_data_0

    .line 148
    new-instance v3, Ljava/lang/IllegalStateException;

    invoke-direct {v3}, Ljava/lang/IllegalStateException;-><init>()V

    throw v3

    .line 137
    :sswitch_0
    div-int/lit8 v3, v2, 0x2

    invoke-virtual {p0, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 138
    .local v3, "buffer":Ljava/nio/ByteBuffer;
    move v4, v0

    .local v4, "i":I
    :goto_0
    if-ge v4, v1, :cond_0

    .line 139
    nop

    .line 140
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v5

    double-to-float v5, v5

    .line 139
    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 138
    add-int/lit8 v4, v4, 0x8

    goto :goto_0

    .line 142
    .end local v4    # "i":I
    :cond_0
    goto/16 :goto_a

    .line 125
    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    :sswitch_1
    invoke-virtual {p0, v2}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 126
    .restart local v3    # "buffer":Ljava/nio/ByteBuffer;
    move v4, v0

    .restart local v4    # "i":I
    :goto_1
    if-ge v4, v1, :cond_1

    .line 127
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 126
    add-int/lit8 v4, v4, 0x4

    goto :goto_1

    .line 129
    .end local v4    # "i":I
    :cond_1
    goto/16 :goto_a

    .line 131
    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    :sswitch_2
    div-int/lit8 v3, v2, 0x2

    invoke-virtual {p0, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 132
    .restart local v3    # "buffer":Ljava/nio/ByteBuffer;
    move v4, v0

    .restart local v4    # "i":I
    :goto_2
    if-ge v4, v1, :cond_2

    .line 133
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->getDouble(I)D

    move-result-wide v5

    double-to-float v5, v5

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 132
    add-int/lit8 v4, v4, 0x8

    goto :goto_2

    .line 135
    .end local v4    # "i":I
    :cond_2
    goto/16 :goto_a

    .line 118
    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    :sswitch_3
    invoke-virtual {p0, v2}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 119
    .restart local v3    # "buffer":Ljava/nio/ByteBuffer;
    move v4, v0

    .restart local v4    # "i":I
    :goto_3
    if-ge v4, v1, :cond_3

    .line 120
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v5

    .line 121
    .local v5, "pcm32BitInteger":I
    invoke-static {v5, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->writePcm32BitFloat(ILjava/nio/ByteBuffer;)V

    .line 119
    .end local v5    # "pcm32BitInteger":I
    add-int/lit8 v4, v4, 0x4

    goto :goto_3

    .line 123
    .end local v4    # "i":I
    :cond_3
    goto/16 :goto_a

    .line 102
    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    :sswitch_4
    div-int/lit8 v3, v2, 0x3

    mul-int/lit8 v3, v3, 0x4

    invoke-virtual {p0, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 103
    .restart local v3    # "buffer":Ljava/nio/ByteBuffer;
    move v5, v0

    .local v5, "i":I
    :goto_4
    if-ge v5, v1, :cond_4

    .line 104
    nop

    .line 106
    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v6

    add-int/lit8 v7, v5, 0x1

    invoke-virtual {p1, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    add-int/lit8 v8, v5, 0x2

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    .line 105
    invoke-static {v6, v7, v8, v4}, Lcom/google/common/primitives/Ints;->fromBytes(BBBB)I

    move-result v6

    .line 107
    .local v6, "pcm32BitInteger":I
    invoke-static {v6, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->writePcm32BitFloat(ILjava/nio/ByteBuffer;)V

    .line 103
    .end local v6    # "pcm32BitInteger":I
    add-int/lit8 v5, v5, 0x3

    goto :goto_4

    .line 109
    .end local v5    # "i":I
    :cond_4
    goto/16 :goto_a

    .line 86
    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    :sswitch_5
    mul-int/lit8 v3, v2, 0x2

    invoke-virtual {p0, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 87
    .restart local v3    # "buffer":Ljava/nio/ByteBuffer;
    move v4, v0

    .restart local v4    # "i":I
    :goto_5
    if-ge v4, v1, :cond_5

    .line 88
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v5

    invoke-static {v5}, Ljava/lang/Short;->reverseBytes(S)S

    move-result v5

    shl-int/lit8 v5, v5, 0x10

    .line 89
    .local v5, "pcm32BitInteger":I
    invoke-static {v5, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->writePcm32BitFloat(ILjava/nio/ByteBuffer;)V

    .line 87
    .end local v5    # "pcm32BitInteger":I
    add-int/lit8 v4, v4, 0x2

    goto :goto_5

    .line 91
    .end local v4    # "i":I
    :cond_5
    goto/16 :goto_a

    .line 111
    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    :sswitch_6
    invoke-virtual {p0, v2}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 112
    .restart local v3    # "buffer":Ljava/nio/ByteBuffer;
    move v4, v0

    .restart local v4    # "i":I
    :goto_6
    if-ge v4, v1, :cond_6

    .line 113
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    .line 114
    .restart local v5    # "pcm32BitInteger":I
    invoke-static {v5, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->writePcm32BitFloat(ILjava/nio/ByteBuffer;)V

    .line 112
    .end local v5    # "pcm32BitInteger":I
    add-int/lit8 v4, v4, 0x4

    goto :goto_6

    .line 116
    .end local v4    # "i":I
    :cond_6
    goto :goto_a

    .line 93
    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    :sswitch_7
    div-int/lit8 v3, v2, 0x3

    mul-int/lit8 v3, v3, 0x4

    invoke-virtual {p0, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 94
    .restart local v3    # "buffer":Ljava/nio/ByteBuffer;
    move v5, v0

    .local v5, "i":I
    :goto_7
    if-ge v5, v1, :cond_7

    .line 95
    add-int/lit8 v6, v5, 0x2

    .line 97
    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v6

    add-int/lit8 v7, v5, 0x1

    invoke-virtual {p1, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    .line 96
    invoke-static {v6, v7, v8, v4}, Lcom/google/common/primitives/Ints;->fromBytes(BBBB)I

    move-result v6

    .line 98
    .restart local v6    # "pcm32BitInteger":I
    invoke-static {v6, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->writePcm32BitFloat(ILjava/nio/ByteBuffer;)V

    .line 94
    .end local v6    # "pcm32BitInteger":I
    add-int/lit8 v5, v5, 0x3

    goto :goto_7

    .line 100
    .end local v5    # "i":I
    :cond_7
    goto :goto_a

    .line 72
    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    :sswitch_8
    mul-int/lit8 v3, v2, 0x4

    invoke-virtual {p0, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 73
    .restart local v3    # "buffer":Ljava/nio/ByteBuffer;
    move v4, v0

    .restart local v4    # "i":I
    :goto_8
    if-ge v4, v1, :cond_8

    .line 74
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v5, v5, -0x80

    shl-int/lit8 v5, v5, 0x18

    .line 75
    .local v5, "pcm32BitInteger":I
    invoke-static {v5, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->writePcm32BitFloat(ILjava/nio/ByteBuffer;)V

    .line 73
    .end local v5    # "pcm32BitInteger":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 77
    .end local v4    # "i":I
    :cond_8
    goto :goto_a

    .line 79
    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    :sswitch_9
    mul-int/lit8 v3, v2, 0x2

    invoke-virtual {p0, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->replaceOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 80
    .restart local v3    # "buffer":Ljava/nio/ByteBuffer;
    move v4, v0

    .restart local v4    # "i":I
    :goto_9
    if-ge v4, v1, :cond_9

    .line 81
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v5

    shl-int/lit8 v5, v5, 0x10

    .line 82
    .restart local v5    # "pcm32BitInteger":I
    invoke-static {v5, v3}, Landroidx/media3/exoplayer/audio/ToFloatPcmAudioProcessor;->writePcm32BitFloat(ILjava/nio/ByteBuffer;)V

    .line 80
    .end local v5    # "pcm32BitInteger":I
    add-int/lit8 v4, v4, 0x2

    goto :goto_9

    .line 84
    .end local v4    # "i":I
    :cond_9
    nop

    .line 151
    :goto_a
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v4

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 152
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 153
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_9
        0x3 -> :sswitch_8
        0x15 -> :sswitch_7
        0x16 -> :sswitch_6
        0x10000000 -> :sswitch_5
        0x50000000 -> :sswitch_4
        0x60000000 -> :sswitch_3
        0x70000000 -> :sswitch_2
        0x71000000 -> :sswitch_1
        0x72000000 -> :sswitch_0
    .end sparse-switch
.end method
