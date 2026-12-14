.class final Lorg/mozilla/gecko/media/SamplePool$Impl;
.super Ljava/lang/Object;
.source "SamplePool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/SamplePool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Impl"
.end annotation


# instance fields
.field private final mBufferless:Z

.field private mBuffers:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/gecko/media/SampleBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mDefaultBufferSize:I

.field private final mName:Ljava/lang/String;

.field private mNextBufferId:I

.field private final mRecycledSamples:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/gecko/media/Sample;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$mclear(Lorg/mozilla/gecko/media/SamplePool$Impl;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/SamplePool$Impl;->clear()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetBuffer(Lorg/mozilla/gecko/media/SamplePool$Impl;I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->getBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mobtain(Lorg/mozilla/gecko/media/SamplePool$Impl;I)Lorg/mozilla/gecko/media/Sample;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->obtain(I)Lorg/mozilla/gecko/media/Sample;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrecycle(Lorg/mozilla/gecko/media/SamplePool$Impl;Lorg/mozilla/gecko/media/Sample;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->recycle(Lorg/mozilla/gecko/media/Sample;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDefaultBufferSize(Lorg/mozilla/gecko/media/SamplePool$Impl;I)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->setDefaultBufferSize(I)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    const/16 v0, 0x1000

    iput v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mDefaultBufferSize:I

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mRecycledSamples:Ljava/util/List;

    .line 22
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mNextBufferId:I

    .line 23
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    .line 26
    iput-object p1, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mName:Ljava/lang/String;

    .line 27
    iput-boolean p2, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBufferless:Z

    .line 28
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ZLorg/mozilla/gecko/media/SamplePool$Impl-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/SamplePool$Impl;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method private allocateSampleAndBuffer(I)Lorg/mozilla/gecko/media/Sample;
    .locals 4

    .line 74
    iget v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mNextBufferId:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mNextBufferId:I

    .line 76
    :try_start_0
    new-instance v1, Lorg/mozilla/gecko/mozglue/SharedMemory;

    iget v2, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mDefaultBufferSize:I

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {v1, v0, p1}, Lorg/mozilla/gecko/mozglue/SharedMemory;-><init>(II)V

    .line 77
    iget-object p1, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    new-instance v3, Lorg/mozilla/gecko/media/SampleBuffer;

    invoke-direct {v3, v1}, Lorg/mozilla/gecko/media/SampleBuffer;-><init>(Lorg/mozilla/gecko/mozglue/SharedMemory;)V

    invoke-virtual {p1, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 78
    invoke-static {}, Lorg/mozilla/gecko/media/Sample;->obtain()Lorg/mozilla/gecko/media/Sample;

    move-result-object p1

    .line 79
    iput v0, p1, Lorg/mozilla/gecko/media/Sample;->bufferId:I
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    return-object p1

    .line 81
    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 82
    :goto_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->delete(I)V

    .line 83
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private declared-synchronized clear()V
    .locals 2

    monitor-enter p0

    .line 104
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mRecycledSamples:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/Sample;

    .line 105
    invoke-direct {p0, v1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->disposeSample(Lorg/mozilla/gecko/media/Sample;)V

    .line 106
    goto :goto_0

    .line 107
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mRecycledSamples:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 109
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 110
    iget-object v1, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/SampleBuffer;

    invoke-virtual {v1}, Lorg/mozilla/gecko/media/SampleBuffer;->dispose()V

    .line 109
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 112
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    monitor-exit p0

    return-void

    .line 103
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private disposeSample(Lorg/mozilla/gecko/media/Sample;)V
    .locals 2

    .line 116
    iget v0, p1, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 117
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    iget v1, p1, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/SampleBuffer;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/SampleBuffer;->dispose()V

    .line 118
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    iget v1, p1, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->delete(I)V

    .line 120
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V

    .line 121
    return-void
.end method

.method private declared-synchronized getBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 1

    monitor-enter p0

    .line 88
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/SampleBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 88
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private isUsefulSample(Lorg/mozilla/gecko/media/Sample;)Z
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    iget p1, p1, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/SampleBuffer;

    invoke-virtual {p1}, Lorg/mozilla/gecko/media/SampleBuffer;->capacity()I

    move-result p1

    iget v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mDefaultBufferSize:I

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private declared-synchronized obtain(I)Lorg/mozilla/gecko/media/Sample;
    .locals 4

    monitor-enter p0

    .line 51
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBufferless:Z

    if-eqz v0, :cond_1

    .line 52
    iget-object p1, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mRecycledSamples:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 53
    iget-object p1, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mRecycledSamples:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/Sample;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 55
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/media/Sample;->obtain()Lorg/mozilla/gecko/media/Sample;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 57
    :cond_1
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mRecycledSamples:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 58
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 59
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/Sample;

    .line 60
    iget-object v2, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    iget v3, v1, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 61
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lorg/mozilla/gecko/media/SampleBuffer;->capacity()I

    move-result v3

    if-lt v3, p1, :cond_2

    .line 62
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 63
    monitor-exit p0

    return-object v1

    .line 65
    :cond_2
    :try_start_3
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 66
    if-eqz v2, :cond_3

    .line 67
    invoke-direct {p0, v1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->disposeSample(Lorg/mozilla/gecko/media/Sample;)V

    .line 69
    :cond_3
    goto :goto_0

    .line 70
    :cond_4
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->allocateSampleAndBuffer(I)Lorg/mozilla/gecko/media/Sample;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object p1

    .line 50
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized recycle(Lorg/mozilla/gecko/media/Sample;)V
    .locals 1

    monitor-enter p0

    .line 92
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBufferless:Z

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->isUsefulSample(Lorg/mozilla/gecko/media/Sample;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 95
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/SamplePool$Impl;->disposeSample(Lorg/mozilla/gecko/media/Sample;)V

    goto :goto_1

    .line 93
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mRecycledSamples:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    :goto_1
    monitor-exit p0

    return-void

    .line 91
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized setDefaultBufferSize(I)V
    .locals 3

    monitor-enter p0

    .line 31
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBufferless:Z

    if-nez v0, :cond_4

    .line 34
    iget v0, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mDefaultBufferSize:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gt p1, v0, :cond_0

    .line 35
    monitor-exit p0

    return-void

    .line 37
    :cond_0
    :try_start_1
    iput p1, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mDefaultBufferSize:I

    .line 39
    iget-object p1, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mRecycledSamples:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 40
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 41
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/Sample;

    .line 42
    iget-object v1, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mBuffers:Landroid/util/SparseArray;

    iget v2, v0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 43
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lorg/mozilla/gecko/media/SampleBuffer;->capacity()I

    move-result v1

    iget v2, p0, Lorg/mozilla/gecko/media/SamplePool$Impl;->mDefaultBufferSize:I

    if-ge v1, v2, :cond_2

    .line 44
    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 45
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/SamplePool$Impl;->disposeSample(Lorg/mozilla/gecko/media/Sample;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 47
    :cond_2
    goto :goto_0

    .line 48
    :cond_3
    monitor-exit p0

    return-void

    .line 32
    :cond_4
    :try_start_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Setting buffer size of a bufferless pool is not allowed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 30
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method protected finalize()V
    .locals 0

    .line 125
    invoke-direct {p0}, Lorg/mozilla/gecko/media/SamplePool$Impl;->clear()V

    .line 126
    return-void
.end method
