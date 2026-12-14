.class final Lorg/mozilla/gecko/process/ServiceAllocator$IsolatedContentPolicy;
.super Ljava/lang/Object;
.source "ServiceAllocator.java"

# interfaces
.implements Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/ServiceAllocator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "IsolatedContentPolicy"
.end annotation


# instance fields
.field private final mRunningServiceIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 513
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 514
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$IsolatedContentPolicy;->mRunningServiceIds:Ljava/util/Set;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator$IsolatedContentPolicy-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/ServiceAllocator$IsolatedContentPolicy;-><init>()V

    return-void
.end method


# virtual methods
.method public allocate()Ljava/lang/String;
    .locals 3

    .line 528
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$IsolatedContentPolicy;->mRunningServiceIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/16 v1, 0x28

    if-ge v0, v1, :cond_0

    .line 532
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 533
    const-string v1, "\\-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 534
    iget-object v1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$IsolatedContentPolicy;->mRunningServiceIds:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 535
    return-object v0

    .line 529
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "No more content services available"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getBindServiceDelegate(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;
    .locals 2

    .line 518
    new-instance v0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedBindDelegate;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedBindDelegate;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$IsolatedBindDelegate-IA;)V

    return-object v0
.end method

.method public release(Ljava/lang/String;)V
    .locals 1

    .line 541
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$IsolatedContentPolicy;->mRunningServiceIds:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 544
    return-void

    .line 542
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Releasing an unallocated id"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
