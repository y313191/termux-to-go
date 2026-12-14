.class final Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;
.super Ljava/lang/Object;
.source "MergingMetadataSampleStream.java"

# interfaces
.implements Landroidx/media3/exoplayer/source/SampleStream;


# static fields
.field private static final DEFAULT_MAX_NUM_REORDER_SAMPLES:I = 0x10


# instance fields
.field private activeMetadata:[B

.field private lastMetadataPtsUs:J

.field private final maxCacheSize:I

.field private final metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

.field private final metadataCache:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "[B>;"
        }
    .end annotation
.end field

.field private final metadataFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

.field private final metadataSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

.field private metadataStreamEnded:Z

.field private metadataTrackInvalid:Z

.field private final videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;


# direct methods
.method constructor <init>(Landroidx/media3/exoplayer/source/SampleStream;Landroidx/media3/exoplayer/source/SampleStream;Landroidx/media3/common/Format;)V
    .locals 2
    .param p1, "videoSampleStream"    # Landroidx/media3/exoplayer/source/SampleStream;
    .param p2, "metadataSampleStream"    # Landroidx/media3/exoplayer/source/SampleStream;
    .param p3, "videoFormat"    # Landroidx/media3/common/Format;

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    .line 78
    iput-object p2, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    .line 79
    new-instance v0, Landroidx/media3/exoplayer/FormatHolder;

    invoke-direct {v0}, Landroidx/media3/exoplayer/FormatHolder;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

    .line 80
    new-instance v0, Landroidx/media3/decoder/DecoderInputBuffer;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroidx/media3/decoder/DecoderInputBuffer;-><init>(I)V

    iput-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    .line 81
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    .line 82
    invoke-static {p3}, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->getMaxCacheSize(Landroidx/media3/common/Format;)I

    move-result v0

    iput v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->maxCacheSize:I

    .line 83
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->lastMetadataPtsUs:J

    .line 84
    return-void
.end method

