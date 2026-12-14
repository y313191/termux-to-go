.class final Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;
.super Ljava/lang/Object;
.source "ProjectionDecoder.java"


# static fields
.field private static final LOG2:D

.field private static final MAX_COORDINATE_COUNT:I = 0x2710

.field private static final MAX_TRIANGLE_INDICES:I = 0x1f400

.field private static final MAX_VERTEX_COUNT:I = 0x7d00

.field private static final TYPE_DFL8:I = 0x64666c38

.field private static final TYPE_MESH:I = 0x6d657368

.field private static final TYPE_MSHP:I = 0x6d736870

.field private static final TYPE_PROJ:I = 0x70726f6a

.field private static final TYPE_RAW:I = 0x72617720

.field private static final TYPE_YTMP:I = 0x79746d70


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 51
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    sput-wide v0, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->LOG2:D

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode([BI)Landroidx/media3/exoplayer/video/spherical/Projection;
    .locals 5
    .param p0, "projectionData"    # [B
    .param p1, "stereoMode"    # I

    .line 64
    new-instance v0, Landroidx/media3/common/util/ParsableByteArray;

    invoke-direct {v0, p0}, Landroidx/media3/common/util/ParsableByteArray;-><init>([B)V

    .line 67
    .local v0, "input":Landroidx/media3/common/util/ParsableByteArray;
    const/4 v1, 0x0

    .line 69
    .local v1, "meshes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;>;"
    :try_start_0
    invoke-static {v0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->isProj(Landroidx/media3/common/util/ParsableByteArray;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->parseProj(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;

    move-result-object v2

    goto :goto_0

    :cond_0
    invoke-static {v0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->parseMshp(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v1, v2

    .line 72
    goto :goto_1

    .line 70
    :catch_0
    move-exception v2

    .line 73
    :goto_1
    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 74
    return-object v2

    .line 76
    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    packed-switch v3, :pswitch_data_0

    .line 83
    return-object v2

    .line 80
    :pswitch_0
    new-instance v2, Landroidx/media3/exoplayer/video/spherical/Projection;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;

    invoke-direct {v2, v3, v4, p1}, Landroidx/media3/exoplayer/video/spherical/Projection;-><init>(Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;I)V

    return-object v2

    .line 78
    :pswitch_1
    new-instance v2, Landroidx/media3/exoplayer/video/spherical/Projection;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;

    invoke-direct {v2, v3, p1}, Landroidx/media3/exoplayer/video/spherical/Projection;-><init>(Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;I)V

    return-object v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static decodeZigZag(I)I
    .locals 2
    .param p0, "n"    # I

    .line 244
    shr-int/lit8 v0, p0, 0x1

    and-int/lit8 v1, p0, 0x1

    neg-int v1, v1

    xor-int/2addr v0, v1

    return v0
.end method

.method private static isProj(Landroidx/media3/common/util/ParsableByteArray;)Z
    .locals 3
    .param p0, "input"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 90
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 91
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 92
    .local v0, "type":I
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 93
    const v2, 0x70726f6a

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private static parseMesh(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;
    .locals 25
    .param p0, "input"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 171
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 172
    .local v0, "coordinateCount":I
    const/4 v1, 0x0

    if-lez v0, :cond_f

    const/16 v2, 0x2710

    if-le v0, v2, :cond_0

    move/from16 v19, v0

    move-object v0, v1

    goto/16 :goto_9

    .line 175
    :cond_0
    new-array v2, v0, [F

    .line 176
    .local v2, "coordinates":[F
    const/4 v3, 0x0

    .local v3, "coordinate":I
    :goto_0
    if-ge v3, v0, :cond_1

    .line 177
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->readFloat()F

    move-result v4

    aput v4, v2, v3

    .line 176
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 180
    .end local v3    # "coordinate":I
    :cond_1
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 181
    .local v3, "vertexCount":I
    if-lez v3, :cond_e

    const/16 v4, 0x7d00

    if-le v3, v4, :cond_2

    move/from16 v19, v0

    move-object v0, v1

    move-object/from16 v20, v2

    goto/16 :goto_8

    .line 185
    :cond_2
    int-to-double v4, v0

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    sget-wide v8, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->LOG2:D

    div-double/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 187
    .local v4, "coordinateCountSizeBits":I
    new-instance v5, Landroidx/media3/common/util/ParsableBitArray;

    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v8

    invoke-direct {v5, v8}, Landroidx/media3/common/util/ParsableBitArray;-><init>([B)V

    .line 188
    .local v5, "bitInput":Landroidx/media3/common/util/ParsableBitArray;
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v8

    const/16 v9, 0x8

    mul-int/2addr v8, v9

    invoke-virtual {v5, v8}, Landroidx/media3/common/util/ParsableBitArray;->setPosition(I)V

    .line 189
    mul-int/lit8 v8, v3, 0x5

    new-array v8, v8, [F

    .line 190
    .local v8, "vertices":[F
    const/4 v10, 0x5

    new-array v11, v10, [I

    .line 191
    .local v11, "coordinateIndices":[I
    const/4 v12, 0x0

    .line 192
    .local v12, "vertexIndex":I
    const/4 v13, 0x0

    .local v13, "vertex":I
    :goto_1
    if-ge v13, v3, :cond_6

    .line 193
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_2
    if-ge v14, v10, :cond_5

    .line 194
    aget v15, v11, v14

    .line 195
    invoke-virtual {v5, v4}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v16

    invoke-static/range {v16 .. v16}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->decodeZigZag(I)I

    move-result v16

    add-int v15, v15, v16

    .line 196
    .local v15, "coordinateIndex":I
    if-ge v15, v0, :cond_4

    if-gez v15, :cond_3

    goto :goto_3

    .line 199
    :cond_3
    add-int/lit8 v16, v12, 0x1

    .end local v12    # "vertexIndex":I
    .local v16, "vertexIndex":I
    aget v17, v2, v15

    aput v17, v8, v12

    .line 200
    aput v15, v11, v14

    .line 193
    .end local v15    # "coordinateIndex":I
    add-int/lit8 v14, v14, 0x1

    move/from16 v12, v16

    goto :goto_2

    .line 197
    .end local v16    # "vertexIndex":I
    .restart local v12    # "vertexIndex":I
    .restart local v15    # "coordinateIndex":I
    :cond_4
    :goto_3
    return-object v1

    .line 192
    .end local v14    # "i":I
    .end local v15    # "coordinateIndex":I
    :cond_5
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 205
    .end local v13    # "vertex":I
    :cond_6
    invoke-virtual {v5}, Landroidx/media3/common/util/ParsableBitArray;->getPosition()I

    move-result v10

    add-int/lit8 v10, v10, 0x7

    and-int/lit8 v10, v10, -0x8

    invoke-virtual {v5, v10}, Landroidx/media3/common/util/ParsableBitArray;->setPosition(I)V

    .line 207
    const/16 v10, 0x20

    invoke-virtual {v5, v10}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v13

    .line 208
    .local v13, "subMeshCount":I
    if-gtz v13, :cond_7

    .line 209
    return-object v1

    .line 211
    :cond_7
    new-array v14, v13, [Landroidx/media3/exoplayer/video/spherical/Projection$SubMesh;

    .line 212
    .local v14, "subMeshes":[Landroidx/media3/exoplayer/video/spherical/Projection$SubMesh;
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_4
    if-ge v15, v13, :cond_d

    .line 213
    invoke-virtual {v5, v9}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 214
    .local v1, "textureId":I
    invoke-virtual {v5, v9}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v6

    .line 215
    .local v6, "drawMode":I
    invoke-virtual {v5, v10}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v7

    .line 216
    .local v7, "triangleIndexCount":I
    if-lez v7, :cond_c

    const v9, 0x1f400

    if-le v7, v9, :cond_8

    move/from16 v19, v0

    move-object/from16 v20, v2

    move/from16 v21, v4

    move-object v9, v11

    goto/16 :goto_7

    .line 219
    :cond_8
    move-object v9, v11

    .end local v11    # "coordinateIndices":[I
    .local v9, "coordinateIndices":[I
    int-to-double v10, v3

    const-wide/high16 v17, 0x4000000000000000L    # 2.0

    mul-double v10, v10, v17

    invoke-static {v10, v11}, Ljava/lang/Math;->log(D)D

    move-result-wide v10

    sget-wide v19, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->LOG2:D

    div-double v10, v10, v19

    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    double-to-int v10, v10

    .line 220
    .local v10, "vertexCountSizeBits":I
    const/4 v11, 0x0

    .line 221
    .local v11, "index":I
    move/from16 v19, v0

    .end local v0    # "coordinateCount":I
    .local v19, "coordinateCount":I
    mul-int/lit8 v0, v7, 0x3

    new-array v0, v0, [F

    .line 222
    .local v0, "triangleVertices":[F
    move-object/from16 v20, v2

    .end local v2    # "coordinates":[F
    .local v20, "coordinates":[F
    mul-int/lit8 v2, v7, 0x2

    new-array v2, v2, [F

    .line 223
    .local v2, "textureCoords":[F
    const/16 v21, 0x0

    move/from16 v24, v21

    move/from16 v21, v4

    move/from16 v4, v24

    .local v4, "counter":I
    .local v21, "coordinateCountSizeBits":I
    :goto_5
    if-ge v4, v7, :cond_b

    .line 224
    invoke-virtual {v5, v10}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v22

    invoke-static/range {v22 .. v22}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->decodeZigZag(I)I

    move-result v22

    add-int v11, v11, v22

    .line 225
    if-ltz v11, :cond_a

    if-lt v11, v3, :cond_9

    goto :goto_6

    .line 228
    :cond_9
    mul-int/lit8 v22, v4, 0x3

    mul-int/lit8 v23, v11, 0x5

    aget v23, v8, v23

    aput v23, v0, v22

    .line 229
    mul-int/lit8 v22, v4, 0x3

    add-int/lit8 v22, v22, 0x1

    mul-int/lit8 v23, v11, 0x5

    add-int/lit8 v23, v23, 0x1

    aget v23, v8, v23

    aput v23, v0, v22

    .line 230
    mul-int/lit8 v22, v4, 0x3

    add-int/lit8 v22, v22, 0x2

    mul-int/lit8 v23, v11, 0x5

    add-int/lit8 v23, v23, 0x2

    aget v23, v8, v23

    aput v23, v0, v22

    .line 231
    mul-int/lit8 v22, v4, 0x2

    mul-int/lit8 v23, v11, 0x5

    add-int/lit8 v23, v23, 0x3

    aget v23, v8, v23

    aput v23, v2, v22

    .line 232
    mul-int/lit8 v22, v4, 0x2

    add-int/lit8 v22, v22, 0x1

    mul-int/lit8 v23, v11, 0x5

    add-int/lit8 v23, v23, 0x4

    aget v23, v8, v23

    aput v23, v2, v22

    .line 223
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 226
    :cond_a
    :goto_6
    const/16 v16, 0x0

    return-object v16

    .line 234
    .end local v4    # "counter":I
    :cond_b
    new-instance v4, Landroidx/media3/exoplayer/video/spherical/Projection$SubMesh;

    invoke-direct {v4, v1, v0, v2, v6}, Landroidx/media3/exoplayer/video/spherical/Projection$SubMesh;-><init>(I[F[FI)V

    aput-object v4, v14, v15

    .line 212
    .end local v0    # "triangleVertices":[F
    .end local v1    # "textureId":I
    .end local v2    # "textureCoords":[F
    .end local v6    # "drawMode":I
    .end local v7    # "triangleIndexCount":I
    .end local v10    # "vertexCountSizeBits":I
    .end local v11    # "index":I
    add-int/lit8 v15, v15, 0x1

    move-object v11, v9

    move-wide/from16 v6, v17

    move/from16 v0, v19

    move-object/from16 v2, v20

    move/from16 v4, v21

    const/4 v1, 0x0

    const/16 v9, 0x8

    const/16 v10, 0x20

    goto/16 :goto_4

    .line 216
    .end local v9    # "coordinateIndices":[I
    .end local v19    # "coordinateCount":I
    .end local v20    # "coordinates":[F
    .end local v21    # "coordinateCountSizeBits":I
    .local v0, "coordinateCount":I
    .restart local v1    # "textureId":I
    .local v2, "coordinates":[F
    .local v4, "coordinateCountSizeBits":I
    .restart local v6    # "drawMode":I
    .restart local v7    # "triangleIndexCount":I
    .local v11, "coordinateIndices":[I
    :cond_c
    move/from16 v19, v0

    move-object/from16 v20, v2

    move/from16 v21, v4

    move-object v9, v11

    .line 217
    .end local v0    # "coordinateCount":I
    .end local v2    # "coordinates":[F
    .end local v4    # "coordinateCountSizeBits":I
    .end local v11    # "coordinateIndices":[I
    .restart local v9    # "coordinateIndices":[I
    .restart local v19    # "coordinateCount":I
    .restart local v20    # "coordinates":[F
    .restart local v21    # "coordinateCountSizeBits":I
    :goto_7
    const/4 v0, 0x0

    return-object v0

    .line 212
    .end local v1    # "textureId":I
    .end local v6    # "drawMode":I
    .end local v7    # "triangleIndexCount":I
    .end local v9    # "coordinateIndices":[I
    .end local v19    # "coordinateCount":I
    .end local v20    # "coordinates":[F
    .end local v21    # "coordinateCountSizeBits":I
    .restart local v0    # "coordinateCount":I
    .restart local v2    # "coordinates":[F
    .restart local v4    # "coordinateCountSizeBits":I
    .restart local v11    # "coordinateIndices":[I
    :cond_d
    move/from16 v19, v0

    .line 236
    .end local v0    # "coordinateCount":I
    .end local v15    # "i":I
    .restart local v19    # "coordinateCount":I
    new-instance v0, Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;

    invoke-direct {v0, v14}, Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;-><init>([Landroidx/media3/exoplayer/video/spherical/Projection$SubMesh;)V

    return-object v0

    .line 181
    .end local v4    # "coordinateCountSizeBits":I
    .end local v5    # "bitInput":Landroidx/media3/common/util/ParsableBitArray;
    .end local v8    # "vertices":[F
    .end local v11    # "coordinateIndices":[I
    .end local v12    # "vertexIndex":I
    .end local v13    # "subMeshCount":I
    .end local v14    # "subMeshes":[Landroidx/media3/exoplayer/video/spherical/Projection$SubMesh;
    .end local v19    # "coordinateCount":I
    .restart local v0    # "coordinateCount":I
    :cond_e
    move/from16 v19, v0

    move-object v0, v1

    move-object/from16 v20, v2

    .line 182
    .end local v0    # "coordinateCount":I
    .end local v2    # "coordinates":[F
    .restart local v19    # "coordinateCount":I
    .restart local v20    # "coordinates":[F
    :goto_8
    return-object v0

    .line 172
    .end local v3    # "vertexCount":I
    .end local v19    # "coordinateCount":I
    .end local v20    # "coordinates":[F
    .restart local v0    # "coordinateCount":I
    :cond_f
    move/from16 v19, v0

    move-object v0, v1

    .line 173
    .end local v0    # "coordinateCount":I
    .restart local v19    # "coordinateCount":I
    :goto_9
    return-object v0
.end method

.method private static parseMshp(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;
    .locals 6
    .param p0, "input"    # Landroidx/media3/common/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/util/ParsableByteArray;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;",
            ">;"
        }
    .end annotation

    .line 120
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 121
    .local v0, "version":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 122
    return-object v1

    .line 124
    :cond_0
    const/4 v2, 0x7

    invoke-virtual {p0, v2}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 125
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 126
    .local v2, "encoding":I
    const v3, 0x64666c38

    if-ne v2, v3, :cond_2

    .line 127
    new-instance v3, Landroidx/media3/common/util/ParsableByteArray;

    invoke-direct {v3}, Landroidx/media3/common/util/ParsableByteArray;-><init>()V

    .line 128
    .local v3, "output":Landroidx/media3/common/util/ParsableByteArray;
    new-instance v4, Ljava/util/zip/Inflater;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 130
    .local v4, "inflater":Ljava/util/zip/Inflater;
    :try_start_0
    invoke-static {p0, v3, v4}, Landroidx/media3/common/util/Util;->inflate(Landroidx/media3/common/util/ParsableByteArray;Landroidx/media3/common/util/ParsableByteArray;Ljava/util/zip/Inflater;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v5, :cond_1

    .line 131
    nop

    .line 134
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    .line 131
    return-object v1

    .line 134
    :cond_1
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    .line 135
    nop

    .line 136
    move-object p0, v3

    .end local v3    # "output":Landroidx/media3/common/util/ParsableByteArray;
    .end local v4    # "inflater":Ljava/util/zip/Inflater;
    goto :goto_0

    .line 134
    .restart local v3    # "output":Landroidx/media3/common/util/ParsableByteArray;
    .restart local v4    # "inflater":Ljava/util/zip/Inflater;
    :catchall_0
    move-exception v1

    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    .line 135
    throw v1

    .line 137
    .end local v3    # "output":Landroidx/media3/common/util/ParsableByteArray;
    .end local v4    # "inflater":Ljava/util/zip/Inflater;
    :cond_2
    const v3, 0x72617720

    if-eq v2, v3, :cond_3

    .line 138
    return-object v1

    .line 137
    :cond_3
    :goto_0
    nop

    .line 140
    invoke-static {p0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->parseRawMshpData(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;

    move-result-object v1

    return-object v1
.end method

.method private static parseProj(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;
    .locals 5
    .param p0, "input"    # Landroidx/media3/common/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/util/ParsableByteArray;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;",
            ">;"
        }
    .end annotation

    .line 98
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 99
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 100
    .local v0, "position":I
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->limit()I

    move-result v1

    .line 101
    .local v1, "limit":I
    :goto_0
    const/4 v2, 0x0

    if-ge v0, v1, :cond_4

    .line 102
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v3

    add-int/2addr v3, v0

    .line 103
    .local v3, "childEnd":I
    if-le v3, v0, :cond_3

    if-le v3, v1, :cond_0

    goto :goto_2

    .line 106
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 108
    .local v2, "childAtomType":I
    const v4, 0x79746d70

    if-eq v2, v4, :cond_2

    const v4, 0x6d736870

    if-ne v2, v4, :cond_1

    goto :goto_1

    .line 112
    :cond_1
    move v0, v3

    .line 113
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 114
    .end local v2    # "childAtomType":I
    .end local v3    # "childEnd":I
    goto :goto_0

    .line 109
    .restart local v2    # "childAtomType":I
    .restart local v3    # "childEnd":I
    :cond_2
    :goto_1
    invoke-virtual {p0, v3}, Landroidx/media3/common/util/ParsableByteArray;->setLimit(I)V

    .line 110
    invoke-static {p0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->parseMshp(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;

    move-result-object v4

    return-object v4

    .line 104
    .end local v2    # "childAtomType":I
    :cond_3
    :goto_2
    return-object v2

    .line 115
    .end local v3    # "childEnd":I
    :cond_4
    return-object v2
.end method

.method private static parseRawMshpData(Landroidx/media3/common/util/ParsableByteArray;)Ljava/util/ArrayList;
    .locals 7
    .param p0, "input"    # Landroidx/media3/common/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/util/ParsableByteArray;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;",
            ">;"
        }
    .end annotation

    .line 146
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 147
    .local v0, "meshes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;>;"
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 148
    .local v1, "position":I
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->limit()I

    move-result v2

    .line 149
    .local v2, "limit":I
    :goto_0
    if-ge v1, v2, :cond_4

    .line 150
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v3

    add-int/2addr v3, v1

    .line 151
    .local v3, "childEnd":I
    const/4 v4, 0x0

    if-le v3, v1, :cond_3

    if-le v3, v2, :cond_0

    goto :goto_1

    .line 154
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 155
    .local v5, "childAtomType":I
    const v6, 0x6d657368

    if-ne v5, v6, :cond_2

    .line 156
    invoke-static {p0}, Landroidx/media3/exoplayer/video/spherical/ProjectionDecoder;->parseMesh(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;

    move-result-object v6

    .line 157
    .local v6, "mesh":Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;
    if-nez v6, :cond_1

    .line 158
    return-object v4

    .line 160
    :cond_1
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 162
    .end local v6    # "mesh":Landroidx/media3/exoplayer/video/spherical/Projection$Mesh;
    :cond_2
    move v1, v3

    .line 163
    invoke-virtual {p0, v1}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 164
    .end local v3    # "childEnd":I
    .end local v5    # "childAtomType":I
    goto :goto_0

    .line 152
    .restart local v3    # "childEnd":I
    :cond_3
    :goto_1
    return-object v4

    .line 165
    .end local v3    # "childEnd":I
    :cond_4
    return-object v0
.end method
