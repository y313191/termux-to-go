.class public final Landroidx/media3/exoplayer/audio/PcmAudioUtil;
.super Ljava/lang/Object;
.source "PcmAudioUtil.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static rampUpVolume(Ljava/nio/ByteBuffer;IIII)Ljava/nio/ByteBuffer;
    .locals 9
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;
    .param p1, "pcmEncoding"    # I
    .param p2, "pcmFrameSize"    # I
    .param p3, "startFrameIndex"    # I
    .param p4, "rampFrameCount"    # I

    .line 46
    nop

    .line 47
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 48
    .local v0, "outputBuffer":Ljava/nio/ByteBuffer;
    move v1, p3

    .line 49
    .local v1, "frameIndex":I
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 50
    .local v2, "frameStartPosition":I
    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_1

    if-ge v1, p4, :cond_1

    .line 51
    invoke-static {p0, p1}, Landroidx/media3/exoplayer/audio/PcmAudioUtil;->readAs32BitIntPcm(Ljava/nio/ByteBuffer;I)I

    move-result v3

    int-to-long v3, v3

    .line 52
    .local v3, "pcm32Bit":J
    int-to-long v5, v1

    mul-long/2addr v5, v3

    int-to-long v7, p4

    div-long/2addr v5, v7

    .line 53
    .end local v3    # "pcm32Bit":J
    .local v5, "pcm32Bit":J
    long-to-int v3, v5

    invoke-static {v0, v3, p1}, Landroidx/media3/exoplayer/audio/PcmAudioUtil;->write32BitIntPcm(Ljava/nio/ByteBuffer;II)V

    .line 54
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    add-int v4, v2, p2

    if-ne v3, v4, :cond_0

    .line 55
    add-int/lit8 v1, v1, 0x1

    .line 56
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 58
    .end local v5    # "pcm32Bit":J
    :cond_0
    goto :goto_0

    .line 59
    :cond_1
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 60
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 61
    return-object v0
.end method

.method public static readAs32BitIntPcm(Ljava/nio/ByteBuffer;I)I
    .locals 14
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;
    .param p1, "pcmEncoding"    # I

    .line 72
    const-wide/high16 v0, -0x3e20000000000000L    # -2.147483648E9

    const-wide v2, 0x41dfffffffc00000L    # 2.147483647E9

    const/high16 v4, -0x31000000

    const/high16 v5, 0x4f000000

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, -0x40800000    # -1.0f

    sparse-switch p1, :sswitch_data_0

    .line 134
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 123
    :sswitch_0
    nop

    .line 125
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v8

    .line 124
    const-wide/high16 v10, -0x4010000000000000L    # -1.0

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v8 .. v13}, Landroidx/media3/common/util/Util;->constrainValue(DDD)D

    move-result-wide v4

    .line 128
    .local v4, "doubleBeValue":D
    cmpg-double v6, v4, v6

    if-gez v6, :cond_0

    .line 129
    neg-double v2, v4

    mul-double/2addr v2, v0

    double-to-int v0, v2

    return v0

    .line 131
    :cond_0
    mul-double/2addr v2, v4

    double-to-int v0, v2

    return v0

    .line 105
    .end local v4    # "doubleBeValue":D
    :sswitch_1
    nop

    .line 107
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 106
    invoke-static {v0, v10, v9}, Landroidx/media3/common/util/Util;->constrainValue(FFF)F

    move-result v0

    .line 110
    .local v0, "floatBeValue":F
    cmpg-float v1, v0, v8

    if-gez v1, :cond_1

    .line 111
    neg-float v1, v0

    mul-float/2addr v1, v4

    float-to-int v1, v1

    return v1

    .line 113
    :cond_1
    mul-float/2addr v5, v0

    float-to-int v1, v5

    return v1

    .line 116
    .end local v0    # "floatBeValue":F
    :sswitch_2
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getDouble()D

    move-result-wide v8

    const-wide/high16 v10, -0x4010000000000000L    # -1.0

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v8 .. v13}, Landroidx/media3/common/util/Util;->constrainValue(DDD)D

    move-result-wide v4

    .line 117
    .local v4, "doubleValue":D
    cmpg-double v6, v4, v6

    if-gez v6, :cond_2

    .line 118
    neg-double v2, v4

    mul-double/2addr v2, v0

    double-to-int v0, v2

    return v0

    .line 120
    :cond_2
    mul-double/2addr v2, v4

    double-to-int v0, v2

    return v0

    .line 93
    .end local v4    # "doubleValue":D
    :sswitch_3
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    .line 94
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 95
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    .line 96
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    .line 93
    return v0

    .line 84
    :sswitch_4
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    .line 85
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 86
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    .line 84
    return v0

    .line 78
    :sswitch_5
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    return v0

    .line 88
    :sswitch_6
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 89
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    .line 90
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 91
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    .line 88
    return v0

    .line 80
    :sswitch_7
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    .line 81
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 82
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    .line 80
    return v0

    .line 98
    :sswitch_8
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v0

    invoke-static {v0, v10, v9}, Landroidx/media3/common/util/Util;->constrainValue(FFF)F

    move-result v0

    .line 99
    .local v0, "floatValue":F
    cmpg-float v1, v0, v8

    if-gez v1, :cond_3

    .line 100
    neg-float v1, v0

    mul-float/2addr v1, v4

    float-to-int v1, v1

    return v1

    .line 102
    :cond_3
    mul-float/2addr v5, v0

    float-to-int v1, v5

    return v1

    .line 74
    .end local v0    # "floatValue":F
    :sswitch_9
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v0, v0, -0x80

    shl-int/lit8 v0, v0, 0x18

    return v0

    .line 76
    :sswitch_a
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    return v0

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_a
        0x3 -> :sswitch_9
        0x4 -> :sswitch_8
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

