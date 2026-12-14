.class public final Landroidx/media3/common/util/WavUtil;
.super Ljava/lang/Object;
.source "WavUtil.java"


# static fields
.field public static final DATA_FOURCC:I = 0x64617461

.field public static final DS64_FOURCC:I = 0x64733634

.field public static final FACT_FOURCC:I = 0x66616374

.field public static final FMT_FOURCC:I = 0x666d7420

.field public static final RF64_FOURCC:I = 0x52463634

.field public static final RIFF_FOURCC:I = 0x52494646

.field public static final TYPE_ALAW:I = 0x6

.field public static final TYPE_FLOAT:I = 0x3

.field public static final TYPE_IMA_ADPCM:I = 0x11

.field public static final TYPE_MLAW:I = 0x7

.field public static final TYPE_PCM:I = 0x1

.field public static final TYPE_WAVE_FORMAT_EXTENSIBLE:I = 0xfffe

.field public static final WAVE_FOURCC:I = 0x57415645


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 143
    return-void
.end method

.method public static getPcmEncodingForType(II)I
    .locals 1
    .param p0, "type"    # I
    .param p1, "bitsPerSample"    # I

    .line 101
    sparse-switch p0, :sswitch_data_0

    .line 108
    const/4 v0, 0x0

    return v0

    .line 106
    :sswitch_0
    invoke-static {p1}, Landroidx/media3/common/util/Util;->getFloatPcmEncoding(I)I

    move-result v0

    return v0

    .line 104
    :sswitch_1
    invoke-static {p1}, Landroidx/media3/common/util/Util;->getPcmEncoding(I)I

    move-result v0

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x3 -> :sswitch_0
        0xfffe -> :sswitch_1
    .end sparse-switch
.end method

.method public static getTypeForPcmEncoding(I)I
    .locals 1
    .param p0, "pcmEncoding"    # I

    .line 74
    sparse-switch p0, :sswitch_data_0

    .line 92
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 82
    :sswitch_0
    const/4 v0, 0x3

    return v0

    .line 79
    :sswitch_1
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_1
        0x3 -> :sswitch_1
        0x4 -> :sswitch_0
        0x15 -> :sswitch_1
        0x16 -> :sswitch_1
        0x70000000 -> :sswitch_0
    .end sparse-switch
.end method

.method public static isChannelMaskValid(II)Z
    .locals 1
    .param p0, "channelMask"    # I
    .param p1, "channelCount"    # I

    .line 120
    shr-int/lit8 v0, p0, 0x12

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 121
    invoke-static {p0}, Ljava/lang/Integer;->bitCount(I)I

    move-result v0

    if-ne v0, p1, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 120
    :goto_0
    return v0
.end method

.method public static mapToAudioFormatChannelMask(I)I
    .locals 1
    .param p0, "wavChannelMask"    # I

    .line 133
    if-nez p0, :cond_0

    .line 134
    const/4 v0, -0x1

    return v0

    .line 138
    :cond_0
    shl-int/lit8 v0, p0, 0x2

    return v0
.end method
