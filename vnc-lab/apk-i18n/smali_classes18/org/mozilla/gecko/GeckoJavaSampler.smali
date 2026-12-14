.class public Lorg/mozilla/gecko/GeckoJavaSampler;
.super Ljava/lang/Object;
.source "GeckoJavaSampler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;,
        Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;,
        Lorg/mozilla/gecko/GeckoJavaSampler$Sample;,
        Lorg/mozilla/gecko/GeckoJavaSampler$Marker;,
        Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;,
        Lorg/mozilla/gecko/GeckoJavaSampler$Frame;
    }
.end annotation


# static fields
.field public static final INTENT_PROFILER_STATE_CHANGED:Ljava/lang/String; = "org.mozilla.fenix.PROFILER_STATE_CHANGED"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoJavaSampler"

.field private static final PROFILER_SERVICE_ACTION:Ljava/lang/String; = "mozilla.perf.action.START_PROFILING"

.field private static final PROFILER_SERVICE_CLASS_NAME:Ljava/lang/String; = "org.mozilla.fenix.perf.ProfilerService"

.field private static final REPLACEMENT_MAIN_THREAD_ID:J = 0x1L

.field private static final REPLACEMENT_MAIN_THREAD_NAME:Ljava/lang/String; = "AndroidUI"

.field private static final sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

.field private static volatile sProguardUuid:Ljava/lang/String;

.field private static final sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;>;"
        }
    .end annotation
.end field

.field private static sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

