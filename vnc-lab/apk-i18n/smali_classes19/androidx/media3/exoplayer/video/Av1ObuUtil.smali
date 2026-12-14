.class public final Landroidx/media3/exoplayer/video/Av1ObuUtil;
.super Ljava/lang/Object;
.source "Av1ObuUtil.java"


# static fields
.field private static final expectedAv1Hdr10PlusPayloadPrefix:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const/4 v0, 0x6

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Landroidx/media3/exoplayer/video/Av1ObuUtil;->expectedAv1Hdr10PlusPayloadPrefix:[B

    return-void

    nop

    :array_0
    .array-data 1
        -0x4bt
        0x0t
        0x3ct
        0x0t
        0x1t
        0x4t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isHdr10PlusMetadata(Ljava/nio/ByteBuffer;)Z
    .locals 5
    .param p0, "payload"    # Ljava/nio/ByteBuffer;

    .line 99
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    sget-object v1, Landroidx/media3/exoplayer/video/Av1ObuUtil;->expectedAv1Hdr10PlusPayloadPrefix:[B

    array-length v1, v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    .line 100
    return v2

    .line 102
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 103
    .local v0, "position":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    sget-object v3, Landroidx/media3/exoplayer/video/Av1ObuUtil;->expectedAv1Hdr10PlusPayloadPrefix:[B

    array-length v3, v3

    if-ge v1, v3, :cond_2

    .line 104
    add-int v3, v0, v1

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    sget-object v4, Landroidx/media3/exoplayer/video/Av1ObuUtil;->expectedAv1Hdr10PlusPayloadPrefix:[B

    aget-byte v4, v4, v1

    if-eq v3, v4, :cond_1

    .line 105
    return v2

    .line 103
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 108
    .end local v1    # "i":I
    :cond_2
    const/4 v1, 0x1

    return v1
.end method

.method public static stripAllT35Metadata(Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 54
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroidx/media3/exoplayer/video/Av1ObuUtil;->stripT35Metadata(Ljava/nio/ByteBuffer;Z)V

    .line 55
    return-void
.end method

.method public static stripNonHdr10PlusT35Metadata(Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;

    .line 67
    const/4 v0, 0x1

    invoke-static {p0, v0}, Landroidx/media3/exoplayer/video/Av1ObuUtil;->stripT35Metadata(Ljava/nio/ByteBuffer;Z)V

    .line 68
    return-void
.end method

.method private static stripT35Metadata(Ljava/nio/ByteBuffer;Z)V
    .locals 6
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;
    .param p1, "keepHdr10Plus"    # Z

    .line 71
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Landroidx/media3/container/ObuParser;->split(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v0

    .line 72
    .local v0, "obus":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/container/ObuParser$Obu;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/container/ObuParser$Obu;

    .line 73
    .local v2, "obu":Landroidx/media3/container/ObuParser$Obu;
    iget v3, v2, Landroidx/media3/container/ObuParser$Obu;->type:I

    const/4 v4, 0x5

    if-eq v3, v4, :cond_0

    .line 74
    goto :goto_0

    .line 78
    :cond_0
    :try_start_0
    invoke-static {v2}, Landroidx/media3/container/ObuParser$Metadata;->parse(Landroidx/media3/container/ObuParser$Obu;)Landroidx/media3/container/ObuParser$Metadata;

    move-result-object v3
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    .line 83
    .local v3, "metadata":Landroidx/media3/container/ObuParser$Metadata;
    nop

    .line 84
    iget v4, v3, Landroidx/media3/container/ObuParser$Metadata;->type:I

    const/4 v5, 0x4

    if-eq v4, v5, :cond_1

    .line 85
    goto :goto_0

    .line 87
    :cond_1
    if-eqz p1, :cond_2

    iget-object v4, v3, Landroidx/media3/container/ObuParser$Metadata;->payload:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Landroidx/media3/exoplayer/video/Av1ObuUtil;->isHdr10PlusMetadata(Ljava/nio/ByteBuffer;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 93
    :cond_2
    iget-object v4, v2, Landroidx/media3/container/ObuParser$Obu;->payload:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    const/16 v5, 0x1f

    invoke-virtual {p0, v4, v5}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 95
    .end local v2    # "obu":Landroidx/media3/container/ObuParser$Obu;
    .end local v3    # "metadata":Landroidx/media3/container/ObuParser$Metadata;
    :cond_3
    goto :goto_0

    .line 79
    .restart local v2    # "obu":Landroidx/media3/container/ObuParser$Obu;
    :catch_0
    move-exception v3

    .line 82
    .local v3, "e":Ljava/nio/BufferUnderflowException;
    goto :goto_0

    .line 96
    .end local v2    # "obu":Landroidx/media3/container/ObuParser$Obu;
    .end local v3    # "e":Ljava/nio/BufferUnderflowException;
    :cond_4
    return-void
.end method
