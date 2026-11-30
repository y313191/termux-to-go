.class final Lcom/google/common/hash/FarmHashFingerprint64;
.super Lcom/google/common/hash/AbstractNonStreamingHashFunction;
.source "FarmHashFingerprint64.java"


# static fields
.field static final FARMHASH_FINGERPRINT_64:Lcom/google/common/hash/HashFunction;

.field private static final K0:J = -0x3c5a37a36834ced9L

.field private static final K1:J = -0x4b6d499041670d8dL

.field private static final K2:J = -0x651e95c4d06fbfb1L


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    new-instance v0, Lcom/google/common/hash/FarmHashFingerprint64;

    invoke-direct {v0}, Lcom/google/common/hash/FarmHashFingerprint64;-><init>()V

    sput-object v0, Lcom/google/common/hash/FarmHashFingerprint64;->FARMHASH_FINGERPRINT_64:Lcom/google/common/hash/HashFunction;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/google/common/hash/AbstractNonStreamingHashFunction;-><init>()V

    return-void
.end method

.method static fingerprint([BII)J
    .locals 2
    .param p0, "bytes"    # [B
    .param p1, "offset"    # I
    .param p2, "length"    # I

    .line 69
    const/16 v0, 0x20

    if-gt p2, v0, :cond_1

    .line 70
    const/16 v0, 0x10

    if-gt p2, v0, :cond_0

    .line 71
    invoke-static {p0, p1, p2}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength0to16([BII)J

    move-result-wide v0

    return-wide v0

    .line 73
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength17to32([BII)J

    move-result-wide v0

    return-wide v0

    .line 75
    :cond_1
    const/16 v0, 0x40

    if-gt p2, v0, :cond_2

    .line 76
    invoke-static {p0, p1, p2}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength33To64([BII)J

    move-result-wide v0

    return-wide v0

    .line 78
    :cond_2
    invoke-static {p0, p1, p2}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength65Plus([BII)J

    move-result-wide v0

    return-wide v0
.end method

.method private static hashLength0to16([BII)J
    .locals 13
    .param p0, "bytes"    # [B
    .param p1, "offset"    # I
    .param p2, "length"    # I

    .line 118
    const-wide v0, -0x651e95c4d06fbfb1L    # -3.35749372464804E-179

    const/16 v2, 0x8

    if-lt p2, v2, :cond_0

    .line 119
    mul-int/lit8 v3, p2, 0x2

    int-to-long v3, v3

    add-long v9, v3, v0

    .line 120
    .local v9, "mul":J
    invoke-static {p0, p1}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v3

    add-long/2addr v3, v0

    .line 121
    .local v3, "a":J
    add-int v0, p1, p2

    sub-int/2addr v0, v2

    invoke-static {p0, v0}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v0

    .line 122
    .local v0, "b":J
    const/16 v2, 0x25

    invoke-static {v0, v1, v2}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v5

    mul-long v5, v5, v9

    add-long/2addr v5, v3

    .line 123
    .local v5, "c":J
    const/16 v2, 0x19

    invoke-static {v3, v4, v2}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v7

    add-long/2addr v7, v0

    mul-long v7, v7, v9

    .line 124
    .local v7, "d":J
    invoke-static/range {v5 .. v10}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength16(JJJ)J

    move-result-wide v11

    return-wide v11

    .line 126
    .end local v0    # "b":J
    .end local v3    # "a":J
    .end local v5    # "c":J
    .end local v7    # "d":J
    .end local v9    # "mul":J
    :cond_0
    const/4 v3, 0x4

    if-lt p2, v3, :cond_1

    .line 127
    mul-int/lit8 v2, p2, 0x2

    int-to-long v4, v2

    add-long v10, v4, v0

    .line 128
    .local v10, "mul":J
    invoke-static {p0, p1}, Lcom/google/common/hash/LittleEndianByteArray;->load32([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide v4, 0xffffffffL

    and-long/2addr v0, v4

    .line 129
    .local v0, "a":J
    int-to-long v6, p2

    const/4 v2, 0x3

    shl-long v8, v0, v2

    add-long/2addr v6, v8

    add-int v2, p1, p2

    sub-int/2addr v2, v3

    invoke-static {p0, v2}, Lcom/google/common/hash/LittleEndianByteArray;->load32([BI)I

    move-result v2

    int-to-long v2, v2

    and-long v8, v2, v4

    invoke-static/range {v6 .. v11}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength16(JJJ)J

    move-result-wide v2

    return-wide v2

    .line 131
    .end local v0    # "a":J
    .end local v10    # "mul":J
    :cond_1
    if-lez p2, :cond_2

    .line 132
    aget-byte v3, p0, p1

    .line 133
    .local v3, "a":B
    shr-int/lit8 v4, p2, 0x1

    add-int/2addr v4, p1

    aget-byte v4, p0, v4

    .line 134
    .local v4, "b":B
    add-int/lit8 v5, p2, -0x1

    add-int/2addr v5, p1

    aget-byte v5, p0, v5

    .line 135
    .local v5, "c":B
    and-int/lit16 v6, v3, 0xff

    and-int/lit16 v7, v4, 0xff

    shl-int/lit8 v2, v7, 0x8

    add-int/2addr v6, v2

    .line 136
    .local v6, "y":I
    and-int/lit16 v2, v5, 0xff

    shl-int/lit8 v2, v2, 0x2

    add-int/2addr v2, p2

    .line 137
    .local v2, "z":I
    int-to-long v7, v6

    mul-long v7, v7, v0

    int-to-long v9, v2

    const-wide v11, -0x3c5a37a36834ced9L    # -7.8480313857871552E17

    mul-long v9, v9, v11

    xor-long/2addr v7, v9

    invoke-static {v7, v8}, Lcom/google/common/hash/FarmHashFingerprint64;->shiftMix(J)J

    move-result-wide v7

    mul-long v7, v7, v0

    return-wide v7

    .line 139
    .end local v2    # "z":I
    .end local v3    # "a":B
    .end local v4    # "b":B
    .end local v5    # "c":B
    .end local v6    # "y":I
    :cond_2
    return-wide v0
.end method

.method private static hashLength16(JJJ)J
    .locals 7
    .param p0, "u"    # J
    .param p2, "v"    # J
    .param p4, "mul"    # J

    .line 87
    xor-long v0, p0, p2

    mul-long v0, v0, p4

    .line 88
    .local v0, "a":J
    const/16 v2, 0x2f

    ushr-long v3, v0, v2

    xor-long/2addr v0, v3

    .line 89
    xor-long v3, p2, v0

    mul-long v3, v3, p4

    .line 90
    .local v3, "b":J
    ushr-long v5, v3, v2

    xor-long/2addr v3, v5

    .line 91
    mul-long v3, v3, p4

    .line 92
    return-wide v3
.end method

.method private static hashLength17to32([BII)J
    .locals 17
    .param p0, "bytes"    # [B
    .param p1, "offset"    # I
    .param p2, "length"    # I

    .line 143
    move-object/from16 v0, p0

    mul-int/lit8 v1, p2, 0x2

    int-to-long v1, v1

    const-wide v3, -0x651e95c4d06fbfb1L    # -3.35749372464804E-179

    add-long v9, v1, v3

    .line 144
    .local v9, "mul":J
    invoke-static/range {p0 .. p1}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v1

    const-wide v5, -0x4b6d499041670d8dL    # -1.9079014105469082E-55

    mul-long v1, v1, v5

    .line 145
    .local v1, "a":J
    add-int/lit8 v5, p1, 0x8

    invoke-static {v0, v5}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v11

    .line 146
    .local v11, "b":J
    add-int v5, p1, p2

    add-int/lit8 v5, v5, -0x8

    invoke-static {v0, v5}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v5

    mul-long v13, v5, v9

    .line 147
    .local v13, "c":J
    add-int v5, p1, p2

    add-int/lit8 v5, v5, -0x10

    invoke-static {v0, v5}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v5

    mul-long v15, v5, v3

    .line 148
    .local v15, "d":J
    add-long v5, v1, v11

    .line 149
    const/16 v7, 0x2b

    invoke-static {v5, v6, v7}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v5

    const/16 v7, 0x1e

    invoke-static {v13, v14, v7}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v7

    add-long/2addr v5, v7

    add-long/2addr v5, v15

    add-long/2addr v3, v11

    const/16 v7, 0x12

    invoke-static {v3, v4, v7}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v3

    add-long/2addr v3, v1

    add-long v7, v3, v13

    .line 148
    invoke-static/range {v5 .. v10}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength16(JJJ)J

    move-result-wide v3

    return-wide v3
.end method

.method private static hashLength33To64([BII)J
    .locals 31
    .param p0, "bytes"    # [B
    .param p1, "offset"    # I
    .param p2, "length"    # I

    .line 153
    move-object/from16 v0, p0

    mul-int/lit8 v1, p2, 0x2

    int-to-long v1, v1

    const-wide v3, -0x651e95c4d06fbfb1L    # -3.35749372464804E-179

    add-long v9, v1, v3

    .line 154
    .local v9, "mul":J
    invoke-static/range {p0 .. p1}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v1

    mul-long v1, v1, v3

    .line 155
    .local v1, "a":J
    add-int/lit8 v5, p1, 0x8

    invoke-static {v0, v5}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v11

    .line 156
    .local v11, "b":J
    add-int v5, p1, p2

    add-int/lit8 v5, v5, -0x8

    invoke-static {v0, v5}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v5

    mul-long v13, v5, v9

    .line 157
    .local v13, "c":J
    add-int v5, p1, p2

    add-int/lit8 v5, v5, -0x10

    invoke-static {v0, v5}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v5

    mul-long v15, v5, v3

    .line 158
    .local v15, "d":J
    add-long v5, v1, v11

    const/16 v7, 0x2b

    invoke-static {v5, v6, v7}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v5

    const/16 v8, 0x1e

    invoke-static {v13, v14, v8}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v17

    add-long v5, v5, v17

    add-long/2addr v5, v15

    .line 159
    .local v5, "y":J
    add-long/2addr v3, v11

    move-wide/from16 v17, v1

    .end local v1    # "a":J
    .local v17, "a":J
    const/16 v1, 0x12

    invoke-static {v3, v4, v1}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v2

    add-long v2, v17, v2

    add-long/2addr v2, v13

    move-wide v7, v2

    const/16 v2, 0x2b

    const/16 v3, 0x1e

    invoke-static/range {v5 .. v10}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength16(JJJ)J

    move-result-wide v19

    .line 160
    move-wide/from16 v21, v5

    .end local v5    # "y":J
    .local v19, "z":J
    .local v21, "y":J
    add-int/lit8 v4, p1, 0x10

    invoke-static {v0, v4}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v4

    mul-long v23, v4, v9

    .line 161
    .local v23, "e":J
    add-int/lit8 v4, p1, 0x18

    invoke-static {v0, v4}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v25

    .line 162
    .local v25, "f":J
    add-int v4, p1, p2

    add-int/lit8 v4, v4, -0x20

    invoke-static {v0, v4}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v4

    add-long v4, v21, v4

    mul-long v4, v4, v9

    .line 163
    .local v4, "g":J
    add-int v6, p1, p2

    add-int/lit8 v6, v6, -0x18

    invoke-static {v0, v6}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v6

    add-long v6, v19, v6

    mul-long v27, v6, v9

    .line 164
    .local v27, "h":J
    add-long v6, v23, v25

    .line 165
    invoke-static {v6, v7, v2}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v6

    invoke-static {v4, v5, v3}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v2

    add-long/2addr v6, v2

    add-long v6, v6, v27

    add-long v2, v25, v17

    invoke-static {v2, v3, v1}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v1

    add-long v1, v23, v1

    add-long/2addr v1, v4

    .line 164
    move-wide/from16 v29, v6

    move-wide v7, v1

    move-wide v1, v4

    move-wide/from16 v5, v29

    .end local v4    # "g":J
    .local v1, "g":J
    invoke-static/range {v5 .. v10}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength16(JJJ)J

    move-result-wide v3

    return-wide v3
.end method

.method private static hashLength65Plus([BII)J
    .locals 32
    .param p0, "bytes"    # [B
    .param p1, "offset"    # I
    .param p2, "length"    # I

    .line 172
    move-object/from16 v0, p0

    const/16 v7, 0x51

    .line 174
    .local v7, "seed":I
    const-wide/16 v1, 0x51

    .line 176
    .local v1, "x":J
    const-wide v3, 0x226bb95b4e64b6d4L    # 7.104748899679321E-143

    .line 177
    .local v3, "y":J
    const-wide v5, -0x651e95c4d06fbfb1L    # -3.35749372464804E-179

    mul-long v8, v3, v5

    const-wide/16 v10, 0x71

    add-long/2addr v8, v10

    invoke-static {v8, v9}, Lcom/google/common/hash/FarmHashFingerprint64;->shiftMix(J)J

    move-result-wide v8

    mul-long v8, v8, v5

    .line 178
    .local v8, "z":J
    const/4 v10, 0x2

    move-wide v11, v5

    new-array v6, v10, [J

    .line 179
    .local v6, "v":[J
    new-array v10, v10, [J

    .line 180
    .local v10, "w":[J
    mul-long v11, v11, v1

    invoke-static/range {p0 .. p1}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v13

    add-long/2addr v11, v13

    .line 183
    .end local v1    # "x":J
    .local v11, "x":J
    add-int/lit8 v1, p2, -0x1

    div-int/lit8 v1, v1, 0x40

    mul-int/lit8 v1, v1, 0x40

    add-int v13, p1, v1

    .line 184
    .local v13, "end":I
    add-int/lit8 v1, p2, -0x1

    and-int/lit8 v1, v1, 0x3f

    add-int/2addr v1, v13

    add-int/lit8 v14, v1, -0x3f

    move/from16 v1, p1

    .line 186
    .end local p1    # "offset":I
    .local v1, "offset":I
    .local v14, "last64offset":I
    :goto_0
    add-long v15, v11, v3

    const/16 v17, 0x0

    aget-wide v18, v6, v17

    add-long v15, v15, v18

    add-int/lit8 v2, v1, 0x8

    invoke-static {v0, v2}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v18

    move/from16 p1, v1

    .end local v1    # "offset":I
    .restart local p1    # "offset":I
    add-long v1, v15, v18

    const/16 v15, 0x25

    invoke-static {v1, v2, v15}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v1

    const-wide v18, -0x4b6d499041670d8dL    # -1.9079014105469082E-55

    mul-long v1, v1, v18

    .line 187
    .end local v11    # "x":J
    .local v1, "x":J
    const/4 v11, 0x1

    aget-wide v20, v6, v11

    add-long v20, v3, v20

    add-int/lit8 v5, p1, 0x30

    invoke-static {v0, v5}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v22

    const/16 v16, 0x1

    add-long v11, v20, v22

    const/16 v5, 0x2a

    invoke-static {v11, v12, v5}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v11

    mul-long v11, v11, v18

    .line 188
    .end local v3    # "y":J
    .local v11, "y":J
    aget-wide v3, v10, v16

    xor-long v20, v1, v3

    .line 189
    .end local v1    # "x":J
    .local v20, "x":J
    aget-wide v1, v6, v17

    add-int/lit8 v3, p1, 0x28

    invoke-static {v0, v3}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v3

    add-long/2addr v1, v3

    add-long/2addr v11, v1

    .line 190
    aget-wide v1, v10, v17

    add-long/2addr v1, v8

    const/16 v3, 0x21

    invoke-static {v1, v2, v3}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v1

    mul-long v8, v1, v18

    .line 191
    aget-wide v1, v6, v16

    mul-long v1, v1, v18

    aget-wide v22, v10, v17

    add-long v22, v20, v22

    move-wide v2, v1

    move-wide/from16 v4, v22

    move/from16 v1, p1

    .end local p1    # "offset":I
    .local v1, "offset":I
    invoke-static/range {v0 .. v6}, Lcom/google/common/hash/FarmHashFingerprint64;->weakHashLength32WithSeeds([BIJJ[J)V

    .line 192
    move/from16 v23, v1

    move-object/from16 v22, v6

    .end local v1    # "offset":I
    .end local v6    # "v":[J
    .local v22, "v":[J
    .local v23, "offset":I
    add-int/lit8 v1, v23, 0x20

    aget-wide v2, v10, v16

    add-long/2addr v2, v8

    add-int/lit8 v4, v23, 0x10

    invoke-static {v0, v4}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v4

    add-long/2addr v4, v11

    move-object v6, v10

    .end local v10    # "w":[J
    .local v6, "w":[J
    invoke-static/range {v0 .. v6}, Lcom/google/common/hash/FarmHashFingerprint64;->weakHashLength32WithSeeds([BIJJ[J)V

    .line 193
    .end local v6    # "w":[J
    .restart local v10    # "w":[J
    move-wide/from16 v1, v20

    .line 194
    .local v1, "tmp":J
    move-wide v3, v8

    .line 195
    .end local v20    # "x":J
    .local v3, "x":J
    move-wide v8, v1

    .line 196
    nop

    .end local v1    # "tmp":J
    add-int/lit8 v1, v23, 0x40

    .line 197
    .end local v23    # "offset":I
    .local v1, "offset":I
    if-ne v1, v13, :cond_0

    .line 198
    const-wide/16 v5, 0xff

    and-long/2addr v5, v8

    shl-long v5, v5, v16

    add-long v28, v5, v18

    .line 200
    .local v28, "mul":J
    move v1, v14

    .line 201
    aget-wide v5, v10, v17

    add-int/lit8 v2, p2, -0x1

    and-int/lit8 v2, v2, 0x3f

    move/from16 p1, v1

    .end local v1    # "offset":I
    .restart local p1    # "offset":I
    int-to-long v1, v2

    add-long/2addr v5, v1

    aput-wide v5, v10, v17

    .line 202
    aget-wide v1, v22, v17

    aget-wide v5, v10, v17

    add-long/2addr v1, v5

    aput-wide v1, v22, v17

    .line 203
    aget-wide v1, v10, v17

    aget-wide v5, v22, v17

    add-long/2addr v1, v5

    aput-wide v1, v10, v17

    .line 204
    add-long v1, v3, v11

    aget-wide v5, v22, v17

    add-long/2addr v1, v5

    add-int/lit8 v5, p1, 0x8

    invoke-static {v0, v5}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v5

    add-long/2addr v1, v5

    invoke-static {v1, v2, v15}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v1

    mul-long v1, v1, v28

    .line 205
    .end local v3    # "x":J
    .local v1, "x":J
    aget-wide v3, v22, v16

    add-long/2addr v3, v11

    add-int/lit8 v5, p1, 0x30

    invoke-static {v0, v5}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v5

    add-long/2addr v3, v5

    const/16 v5, 0x2a

    invoke-static {v3, v4, v5}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v3

    mul-long v3, v3, v28

    .line 206
    .end local v11    # "y":J
    .local v3, "y":J
    aget-wide v5, v10, v16

    const-wide/16 v11, 0x9

    mul-long v5, v5, v11

    xor-long v18, v1, v5

    .line 207
    .end local v1    # "x":J
    .local v18, "x":J
    aget-wide v1, v22, v17

    mul-long v1, v1, v11

    add-int/lit8 v5, p1, 0x28

    invoke-static {v0, v5}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v5

    add-long/2addr v1, v5

    add-long v11, v3, v1

    .line 208
    .end local v3    # "y":J
    .restart local v11    # "y":J
    aget-wide v1, v10, v17

    add-long/2addr v1, v8

    const/16 v3, 0x21

    invoke-static {v1, v2, v3}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v1

    mul-long v8, v1, v28

    .line 209
    aget-wide v1, v22, v16

    mul-long v2, v1, v28

    aget-wide v4, v10, v17

    add-long v4, v18, v4

    move/from16 v1, p1

    move-object/from16 v6, v22

    .end local v22    # "v":[J
    .end local p1    # "offset":I
    .local v1, "offset":I
    .local v6, "v":[J
    invoke-static/range {v0 .. v6}, Lcom/google/common/hash/FarmHashFingerprint64;->weakHashLength32WithSeeds([BIJJ[J)V

    .line 210
    move v15, v1

    .end local v1    # "offset":I
    .end local v6    # "v":[J
    .local v15, "offset":I
    .restart local v22    # "v":[J
    add-int/lit8 v1, v15, 0x20

    aget-wide v2, v10, v16

    add-long/2addr v2, v8

    add-int/lit8 v4, v15, 0x10

    invoke-static {v0, v4}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v4

    add-long/2addr v4, v11

    move-object v6, v10

    .end local v10    # "w":[J
    .local v6, "w":[J
    invoke-static/range {v0 .. v6}, Lcom/google/common/hash/FarmHashFingerprint64;->weakHashLength32WithSeeds([BIJJ[J)V

    .line 211
    aget-wide v24, v22, v17

    aget-wide v26, v6, v17

    .line 212
    invoke-static/range {v24 .. v29}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength16(JJJ)J

    move-result-wide v0

    invoke-static {v11, v12}, Lcom/google/common/hash/FarmHashFingerprint64;->shiftMix(J)J

    move-result-wide v2

    const-wide v4, -0x3c5a37a36834ced9L    # -7.8480313857871552E17

    mul-long v2, v2, v4

    add-long/2addr v0, v2

    add-long v0, v0, v18

    aget-wide v24, v22, v16

    aget-wide v26, v6, v16

    .line 213
    invoke-static/range {v24 .. v29}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength16(JJJ)J

    move-result-wide v2

    add-long v26, v2, v8

    .line 211
    move-wide/from16 v24, v0

    invoke-static/range {v24 .. v29}, Lcom/google/common/hash/FarmHashFingerprint64;->hashLength16(JJJ)J

    move-result-wide v0

    return-wide v0

    .line 197
    .end local v6    # "w":[J
    .end local v15    # "offset":I
    .end local v18    # "x":J
    .end local v28    # "mul":J
    .restart local v1    # "offset":I
    .local v3, "x":J
    .restart local v10    # "w":[J
    :cond_0
    move-object v6, v10

    .end local v10    # "w":[J
    .restart local v6    # "w":[J
    move-wide/from16 v30, v11

    move-wide v11, v3

    move-wide/from16 v3, v30

    move-object/from16 v0, p0

    move-object/from16 v6, v22

    goto/16 :goto_0
.end method

.method private static shiftMix(J)J
    .locals 2
    .param p0, "val"    # J

    .line 83
    const/16 v0, 0x2f

    ushr-long v0, p0, v0

    xor-long/2addr v0, p0

    return-wide v0
.end method

.method private static weakHashLength32WithSeeds([BIJJ[J)V
    .locals 18
    .param p0, "bytes"    # [B
    .param p1, "offset"    # I
    .param p2, "seedA"    # J
    .param p4, "seedB"    # J
    .param p6, "output"    # [J

    .line 102
    move-object/from16 v0, p0

    invoke-static/range {p0 .. p1}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v1

    .line 103
    .local v1, "part1":J
    add-int/lit8 v3, p1, 0x8

    invoke-static {v0, v3}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v3

    .line 104
    .local v3, "part2":J
    add-int/lit8 v5, p1, 0x10

    invoke-static {v0, v5}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v5

    .line 105
    .local v5, "part3":J
    add-int/lit8 v7, p1, 0x18

    invoke-static {v0, v7}, Lcom/google/common/hash/LittleEndianByteArray;->load64([BI)J

    move-result-wide v7

    .line 107
    .local v7, "part4":J
    add-long v9, p2, v1

    .line 108
    .end local p2    # "seedA":J
    .local v9, "seedA":J
    add-long v11, p4, v9

    add-long/2addr v11, v7

    const/16 v13, 0x15

    invoke-static {v11, v12, v13}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v11

    .line 109
    .end local p4    # "seedB":J
    .local v11, "seedB":J
    move-wide v13, v9

    .line 110
    .local v13, "c":J
    add-long/2addr v9, v3

    .line 111
    add-long/2addr v9, v5

    .line 112
    const/16 v15, 0x2c

    invoke-static {v9, v10, v15}, Ljava/lang/Long;->rotateRight(JI)J

    move-result-wide v15

    add-long/2addr v11, v15

    .line 113
    const/4 v15, 0x0

    add-long v16, v9, v7

    aput-wide v16, p6, v15

    .line 114
    const/4 v15, 0x1

    add-long v16, v11, v13

    aput-wide v16, p6, v15

    .line 115
    return-void
.end method


# virtual methods
.method public bits()I
    .locals 1

    .line 57
    const/16 v0, 0x40

    return v0
.end method

.method public hashBytes([BII)Lcom/google/common/hash/HashCode;
    .locals 2
    .param p1, "input"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .line 51
    add-int v0, p2, p3

    array-length v1, p1

    invoke-static {p2, v0, v1}, Lcom/google/common/base/Preconditions;->checkPositionIndexes(III)V

    .line 52
    invoke-static {p1, p2, p3}, Lcom/google/common/hash/FarmHashFingerprint64;->fingerprint([BII)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/google/common/hash/HashCode;->fromLong(J)Lcom/google/common/hash/HashCode;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 62
    const-string v0, "Hashing.farmHashFingerprint64()"

    return-object v0
.end method
