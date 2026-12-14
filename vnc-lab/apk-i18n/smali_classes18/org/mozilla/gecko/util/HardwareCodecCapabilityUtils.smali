.class public final Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;
.super Ljava/lang/Object;
.source "HardwareCodecCapabilityUtils.java"


# static fields
.field private static final AV1_MIME_TYPE:Ljava/lang/String; = "video/av01"

.field private static final COLOR_FORMAT_NOT_SUPPORTED:I = -0x1

.field private static final COLOR_QCOM_FORMATYUV420PackedSemiPlanar32m:I = 0x7fa30c04

.field private static final H264_MIME_TYPE:Ljava/lang/String; = "video/avc"

.field private static final HEVC_MIME_TYPE:Ljava/lang/String; = "video/hevc"

.field private static final LOGTAG:Ljava/lang/String; = "HardwareCodecCapability"

.field private static final VP8_MIME_TYPE:Ljava/lang/String; = "video/x-vnd.on2.vp8"

.field private static final VP9_MIME_TYPE:Ljava/lang/String; = "video/x-vnd.on2.vp9"

.field private static final adaptivePlaybackBlocklist:[Ljava/lang/String;

.field private static final supportedColorList:[I

.field private static final supportedGenericHwCodecPrefixes:[Ljava/lang/String;

.field private static final supportedVp8HwDecCodecPrefixes:[Ljava/lang/String;

.field private static final supportedVp8HwEncCodecPrefixes:[Ljava/lang/String;

.field private static final supportedVp9HwCodecPrefixes:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 24
    const-string v0, "OMX.qcom."

    const-string v1, "OMX.Intel."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp8HwEncCodecPrefixes:[Ljava/lang/String;

    .line 26
    const-string v2, "OMX.Exynos."

    const-string v3, "c2.exynos"

    const-string v4, "OMX.Nvidia."

    filled-new-array {v0, v4, v2, v3, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp8HwDecCodecPrefixes:[Ljava/lang/String;

    .line 31
    const-string v7, "OMX.Nvidia."

    const-string v8, "OMX.rk."

    const-string v1, "OMX.qcom."

    const-string v2, "OMX.Exynos."

    const-string v3, "c2.exynos"

    const-string v4, "OMX.allwinner."

    const-string v5, "OMX.amlogic."

    const-string v6, "OMX.MTK."

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp9HwCodecPrefixes:[Ljava/lang/String;

    .line 43
    const-string v13, "OMX.amlogic."

    const-string v14, "OMX.rk."

    const-string v1, "OMX.qcom."

    const-string v2, "OMX.Intel."

    const-string v3, "OMX.Exynos."

    const-string v4, "c2.exynos"

    const-string v5, "OMX.Nvidia"

    const-string v6, "OMX.SEC."

    const-string v7, "OMX.IMG."

    const-string v8, "OMX.k3."

    const-string v9, "OMX.hisi."

    const-string v10, "OMX.TI."

    const-string v11, "OMX.MTK."

    const-string v12, "OMX.allwinner."

    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedGenericHwCodecPrefixes:[Ljava/lang/String;

    .line 66
    const v0, 0x7fa30c00

    const v1, 0x7fa30c04

    const/16 v2, 0x13

    const/16 v3, 0x15

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedColorList:[I

    .line 73
    const-string v13, "300E5EV/300E4EV/270E5EV/270E4EV/2470EV/2470EE"

    const-string v14, "LG-D605"

    const-string v1, "GT-I9300"

    const-string v2, "SCH-I535"

    const-string v3, "SGH-T999"

    const-string v4, "SAMSUNG-SGH-T999"

    const-string v5, "SGH-M919"

    const-string v6, "GT-I9505"

    const-string v7, "GT-I9515"

    const-string v8, "SCH-R970"

    const-string v9, "SGH-I337"

    const-string v10, "SPH-L720"

    const-string v11, "SAMSUNG-SGH-I337"

    const-string v12, "GT-I9195"

    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->adaptivePlaybackBlocklist:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addSupportedMimeTypesWithAccelInfo(Ljava/util/Set;[Landroid/media/MediaCodecInfo;Z)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;[",
            "Landroid/media/MediaCodecInfo;",
            "Z)V"
        }
    .end annotation

    .line 174
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    if-eqz v2, :cond_0

    const-string v3, "SWE "

    goto :goto_0

    :cond_0
    const-string v3, "SW "

    .line 175
    :goto_0
    if-eqz v2, :cond_1

    const-string v4, "HWE "

    goto :goto_1

    :cond_1
    const-string v4, "HW "

    .line 177
    :goto_1
    array-length v5, v1

    const/4 v7, 0x0

    :goto_2
    if-ge v7, v5, :cond_7

    aget-object v8, v1, v7

    .line 178
    invoke-virtual {v8}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v9

    array-length v10, v9

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v10, :cond_6

    aget-object v12, v9, v11

    .line 179
    invoke-virtual {v8, v12}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v13

    .line 180
    if-nez v2, :cond_2

    invoke-static {v12, v13}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supports10BitProfile(Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z

    move-result v14

    if-eqz v14, :cond_2

    const/4 v14, 0x1

    goto :goto_4

    :cond_2
    const/4 v14, 0x0

    .line 181
    :goto_4
    invoke-static {v12, v2}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getSupportedHWCodecPrefixes(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object v15

    invoke-static {v8, v15}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->isHardwareAccelerated(Landroid/media/MediaCodecInfo;[Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_3

    .line 182
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v0, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 183
    if-eqz v14, :cond_5

    .line 184
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "SW10B "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v0, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 188
    :cond_3
    invoke-static {v13}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getSupportsYUV420orNV12(Landroid/media/MediaCodecInfo$CodecCapabilities;)I

    move-result v15

    const/4 v6, -0x1

    if-eq v15, v6, :cond_5

    .line 189
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 190
    if-eqz v14, :cond_4

    .line 191
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "HW10B "

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 193
    :cond_4
    if-nez v2, :cond_5

    .line 194
    invoke-virtual {v13}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v6

    .line 195
    if-eqz v6, :cond_5

    .line 196
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "HWMAX"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 198
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getSupportedWidths()Landroid/util/Range;

    move-result-object v14

    invoke-virtual {v14}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ","

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 200
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getSupportedHeights()Landroid/util/Range;

    move-result-object v6

    invoke-virtual {v6}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v13, " "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 196
    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 178
    :cond_5
    :goto_5
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_3

    .line 177
    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_2

    .line 208
    :cond_7
    return-void
.end method

.method public static checkSupportsAdaptivePlayback(Landroid/media/MediaCodec;Ljava/lang/String;)Z
    .locals 2

    .line 230
    invoke-static {p1}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->isAdaptivePlaybackBlocklisted(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 231
    return v1

    .line 235
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/media/MediaCodec;->getCodecInfo()Landroid/media/MediaCodecInfo;

    move-result-object p0

    .line 236
    invoke-virtual {p0, p1}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object p0

    .line 237
    if-eqz p0, :cond_1

    const-string p1, "adaptive-playback"

    .line 238
    invoke-virtual {p0, p1}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 237
    :goto_0
    return v1

    .line 240
    :catch_0
    move-exception p0

    .line 241
    const-string p1, "HardwareCodecCapability"

    const-string v0, "Retrieve codec information failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 243
    return v1
.end method

.method private static getCodecList()[Landroid/media/MediaCodecInfo;
    .locals 4

    .line 113
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/media/MediaCodecList;

    invoke-direct {v1, v0}, Landroid/media/MediaCodecList;-><init>(I)V

    .line 114
    invoke-virtual {v1}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 118
    nop

    .line 119
    return-object v0

    .line 115
    :catch_0
    move-exception v1

    .line 116
    const-string v2, "HardwareCodecCapability"

    const-string v3, "Failed to retrieve media codec support list"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 117
    new-array v0, v0, [Landroid/media/MediaCodecInfo;

    return-object v0
.end method

.method private static getCodecListWithOldAPI()[Landroid/media/MediaCodecInfo;
    .locals 4

    .line 91
    nop

    .line 93
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Landroid/media/MediaCodecList;->getCodecCount()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    nop

    .line 99
    new-array v2, v1, [Landroid/media/MediaCodecInfo;

    .line 101
    nop

    :goto_0
    if-ge v0, v1, :cond_0

    .line 102
    invoke-static {v0}, Landroid/media/MediaCodecList;->getCodecInfoAt(I)Landroid/media/MediaCodecInfo;

    move-result-object v3

    .line 103
    aput-object v3, v2, v0

    .line 101
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 106
    :cond_0
    return-object v2

    .line 94
    :catch_0
    move-exception v1

    .line 95
    const-string v2, "HardwareCodecCapability"

    const-string v3, "Failed to retrieve media codec count"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 96
    new-array v0, v0, [Landroid/media/MediaCodecInfo;

    return-object v0
.end method

.method private static getDecoderInfos()[Landroid/media/MediaCodecInfo;
    .locals 7

    .line 124
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 125
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getCodecList()[Landroid/media/MediaCodecInfo;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 126
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v6

    if-nez v6, :cond_0

    .line 127
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 125
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 130
    :cond_1
    new-array v1, v3, [Landroid/media/MediaCodecInfo;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/media/MediaCodecInfo;

    return-object v0
.end method

.method public static getDecoderSupportedMimeTypes()[Ljava/lang/String;
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 148
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 149
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getDecoderInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v1, v4

    .line 150
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 149
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 152
    :cond_0
    new-array v1, v3, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private static getEncoderInfos()[Landroid/media/MediaCodecInfo;
    .locals 7

    .line 135
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 136
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getCodecList()[Landroid/media/MediaCodecInfo;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 137
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 138
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 141
    :cond_1
    new-array v1, v3, [Landroid/media/MediaCodecInfo;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/media/MediaCodecInfo;

    return-object v0
.end method

.method public static getHWCodecCapability(Ljava/lang/String;Z)Z
    .locals 16

    .line 268
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getCodecList()[Landroid/media/MediaCodecInfo;

    move-result-object v2

    array-length v3, v2

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_a

    aget-object v6, v2, v5

    .line 269
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v7

    if-eq v7, v1, :cond_0

    .line 270
    goto/16 :goto_7

    .line 272
    :cond_0
    nop

    .line 273
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_2

    aget-object v10, v7, v9

    .line 274
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 275
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v7

    .line 276
    goto :goto_2

    .line 273
    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    .line 279
    :goto_2
    if-nez v7, :cond_3

    .line 280
    goto/16 :goto_7

    .line 282
    :cond_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Found candidate"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " encoder "

    const-string v10, " decoder "

    if-eqz v1, :cond_4

    move-object v11, v9

    goto :goto_3

    :cond_4
    move-object v11, v10

    :goto_3
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v11, "HardwareCodecCapability"

    invoke-static {v11, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    invoke-static/range {p0 .. p1}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getSupportedHWCodecPrefixes(Ljava/lang/String;Z)[Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->isHardwareAccelerated(Landroid/media/MediaCodecInfo;[Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 285
    goto/16 :goto_7

    .line 289
    :cond_5
    invoke-virtual {v6, v0}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v6

    .line 290
    iget-object v8, v6, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    array-length v12, v8

    const/4 v13, 0x0

    :goto_4
    if-ge v13, v12, :cond_6

    aget v14, v8, v13

    .line 291
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "   Color: 0x"

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v14}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 293
    :cond_6
    iget-object v4, v6, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    array-length v8, v4

    const/4 v12, 0x0

    :goto_5
    if-ge v12, v8, :cond_7

    aget-object v13, v4, v12

    .line 294
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "   Profile: 0x"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget v15, v13, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    .line 297
    invoke-static {v15}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "/Level=0x"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget v13, v13, Landroid/media/MediaCodecInfo$CodecProfileLevel;->level:I

    .line 299
    invoke-static {v13}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 294
    invoke-static {v11, v13}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 301
    :cond_7
    invoke-static {v6}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getSupportsYUV420orNV12(Landroid/media/MediaCodecInfo$CodecCapabilities;)I

    move-result v4

    .line 302
    const/4 v6, -0x1

    if-eq v4, v6, :cond_9

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Found target"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 306
    if-eqz v1, :cond_8

    goto :goto_6

    :cond_8
    move-object v9, v10

    :goto_6
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ". Color: 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 309
    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 303
    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    const/4 v0, 0x1

    return v0

    .line 268
    :cond_9
    :goto_7
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 314
    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method private static getSupportedHWCodecPrefixes(Ljava/lang/String;Z)[Ljava/lang/String;
    .locals 1

    .line 332
    const-string v0, "video/avc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 333
    const-string v0, "video/hevc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 334
    const-string v0, "video/av01"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 337
    :cond_0
    const-string v0, "video/x-vnd.on2.vp9"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 338
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp9HwCodecPrefixes:[Ljava/lang/String;

    return-object p0

    .line 340
    :cond_1
    const-string v0, "video/x-vnd.on2.vp8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 341
    if-eqz p1, :cond_2

    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp8HwEncCodecPrefixes:[Ljava/lang/String;

    goto :goto_0

    :cond_2
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedVp8HwDecCodecPrefixes:[Ljava/lang/String;

    :goto_0
    return-object p0

    .line 343
    :cond_3
    const/4 p0, 0x0

    return-object p0

    .line 335
    :cond_4
    :goto_1
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedGenericHwCodecPrefixes:[Ljava/lang/String;

    return-object p0
.end method

.method public static getSupportedMimeTypesWithAccelInfo()[Ljava/lang/String;
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 163
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 164
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getDecoderInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->addSupportedMimeTypesWithAccelInfo(Ljava/util/Set;[Landroid/media/MediaCodecInfo;Z)V

    .line 165
    invoke-static {}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getEncoderInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v0, v1, v3}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->addSupportedMimeTypesWithAccelInfo(Ljava/util/Set;[Landroid/media/MediaCodecInfo;Z)V

    .line 166
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 167
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MIME support: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "HardwareCodecCapability"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    goto :goto_0

    .line 169
    :cond_0
    new-array v1, v2, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private static getSupportsYUV420orNV12(Landroid/media/MediaCodecInfo$CodecCapabilities;)I
    .locals 9

    .line 319
    sget-object v0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->supportedColorList:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget v4, v0, v3

    .line 320
    iget-object v5, p0, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    array-length v6, v5

    move v7, v2

    :goto_1
    if-ge v7, v6, :cond_1

    aget v8, v5, v7

    .line 321
    if-ne v8, v4, :cond_0

    .line 322
    return v8

    .line 320
    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 319
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 326
    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public static hasHWAV1(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 358
    const-string v0, "video/av01"

    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static hasHWH264()Z
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 373
    const-string v0, "video/avc"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 374
    invoke-static {v0, v3}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    .line 373
    :goto_0
    return v1
.end method

.method public static hasHWH264(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 368
    const-string v0, "video/avc"

    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static hasHWHEVC(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 363
    const-string v0, "video/hevc"

    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static hasHWVP8(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 348
    const-string v0, "video/x-vnd.on2.vp8"

    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static hasHWVP9(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 353
    const-string v0, "video/x-vnd.on2.vp9"

    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->getHWCodecCapability(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static is10BitAV1Profile(I)Z
    .locals 3

    .line 418
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    .line 420
    return v2

    .line 422
    :cond_0
    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1000

    if-eq p0, v0, :cond_1

    const/16 v0, 0x2000

    if-ne p0, v0, :cond_2

    :cond_1
    const/4 v2, 0x1

    :cond_2
    return v2
.end method

.method private static is10BitHEVCProfile(I)Z
    .locals 5

    .line 405
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-ne p0, v0, :cond_0

    .line 406
    return v1

    .line 409
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/4 v3, 0x0

    const/16 v4, 0x1000

    if-ge v0, v2, :cond_2

    .line 410
    if-ne p0, v4, :cond_1

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    return v1

    .line 413
    :cond_2
    if-eq p0, v4, :cond_4

    const/16 v0, 0x2000

    if-ne p0, v0, :cond_3

    goto :goto_1

    :cond_3
    move v1, v3

    :cond_4
    :goto_1
    return v1
.end method

.method private static is10BitVP9Profile(I)Z
    .locals 3

    .line 392
    const/4 v0, 0x4

    const/4 v1, 0x1

    if-eq p0, v0, :cond_3

    const/16 v0, 0x8

    if-eq p0, v0, :cond_3

    const/16 v0, 0x1000

    if-eq p0, v0, :cond_3

    const/16 v0, 0x2000

    if-ne p0, v0, :cond_0

    goto :goto_1

    .line 399
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_2

    const/16 v0, 0x4000

    if-eq p0, v0, :cond_1

    const v0, 0x8000

    if-ne p0, v0, :cond_2

    :cond_1
    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 396
    :cond_3
    :goto_1
    return v1
.end method

.method private static isAdaptivePlaybackBlocklisted(Ljava/lang/String;)Z
    .locals 5

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "The device ModelID is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HardwareCodecCapability"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    const-string v0, "video/avc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "video/avc1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 251
    return v1

    .line 254
    :cond_0
    sget-object p0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "samsung"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 255
    return v1

    .line 258
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->adaptivePlaybackBlocklist:[Ljava/lang/String;

    array-length v0, p0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    .line 259
    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 260
    const/4 p0, 0x1

    return p0

    .line 258
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 263
    :cond_3
    return v1
.end method

.method private static isHardwareAccelerated(Landroid/media/MediaCodecInfo;[Ljava/lang/String;)Z
    .locals 5

    .line 213
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    .line 214
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->isHardwareAccelerated()Z

    move-result p0

    return p0

    .line 217
    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 218
    return v0

    .line 220
    :cond_1
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    .line 221
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 222
    const/4 p0, 0x1

    return p0

    .line 220
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 225
    :cond_3
    return v0
.end method

.method private static supports10BitProfile(Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z
    .locals 6

    .line 379
    iget-object p1, p1, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_5

    aget-object v3, p1, v2

    .line 380
    const-string v4, "video/avc"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget v4, v3, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    const/16 v5, 0x10

    if-eq v4, v5, :cond_3

    .line 382
    :cond_0
    const-string v4, "video/x-vnd.on2.vp9"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget v4, v3, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    invoke-static {v4}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->is10BitVP9Profile(I)Z

    move-result v4

    if-nez v4, :cond_3

    .line 383
    :cond_1
    const-string v4, "video/hevc"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget v4, v3, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    invoke-static {v4}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->is10BitHEVCProfile(I)Z

    move-result v4

    if-nez v4, :cond_3

    .line 384
    :cond_2
    const-string v4, "video/av01"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    iget v3, v3, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    invoke-static {v3}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->is10BitAV1Profile(I)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 385
    :cond_3
    const/4 p0, 0x1

    return p0

    .line 379
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 388
    :cond_5
    return v1
.end method
