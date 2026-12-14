.class public final Landroidx/media3/exoplayer/video/HevcSeiUtil;
.super Ljava/lang/Object;
.source "HevcSeiUtil.java"


# static fields
.field private static final SEI_PAYLOAD_TYPE_ITU_T_T35:I = 0x4

.field static final SEI_PAYLOAD_TYPE_UNSPECIFIED:I = 0xfe


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static findNalUnit(Ljava/nio/ByteBuffer;II)I
    .locals 4
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;
    .param p1, "offset"    # I
    .param p2, "limit"    # I

    .line 150
    const/4 v0, 0x0

    .line 151
    .local v0, "consecutiveZeros":I
    move v1, p1

    .line 152
    .local v1, "currentOffset":I
    :goto_0
    if-ge v1, p2, :cond_2

    .line 153
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    .line 154
    .local v2, "b":I
    const/4 v3, 0x2

    if-lt v0, v3, :cond_0

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 155
    add-int/lit8 v3, v1, -0x2

    return v3

    .line 157
    :cond_0
    if-nez v2, :cond_1

    add-int/lit8 v3, v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    move v0, v3

    .line 158
    nop

    .end local v2    # "b":I
    add-int/lit8 v1, v1, 0x1

    .line 159
    goto :goto_0

    .line 160
    :cond_2
    return p2
.end method