.method private static attachSupplementalData(Landroidx/media3/decoder/DecoderInputBuffer;[B)V
    .locals 1
    .param p0, "buffer"    # Landroidx/media3/decoder/DecoderInputBuffer;
    .param p1, "metadata"    # [B

    .line 239
    array-length v0, p1

    invoke-virtual {p0, v0}, Landroidx/media3/decoder/DecoderInputBuffer;->resetSupplementalData(I)V

    .line 240
    iget-object v0, p0, Landroidx/media3/decoder/DecoderInputBuffer;->supplementalData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 241
    const/high16 v0, 0x10000000

    invoke-virtual {p0, v0}, Landroidx/media3/decoder/DecoderInputBuffer;->addFlag(I)V

    .line 242
    return-void
.end method

.method private evictCacheIfNeeded()V
    .locals 2

    .line 246
    nop

    :goto_0
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    iget v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->maxCacheSize:I

    if-le v0, v1, :cond_0

    .line 247
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/util/LongSparseArray;->removeAt(I)V

    goto :goto_0

    .line 249
    :cond_0
    return-void
.end method

.method private findActiveMetadata(J)[B
    .locals 4
    .param p1, "videoPtsUs"    # J

    .line 224
    const/4 v0, 0x0

    .line 225
    .local v0, "bestMatch":[B
    iget-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_0
    if-ltz v1, :cond_1

    .line 226
    iget-object v2, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v2, v1}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v2

    cmp-long v2, v2, p1

    if-gtz v2, :cond_0

    .line 227
    iget-object v2, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v2, v1}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, [B

    .line 228
    goto :goto_1

    .line 225
    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 231
    .end local v1    # "i":I
    :cond_1
    :goto_1
    if-eqz v0, :cond_2

    .line 232
    iput-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->activeMetadata:[B

    .line 234
    :cond_2
    iget-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->activeMetadata:[B

    return-object v1
.end method

.method private static getMaxCacheSize(Landroidx/media3/common/Format;)I
    .locals 2
    .param p0, "videoFormat"    # Landroidx/media3/common/Format;

    .line 257
    iget v0, p0, Landroidx/media3/common/Format;->maxNumReorderSamples:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 258
    iget v0, p0, Landroidx/media3/common/Format;->maxNumReorderSamples:I

    add-int/lit8 v0, v0, 0x2

    return v0

    .line 260
    :cond_0
    const/16 v0, 0x12

    return v0
.end method

.method private populateMetadataCache(J)V
    .locals 12
    .param p1, "videoPtsUs"    # J

    .line 155
    iget-boolean v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataStreamEnded:Z

    if-eqz v0, :cond_0

    .line 156
    return-void

    .line 159
    :cond_0
    :goto_0
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->clear()V

    .line 161
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    iget-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

    iget-object v2, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    .line 162
    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroidx/media3/exoplayer/source/SampleStream;->readData(Landroidx/media3/exoplayer/FormatHolder;Landroidx/media3/decoder/DecoderInputBuffer;I)I

    move-result v0

    .line 163
    .local v0, "result":I
    const/4 v1, -0x3

    if-ne v0, v1, :cond_1

    .line 164
    goto/16 :goto_3

    .line 166
    :cond_1
    const/4 v1, -0x5

    if-ne v0, v1, :cond_2

    .line 168
    goto :goto_0

    .line 171
    :cond_2
    iget-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v1}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 172
    iput-boolean v2, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataStreamEnded:Z

    .line 173
    goto/16 :goto_3

    .line 175
    :cond_3
    iget-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    iget-wide v4, v1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    .line 177
    .local v4, "metadataPtsUs":J
    iget-wide v6, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->lastMetadataPtsUs:J

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v6, v8

    if-eqz v1, :cond_4

    iget-wide v6, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->lastMetadataPtsUs:J

    cmp-long v1, v4, v6

    if-gez v1, :cond_4

    .line 178
    iput-boolean v2, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataTrackInvalid:Z

    .line 179
    iget-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->clear()V

    .line 180
    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->activeMetadata:[B

    .line 182
    :cond_4
    iput-wide v4, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->lastMetadataPtsUs:J

    .line 183
    iget-object v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    iget-object v1, v1, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    .line 184
    .local v1, "data":Ljava/nio/ByteBuffer;
    iget-boolean v2, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataTrackInvalid:Z

    if-nez v2, :cond_7

    if-eqz v1, :cond_7

    .line 185
    iget-object v2, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v2}, Landroidx/media3/decoder/DecoderInputBuffer;->flip()V

    .line 186
    iget-object v2, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

    iget-object v2, v2, Landroidx/media3/exoplayer/FormatHolder;->format:Landroidx/media3/common/Format;

    .line 187
    .local v2, "format":Landroidx/media3/common/Format;
    const/4 v6, 0x0

    .line 188
    .local v6, "initializationDataSize":I
    if-eqz v2, :cond_5

    .line 189
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    iget-object v8, v2, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_5

    .line 190
    iget-object v8, v2, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    array-length v8, v8

    add-int/2addr v6, v8

    .line 189
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 193
    .end local v7    # "i":I
    :cond_5
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v7

    add-int/2addr v7, v6

    new-array v7, v7, [B

    .line 194
    .local v7, "payload":[B
    const/4 v8, 0x0

    .line 195
    .local v8, "offset":I
    if-eqz v2, :cond_6

    .line 196
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_2
    iget-object v10, v2, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_6

    .line 197
    iget-object v10, v2, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    .line 198
    .local v10, "initData":[B
    array-length v11, v10

    invoke-static {v10, v3, v7, v8, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 199
    array-length v11, v10

    add-int/2addr v8, v11

    .line 196
    .end local v10    # "initData":[B
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 202
    .end local v9    # "i":I
    :cond_6
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    invoke-virtual {v1, v7, v8, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 203
    iget-object v3, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v3, v4, v5, v7}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 204
    invoke-direct {p0}, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->evictCacheIfNeeded()V

    .line 206
    .end local v2    # "format":Landroidx/media3/common/Format;
    .end local v6    # "initializationDataSize":I
    .end local v7    # "payload":[B
    .end local v8    # "offset":I
    :cond_7
    cmp-long v2, v4, p1

    if-lez v2, :cond_8

    .line 208
    nop

    .line 211
    .end local v0    # "result":I
    .end local v1    # "data":Ljava/nio/ByteBuffer;
    .end local v4    # "metadataPtsUs":J
    :goto_3
    return-void

    .line 210
    :cond_8
    goto/16 :goto_0
.end method


# virtual methods
.method public getFlags()I
    .locals 1

    .line 134
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/SampleStream;->getFlags()I

    move-result v0

    return v0
.end method

.method getMetadataStream()Landroidx/media3/exoplayer/source/SampleStream;
    .locals 1

    .line 93
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    return-object v0
.end method

.method getPrimaryStream()Landroidx/media3/exoplayer/source/SampleStream;
    .locals 1

    .line 88
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    return-object v0
.end method

.method public isReady()Z
    .locals 1

    .line 98
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/SampleStream;->isReady()Z

    move-result v0

    return v0
.end method

.method public maybeThrowError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/SampleStream;->maybeThrowError()V

    .line 104
    iget-boolean v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataTrackInvalid:Z

    if-nez v0, :cond_0

    .line 105
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/SampleStream;->maybeThrowError()V

    .line 107
    :cond_0
    return-void
.end method

.method public readData(Landroidx/media3/exoplayer/FormatHolder;Landroidx/media3/decoder/DecoderInputBuffer;I)I
    .locals 3
    .param p1, "formatHolder"    # Landroidx/media3/exoplayer/FormatHolder;
    .param p2, "buffer"    # Landroidx/media3/decoder/DecoderInputBuffer;
    .param p3, "readFlags"    # I

    .line 112
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/exoplayer/source/SampleStream;->readData(Landroidx/media3/exoplayer/FormatHolder;Landroidx/media3/decoder/DecoderInputBuffer;I)I

    move-result v0

    .line 113
    .local v0, "result":I
    const/4 v1, -0x4

    if-ne v0, v1, :cond_0

    .line 114
    invoke-virtual {p2}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v1

    if-nez v1, :cond_0

    and-int/lit8 v1, p3, 0x4

    if-nez v1, :cond_0

    and-int/lit8 v1, p3, 0x1

    if-nez v1, :cond_0

    iget-boolean v1, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataTrackInvalid:Z

    if-nez v1, :cond_0

    .line 118
    iget-wide v1, p2, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    invoke-direct {p0, v1, v2}, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->populateMetadataCache(J)V

    .line 119
    iget-wide v1, p2, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    invoke-direct {p0, v1, v2}, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->findActiveMetadata(J)[B

    move-result-object v1

    .line 120
    .local v1, "metadata":[B
    if-eqz v1, :cond_0

    .line 121
    invoke-static {p2, v1}, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->attachSupplementalData(Landroidx/media3/decoder/DecoderInputBuffer;[B)V

    .line 124
    .end local v1    # "metadata":[B
    :cond_0
    return v0
.end method

.method reset()V
    .locals 2

    .line 142
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataCache:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->clear()V

    .line 143
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->activeMetadata:[B

    .line 144
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->lastMetadataPtsUs:J

    .line 145
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataTrackInvalid:Z

    .line 146
    iput-boolean v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataStreamEnded:Z

    .line 147
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->metadataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->clear()V

    .line 148
    return-void
.end method

.method public skipData(J)I
    .locals 1
    .param p1, "positionUs"    # J

    .line 129
    iget-object v0, p0, Landroidx/media3/exoplayer/source/MergingMetadataSampleStream;->videoSampleStream:Landroidx/media3/exoplayer/source/SampleStream;

    invoke-interface {v0, p1, p2}, Landroidx/media3/exoplayer/source/SampleStream;->skipData(J)I

    move-result v0

    return v0
.end method
