.class Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;
.super Ljava/lang/Object;
.source "GeckoJavaSampler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoJavaSampler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SamplingRunnable"
.end annotation


# instance fields
.field private mBufferOverflowed:Z

.field public final mInterval:I

.field private final mMainThreadId:J

.field private final mSampleCount:I

.field private mSamplePos:I

.field private final mSamples:[Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

.field private final mThreadsToProfile:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmBufferOverflowed(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mBufferOverflowed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMainThreadId(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)J
    .locals 2

    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mMainThreadId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmSamplePos(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmThreadsToProfile(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mThreadsToProfile:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetSample(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Ljava/util/List;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Thread;",
            ">;II)V"
        }
    .end annotation

    .line 367
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 346
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->getThreadId(Ljava/lang/Thread;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mMainThreadId:J

    .line 352
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mBufferOverflowed:Z

    .line 368
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mThreadsToProfile:Ljava/util/List;

    .line 370
    const/4 p1, 0x1

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mInterval:I

    .line 371
    iput p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSampleCount:I

    .line 372
    iget p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSampleCount:I

    new-array p1, p1, [Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamples:[Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    .line 373
    iput v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    .line 374
    return-void
.end method

.method private getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;
    .locals 2

    .line 407
    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 408
    :try_start_0
    iget v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSampleCount:I

    if-lt p1, v1, :cond_0

    .line 410
    monitor-exit v0

    const/4 p1, 0x0

    return-object p1

    .line 413
    :cond_0
    nop

    .line 414
    iget-boolean v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mBufferOverflowed:Z

    if-eqz v1, :cond_1

    .line 417
    iget v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    add-int/2addr p1, v1

    iget v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSampleCount:I

    rem-int/2addr p1, v1

    .line 423
    :cond_1
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamples:[Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    aget-object p1, v1, p1

    monitor-exit v0

    return-object p1

    .line 424
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 378
    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 384
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    :try_start_0
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mThreadsToProfile:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 385
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mThreadsToProfile:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Thread;

    .line 389
    invoke-virtual {v3}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    .line 390
    array-length v5, v4

    if-nez v5, :cond_0

    .line 391
    goto :goto_1

    .line 394
    :cond_0
    iget-object v5, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamples:[Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    iget v6, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    new-instance v7, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    invoke-static {v3}, Lorg/mozilla/gecko/util/ThreadUtils;->getThreadId(Ljava/lang/Thread;)J

    move-result-wide v8

    invoke-direct {v7, v8, v9, v4}, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;-><init>(J[Ljava/lang/StackTraceElement;)V

    aput-object v7, v5, v6

    .line 395
    iget v3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    .line 396
    iget v3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    iget v5, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSampleCount:I

    if-ne v3, v5, :cond_1

    .line 399
    iput v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    .line 400
    iput-boolean v4, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mBufferOverflowed:Z

    .line 384
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 403
    :cond_2
    monitor-exit v0

    .line 404
    return-void

    .line 403
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
