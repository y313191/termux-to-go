.class Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;
.super Ljava/lang/Object;
.source "GeckoJavaSampler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoJavaSampler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MarkerStorage"
.end annotation


# instance fields
.field private volatile mMarkers:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lorg/mozilla/gecko/GeckoJavaSampler$Marker;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mProfiledThreadIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$maddMarker(Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->addMarker(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpollNextMarker(Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;)Lorg/mozilla/gecko/GeckoJavaSampler$Marker;
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->pollNextMarker()Lorg/mozilla/gecko/GeckoJavaSampler$Marker;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .locals 1

    .line 545
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 543
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->mProfiledThreadIds:Ljava/util/Set;

    .line 545
    return-void
.end method

.method private addMarker(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V
    .locals 9

    .line 578
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->mMarkers:Ljava/util/Queue;

    .line 579
    if-nez v0, :cond_0

    .line 581
    return-void

    .line 584
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->getThreadId(Ljava/lang/Thread;)J

    move-result-wide v3

    .line 585
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->mProfiledThreadIds:Ljava/util/Set;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 586
    return-void

    .line 589
    :cond_1
    new-instance v1, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;

    move-object v2, v1

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-direct/range {v2 .. v8}, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;-><init>(JLjava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V

    .line 590
    invoke-interface {v0, v1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    move-result p1

    .line 591
    :goto_0
    if-nez p1, :cond_2

    .line 593
    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    .line 594
    invoke-interface {v0, v1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_0

    .line 596
    :cond_2
    return-void
.end method

.method private pollNextMarker()Lorg/mozilla/gecko/GeckoJavaSampler$Marker;
    .locals 1

    .line 599
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->mMarkers:Ljava/util/Queue;

    .line 600
    if-nez v0, :cond_0

    .line 602
    const/4 v0, 0x0

    return-object v0

    .line 606
    :cond_0
    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized start(ILjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Thread;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 548
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->mMarkers:Ljava/util/Queue;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 549
    monitor-exit p0

    return-void

    .line 551
    :cond_0
    :try_start_1
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->mMarkers:Ljava/util/Queue;

    .line 553
    new-instance p1, Ljava/util/HashSet;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(I)V

    .line 554
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Thread;

    .line 555
    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->getThreadId(Ljava/lang/Thread;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 556
    goto :goto_0

    .line 562
    :cond_1
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->mProfiledThreadIds:Ljava/util/Set;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 563
    monitor-exit p0

    return-void

    .line 547
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stop()V
    .locals 1

    monitor-enter p0

    .line 566
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->mMarkers:Ljava/util/Queue;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 567
    monitor-exit p0

    return-void

    .line 569
    :cond_0
    const/4 v0, 0x0

    :try_start_1
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->mMarkers:Ljava/util/Queue;

    .line 570
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$MarkerStorage;->mProfiledThreadIds:Ljava/util/Set;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 571
    monitor-exit p0

    return-void

    .line 565
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