.method public static stripAllT35Metadata(Ljava/nio/ByteBuffer;)V
    .locals 18
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 42
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    .line 43
    .local v1, "position":I
    invoke-virtual/range {p0 .. p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    .line 44
    .local v2, "limit":I
    sub-int v3, v2, v1

    const/4 v4, 0x4

    if-ge v3, v4, :cond_0

    .line 45
    return-void

    .line 48
    :cond_0
    move v3, v1

    .line 50
    .local v3, "searchOffset":I
    :goto_0
    if-ge v3, v2, :cond_15

    .line 51
    invoke-static {v0, v3, v2}, Landroidx/media3/exoplayer/video/HevcSeiUtil;->findNalUnit(Ljava/nio/ByteBuffer;II)I

    move-result v5

    .line 52
    .local v5, "nalUnitOffset":I
    if-ne v5, v2, :cond_1

    .line 53
    goto/16 :goto_e

    .line 56
    :cond_1
    add-int/lit8 v6, v5, 0x3

    if-lt v6, v2, :cond_2

    .line 57
    goto/16 :goto_e

    .line 60
    :cond_2
    add-int/lit8 v6, v5, 0x3

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v6

    and-int/lit8 v6, v6, 0x7e

    shr-int/lit8 v6, v6, 0x1

    .line 65
    .local v6, "nalUnitType":I
    if-ltz v6, :cond_3

    const/16 v7, 0x1f

    if-gt v6, v7, :cond_3

    .line 66
    goto/16 :goto_e

    .line 69
    :cond_3
    const/16 v7, 0x27

    if-ne v6, v7, :cond_14

    .line 70
    add-int/lit8 v7, v5, 0x3

    const/4 v8, 0x2

    add-int/2addr v7, v8

    .line 72
    .local v7, "seiOffset":I
    invoke-static {v0, v7, v2}, Landroidx/media3/exoplayer/video/HevcSeiUtil;->findNalUnit(Ljava/nio/ByteBuffer;II)I

    move-result v9

    .line 73
    .local v9, "nextNalUnitOffset":I
    move v10, v9

    .line 75
    .local v10, "seiLimit":I
    const/4 v11, 0x0

    .line 77
    .local v11, "consecutiveZeros":I
    :goto_1
    if-ge v7, v10, :cond_13

    .line 79
    const/4 v12, 0x0

    .line 80
    .local v12, "payloadType":I
    :goto_2
    const/16 v14, 0xff

    const/4 v15, 0x3

    if-ge v7, v10, :cond_8

    .line 81
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v13

    and-int/2addr v13, v14

    .line 82
    .local v13, "b":I
    if-ne v13, v15, :cond_4

    if-lt v11, v8, :cond_4

    .line 83
    const/4 v11, 0x0

    .line 84
    add-int/lit8 v7, v7, 0x1

    .line 85
    goto :goto_2

    .line 87
    :cond_4
    if-nez v13, :cond_5

    add-int/lit8 v16, v11, 0x1

    goto :goto_3

    :cond_5
    const/16 v16, 0x0

    :goto_3
    move/from16 v11, v16

    .line 89
    move/from16 v16, v7

    .line 90
    .local v16, "currentOffset":I
    add-int/lit8 v7, v7, 0x1

    .line 91
    add-int/2addr v12, v13

    .line 92
    if-eq v13, v14, :cond_7

    .line 93
    if-ne v12, v4, :cond_6

    .line 94
    const/4 v4, -0x2

    move/from16 v8, v16

    .end local v16    # "currentOffset":I
    .local v8, "currentOffset":I
    invoke-virtual {v0, v8, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    goto :goto_4

    .line 93
    .end local v8    # "currentOffset":I
    .restart local v16    # "currentOffset":I
    :cond_6
    move/from16 v8, v16

    .end local v16    # "currentOffset":I
    .restart local v8    # "currentOffset":I
    goto :goto_4

    .line 92
    .end local v8    # "currentOffset":I
    .restart local v16    # "currentOffset":I
    :cond_7
    move/from16 v8, v16

    .line 98
    .end local v13    # "b":I
    .end local v16    # "currentOffset":I
    const/4 v4, 0x4

    const/4 v8, 0x2

    goto :goto_2

    .line 100
    :cond_8
    :goto_4
    if-lt v7, v10, :cond_9

    .line 101
    goto :goto_c

    .line 105
    :cond_9
    const/4 v4, 0x0

    .line 106
    .local v4, "payloadSize":I
    :goto_5
    if-ge v7, v10, :cond_d

    .line 107
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    and-int/2addr v8, v14

    .line 108
    .local v8, "b":I
    if-ne v8, v15, :cond_a

    const/4 v13, 0x2

    if-lt v11, v13, :cond_a

    .line 109
    const/4 v11, 0x0

    .line 110
    add-int/lit8 v7, v7, 0x1

    .line 111
    goto :goto_5

    .line 113
    :cond_a
    if-nez v8, :cond_b

    add-int/lit8 v13, v11, 0x1

    goto :goto_6

    :cond_b
    const/4 v13, 0x0

    :goto_6
    move v11, v13

    .line 115
    add-int/lit8 v7, v7, 0x1

    .line 116
    add-int/2addr v4, v8

    .line 117
    if-eq v8, v14, :cond_c

    .line 118
    goto :goto_7

    .line 120
    .end local v8    # "b":I
    :cond_c
    goto :goto_5

    .line 124
    :cond_d
    :goto_7
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_8
    if-ge v8, v4, :cond_12

    .line 125
    if-lt v7, v10, :cond_e

    .line 126
    const/4 v14, 0x2

    goto :goto_b

    .line 128
    :cond_e
    add-int/lit8 v13, v7, 0x1

    .end local v7    # "seiOffset":I
    .local v13, "seiOffset":I
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    and-int/2addr v7, v14

    .line 129
    .local v7, "b":I
    if-ne v7, v15, :cond_f

    const/4 v14, 0x2

    if-lt v11, v14, :cond_10

    .line 131
    const/4 v11, 0x0

    .line 132
    add-int/lit8 v8, v8, -0x1

    goto :goto_a

    .line 129
    :cond_f
    const/4 v14, 0x2

    .line 134
    :cond_10
    if-nez v7, :cond_11

    add-int/lit8 v17, v11, 0x1

    goto :goto_9

    :cond_11
    const/16 v17, 0x0

    :goto_9
    move/from16 v11, v17

    .line 124
    .end local v7    # "b":I
    :goto_a
    add-int/lit8 v8, v8, 0x1

    move v7, v13

    const/16 v14, 0xff

    goto :goto_8

    .end local v13    # "seiOffset":I
    .local v7, "seiOffset":I
    :cond_12
    const/4 v14, 0x2

    .line 137
    .end local v4    # "payloadSize":I
    .end local v8    # "i":I
    .end local v12    # "payloadType":I
    :goto_b
    move v8, v14

    const/4 v4, 0x4

    goto/16 :goto_1

    .line 138
    :cond_13
    :goto_c
    move v3, v9

    .line 139
    .end local v7    # "seiOffset":I
    .end local v9    # "nextNalUnitOffset":I
    .end local v10    # "seiLimit":I
    .end local v11    # "consecutiveZeros":I
    goto :goto_d

    .line 140
    :cond_14
    add-int/lit8 v3, v5, 0x3

    .line 142
    .end local v5    # "nalUnitOffset":I
    .end local v6    # "nalUnitType":I
    :goto_d
    const/4 v4, 0x4

    goto/16 :goto_0

    .line 143
    :cond_15
    :goto_e
    return-void
.end method