.method public static write32BitIntPcm(Ljava/nio/ByteBuffer;II)V
    .locals 6
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;
    .param p1, "pcm32bit"    # I
    .param p2, "pcmEncoding"    # I

    .line 147
    const-wide/high16 v0, -0x3e20000000000000L    # -2.147483648E9

    const-wide v2, 0x41dfffffffc00000L    # 2.147483647E9

    const/high16 v4, -0x31000000

    const/high16 v5, 0x4f000000

    sparse-switch p2, :sswitch_data_0

    .line 214
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 206
    :sswitch_0
    if-gez p1, :cond_0

    .line 207
    int-to-double v2, p1

    neg-double v2, v2

    div-double/2addr v2, v0

    .local v2, "doubleValue":D
    goto :goto_0

    .line 209
    .end local v2    # "doubleValue":D
    :cond_0
    int-to-double v0, p1

    div-double v2, v0, v2

    .line 211
    .restart local v2    # "doubleValue":D
    :goto_0
    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 212
    return-void

    .line 190
    .end local v2    # "doubleValue":D
    :sswitch_1
    if-gez p1, :cond_1

    .line 191
    int-to-float v0, p1

    neg-float v0, v0

    div-float/2addr v0, v4

    .local v0, "floatValue":F
    goto :goto_1

    .line 193
    .end local v0    # "floatValue":F
    :cond_1
    int-to-float v0, p1

    div-float/2addr v0, v5

    .line 195
    .restart local v0    # "floatValue":F
    :goto_1
    invoke-static {v0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 196
    return-void

    .line 198
    .end local v0    # "floatValue":F
    :sswitch_2
    if-gez p1, :cond_2

    .line 199
    int-to-double v2, p1

    neg-double v2, v2

    div-double/2addr v2, v0

    invoke-virtual {p0, v2, v3}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    goto :goto_2

    .line 201
    :cond_2
    int-to-double v0, p1

    div-double/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    .line 203
    :goto_2
    return-void

    .line 167
    :sswitch_3
    shr-int/lit8 v0, p1, 0x18

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 168
    shr-int/lit8 v0, p1, 0x10

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 169
    shr-int/lit8 v0, p1, 0x8

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 170
    int-to-byte v0, p1

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 171
    return-void

    .line 173
    :sswitch_4
    shr-int/lit8 v0, p1, 0x18

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 174
    shr-int/lit8 v0, p1, 0x10

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 175
    shr-int/lit8 v0, p1, 0x8

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 176
    return-void

    .line 178
    :sswitch_5
    shr-int/lit8 v0, p1, 0x18

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 179
    shr-int/lit8 v0, p1, 0x10

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 180
    return-void

    .line 149
    :sswitch_6
    int-to-byte v0, p1

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 150
    shr-int/lit8 v0, p1, 0x8

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 151
    shr-int/lit8 v0, p1, 0x10

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 152
    shr-int/lit8 v0, p1, 0x18

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 153
    return-void

    .line 155
    :sswitch_7
    shr-int/lit8 v0, p1, 0x8

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 156
    shr-int/lit8 v0, p1, 0x10

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 157
    shr-int/lit8 v0, p1, 0x18

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 158
    return-void

    .line 182
    :sswitch_8
    if-gez p1, :cond_3

    .line 183
    int-to-float v0, p1

    neg-float v0, v0

    div-float/2addr v0, v4

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    goto :goto_3

    .line 185
    :cond_3
    int-to-float v0, p1

    div-float/2addr v0, v5

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 187
    :goto_3
    return-void

    .line 164
    :sswitch_9
    shr-int/lit8 v0, p1, 0x18

    add-int/lit16 v0, v0, 0x80

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 165
    return-void

    .line 160
    :sswitch_a
    shr-int/lit8 v0, p1, 0x10

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 161
    shr-int/lit8 v0, p1, 0x18

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 162
    return-void

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_a
        0x3 -> :sswitch_9
        0x4 -> :sswitch_8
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