.field private static sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method static bridge synthetic -$$Nest$smgetAdjustedThreadId(J)J
    .locals 0

    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoJavaSampler;->getAdjustedThreadId(J)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$smgetProfilerTime()D
    .locals 2

    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->getProfilerTime()D

    move-result-wide v0

    return-wide v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 82
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    .line 85
    new-instance v0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addMarker(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V
    .locals 1

    .line 338
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    invoke-static {v0, p0, p1, p2, p3}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->-$$Nest$maddMarker(Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V

    .line 339
    return-void
.end method

.method private static doAnyFiltersMatchPid(Ljava/util/List;J)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;J)Z"
        }
    .end annotation

    .line 718
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 719
    const-string v1, "pid:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 720
    goto :goto_0

    .line 724
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 725
    cmp-long v0, v0, p1

    if-nez v0, :cond_1

    .line 726
    const/4 p0, 0x1

    return p0

    .line 730
    :cond_1
    goto :goto_1

    .line 728
    :catch_0
    move-exception v0

    .line 731
    :goto_1
    goto :goto_0

    .line 733
    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private static getActiveThreads(Ljava/lang/ThreadGroup;)[Ljava/lang/Thread;
    .locals 3

    .line 747
    nop

    :cond_0
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->activeCount()I

    move-result v0

    add-int/lit8 v0, v0, 0xf

    new-array v1, v0, [Ljava/lang/Thread;

    .line 748
    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;Z)I

    move-result v2

    .line 749
    if-ge v2, v0, :cond_0

    .line 753
    const/4 p0, 0x0

    invoke-static {v1, p0, v2}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Thread;

    return-object p0
.end method

.method private static declared-synchronized getAdjustedThreadId(J)J
    .locals 3

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 474
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmMainThreadId(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v1, p0, v1

    if-nez v1, :cond_0

    const-wide/16 p0, 0x1

    :cond_0
    monitor-exit v0

    return-wide p0

    .line 474
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getDeviceInformation()Ljava/lang/String;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 864
    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 865
    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 866
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 867
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getFrameLineNumber(II)I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 511
    :try_start_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoJavaSampler;->getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    move-result-object p0

    .line 512
    if-eqz p0, :cond_0

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mFrames:[Lorg/mozilla/gecko/GeckoJavaSampler$Frame;

    array-length v1, v1

    if-ge p1, v1, :cond_0

    .line 513
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mFrames:[Lorg/mozilla/gecko/GeckoJavaSampler$Frame;

    aget-object p0, p0, p1

    .line 514
    if-eqz p0, :cond_0

    .line 515
    iget p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;->lineNumber:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    .line 518
    :cond_0
    monitor-exit v0

    const/4 p0, -0x1

    return p0

    .line 510
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getFrameName(II)Ljava/lang/String;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 491
    :try_start_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoJavaSampler;->getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    move-result-object p0

    .line 492
    const/4 v1, 0x0

    if-eqz p0, :cond_1

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mFrames:[Lorg/mozilla/gecko/GeckoJavaSampler$Frame;

    array-length v2, v2

    if-ge p1, v2, :cond_1

    .line 493
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mFrames:[Lorg/mozilla/gecko/GeckoJavaSampler$Frame;

    aget-object p0, p0, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 494
    if-nez p0, :cond_0

    .line 495
    monitor-exit v0

    return-object v1

    .line 497
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;->className:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;->methodName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "()"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    .line 499
    :cond_1
    monitor-exit v0

    return-object v1

    .line 490
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static native getProfilerTime()D
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static getProguardUuid()Ljava/lang/String;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 884
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sProguardUuid:Ljava/lang/String;

    return-object v0
.end method

.method public static declared-synchronized getRegisteredThreadCount()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 448
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmThreadsToProfile(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 448
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getRegisteredThreadInfo(I)Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 453
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmThreadsToProfile(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Thread;

    .line 457
    invoke-static {p0}, Lorg/mozilla/gecko/util/ThreadUtils;->getThreadId(Ljava/lang/Thread;)J

    move-result-wide v1

    sget-object v3, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v3}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmMainThreadId(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 458
    const-string v1, "AndroidUI"

    goto :goto_0

    .line 459
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    .line 462
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (JVM)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 463
    new-instance v2, Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;

    invoke-static {p0}, Lorg/mozilla/gecko/util/ThreadUtils;->getThreadId(Ljava/lang/Thread;)J

    move-result-wide v3

    invoke-static {v3, v4}, Lorg/mozilla/gecko/GeckoJavaSampler;->getAdjustedThreadId(J)J

    move-result-wide v3

    invoke-direct {v2, v3, v4, v1}, Lorg/mozilla/gecko/GeckoJavaSampler$ThreadInfo;-><init>(JLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v2

    .line 452
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static getRootThreadGroup()Ljava/lang/ThreadGroup;
    .locals 3

    .line 759
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ThreadGroup;

    .line 761
    const/4 v1, 0x0

    .line 762
    :goto_0
    if-eqz v0, :cond_0

    .line 763
    nop

    .line 764
    invoke-virtual {v0}, Ljava/lang/ThreadGroup;->getParent()Ljava/lang/ThreadGroup;

    move-result-object v1

    move-object v2, v1

    move-object v1, v0

    move-object v0, v2

    goto :goto_0

    .line 766
    :cond_0
    return-object v1
.end method

.method private static declared-synchronized getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;
    .locals 2

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 438
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v1, p0}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$mgetSample(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 438
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getSampleTime(I)D
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 479
    :try_start_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoJavaSampler;->getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    move-result-object p0

    .line 480
    if-eqz p0, :cond_1

    .line 481
    iget-wide v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mJavaTime:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    .line 482
    iget-wide v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mJavaTime:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    long-to-double v1, v1

    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->getProfilerTime()D

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-double/2addr v1, v3

    monitor-exit v0

    return-wide v1

    .line 484
    :cond_0
    :try_start_1
    iget-wide v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mTime:D
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-wide v1

    .line 486
    :cond_1
    monitor-exit v0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 478
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getThreadId(I)J
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 468
    :try_start_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoJavaSampler;->getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    move-result-object p0

    .line 469
    if-eqz p0, :cond_0

    iget-wide v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mThreadId:J

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    invoke-static {v1, v2}, Lorg/mozilla/gecko/GeckoJavaSampler;->getAdjustedThreadId(J)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-wide v1

    .line 467
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static getThreadsToProfile([Ljava/lang/Object;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation

    .line 645
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 646
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    .line 652
    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 655
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 656
    goto :goto_1

    .line 659
    :cond_0
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 646
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 662
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->getRootThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object p0

    .line 663
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoJavaSampler;->getActiveThreads(Ljava/lang/ThreadGroup;)[Ljava/lang/Thread;

    move-result-object p0

    .line 664
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    .line 668
    const-string v3, "*"

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v0, v3, v4}, Lorg/mozilla/gecko/GeckoJavaSampler;->doAnyFiltersMatchPid(Ljava/util/List;J)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_3

    .line 681
    :cond_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 682
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 684
    array-length v4, p0

    :goto_2
    if-ge v2, v4, :cond_4

    aget-object v5, p0, v2

    .line 685
    invoke-static {v5, v0, v1}, Lorg/mozilla/gecko/GeckoJavaSampler;->shouldProfileThread(Ljava/lang/Thread;Ljava/util/List;Ljava/lang/Thread;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 686
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 684
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 689
    :cond_4
    return-object v3

    .line 669
    :cond_5
    :goto_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 670
    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 671
    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    .line 672
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 674
    :cond_6
    return-object v0
.end method

.method public static isProfilerActive()Z
    .locals 1

    .line 98
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static notifyProfilerStateChanged(Z)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 828
    if-eqz p0, :cond_0

    .line 829
    new-instance v0, Landroid/content/ComponentName;

    .line 830
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "org.mozilla.fenix.perf.ProfilerService"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 831
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 832
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 833
    const-string v0, "mozilla.perf.action.START_PROFILING"

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 834
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V

    .line 837
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "org.mozilla.fenix.PROFILER_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 838
    const-string v1, "isActive"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 839
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 840
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 841
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ".permission.PROFILER_INTERNAL"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 842
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0, p0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 843
    return-void
.end method

.method public static pauseSampling()V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 771
    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 772
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/ScheduledFuture;

    .line 773
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 774
    monitor-exit v0

    .line 775
    return-void

    .line 774
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static pollNextMarker()Lorg/mozilla/gecko/GeckoJavaSampler$Marker;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 443
    sget-object v0, Lorg/mozilla/gecko/GeckoJavaSampler;->sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->-$$Nest$mpollNextMarker(Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;)Lorg/mozilla/gecko/GeckoJavaSampler$Marker;

    move-result-object v0

    return-object v0
.end method

.method public static setProguardUuid(Ljava/lang/String;)V
    .locals 0

    .line 878
    sput-object p0, Lorg/mozilla/gecko/GeckoJavaSampler;->sProguardUuid:Ljava/lang/String;

    .line 879
    return-void
.end method

.method private static shouldProfileThread(Ljava/lang/Thread;Ljava/util/List;Ljava/lang/Thread;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Thread;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Thread;",
            ")Z"
        }
    .end annotation

    .line 694
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 695
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 696
    return v2

    .line 699
    :cond_0
    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 700
    return v2

    .line 703
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 707
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 708
    const/4 p0, 0x1

    return p0

    .line 710
    :cond_2
    goto :goto_0

    .line 712
    :cond_3
    return v2
.end method

.method public static start([Ljava/lang/Object;II)V
    .locals 8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 614
    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 615
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    if-eqz v1, :cond_0

    .line 616
    monitor-exit v0

    return-void

    .line 619
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/ScheduledFuture;

    .line 620
    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledFuture;->isDone()Z

    move-result v1

    if-nez v1, :cond_1

    .line 621
    monitor-exit v0

    return-void

    .line 626
    :cond_1
    const v1, 0x1d4c0

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 628
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoJavaSampler;->getThreadsToProfile([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 629
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_2

    .line 632
    const-string v1, "GeckoJavaSampler"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Number of threads to profile: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 634
    new-instance v1, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-direct {v1, p0, p1, p2}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;-><init>(Ljava/util/List;II)V

    sput-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    .line 635
    sget-object p1, Lorg/mozilla/gecko/GeckoJavaSampler;->sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->start(ILjava/util/List;)V

    .line 636
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    .line 637
    sget-object p0, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    sget-object v2, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    sget-object p1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    iget p1, p1, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mInterval:I

    int-to-long v5, p1

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 638
    const-wide/16 v3, 0x0

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    .line 637
    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 640
    monitor-exit v0

    .line 641
    return-void

    .line 630
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Expected >= 1 thread to profile (main thread)."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 640
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static startProfiler([Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 852
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoJavaSampler;->startProfilerNative([Ljava/lang/String;[Ljava/lang/String;)V

    .line 853
    return-void
.end method

.method private static native startProfilerNative([Ljava/lang/String;[Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "StartProfiler"
    .end annotation
.end method

.method public static stop()V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 792
    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 793
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    if-nez v1, :cond_0

    .line 794
    monitor-exit v0

    return-void

    .line 797
    :cond_0
    const-string v1, "GeckoJavaSampler"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Profiler stopping. Sample array position: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v3}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmSamplePos(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". Overflowed? "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    invoke-static {v3}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->-$$Nest$fgetmBufferOverflowed(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 805
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 807
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x3e8

    invoke-interface {v1, v3, v4, v2}, Ljava/util/concurrent/ScheduledExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 811
    goto :goto_0

    .line 808
    :catch_0
    move-exception v1

    .line 809
    :try_start_2
    const-string v1, "GeckoJavaSampler"

    const-string v2, "Sampling scheduler isn\'t terminated. Last sampling data might be broken."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 810
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 812
    :goto_0
    const/4 v1, 0x0

    sput-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    .line 813
    sput-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    .line 814
    sget-object v2, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 815
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sMarkerStorage:Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;

    invoke-virtual {v1}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->stop()V

    .line 816
    monitor-exit v0

    .line 817
    return-void

    .line 816
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public static stopProfiler()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "[B>;"
        }
    .end annotation

    .line 856
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 857
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoJavaSampler;->stopProfilerNative(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 858
    return-object v0
.end method

.method private static native stopProfilerNative(Lorg/mozilla/geckoview/GeckoResult;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "[B>;)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "StopProfiler"
    .end annotation
.end method

.method public static tryToGetProfilerTime()Ljava/lang/Double;
    .locals 2

    .line 108
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->isProfilerActive()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 110
    return-object v1

    .line 112
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 115
    return-object v1

    .line 118
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->getProfilerTime()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0
.end method

.method public static unpauseSampling()V
    .locals 9
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 780
    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 781
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 782
    monitor-exit v0

    return-void

    .line 784
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingFuture:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v2, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingScheduler:Ljava/util/concurrent/ScheduledExecutorService;

    sget-object v3, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    sget-object v4, Lorg/mozilla/gecko/GeckoJavaSampler;->sSamplingRunnable:Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;

    iget v4, v4, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mInterval:I

    int-to-long v6, v4

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 785
    const-wide/16 v4, 0x0

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v2

    .line 784
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 787
    monitor-exit v0

    .line 788
    return-void

    .line 787
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
