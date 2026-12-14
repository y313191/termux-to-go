.class final Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;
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
    name = "DefaultContentPolicy"
.end annotation


# instance fields
.field private final mAllocator:Ljava/util/BitSet;

.field private final mMaxNumSvcs:I

.field private final mRandom:Ljava/security/SecureRandom;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 452
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 453
    invoke-static {}, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->getContentServiceCount()I

    move-result v0

    iput v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->mMaxNumSvcs:I

    .line 454
    new-instance v0, Ljava/util/BitSet;

    iget v1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->mMaxNumSvcs:I

    invoke-direct {v0, v1}, Ljava/util/BitSet;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->mAllocator:Ljava/util/BitSet;

    .line 455
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->mRandom:Ljava/security/SecureRandom;

    .line 456
    return-void
.end method

.method private static getContentServiceCount()I
    .locals 2

    .line 501
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 500
    invoke-static {v0, v1}, Lorg/mozilla/gecko/process/ServiceUtils;->getServiceCount(Landroid/content/Context;Lorg/mozilla/gecko/process/GeckoProcessType;)I

    move-result v0

    return v0
.end method


# virtual methods
.method public allocate()Ljava/lang/String;
    .locals 4

    .line 465
    iget v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->mMaxNumSvcs:I

    new-array v0, v0, [I

    .line 466
    nop

    .line 467
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget v3, p0, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->mMaxNumSvcs:I

    if-ge v1, v3, :cond_1

    .line 468
    iget-object v3, p0, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->mAllocator:Ljava/util/BitSet;

    invoke-virtual {v3, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 469
    aput v1, v0, v2

    .line 470
    add-int/lit8 v2, v2, 0x1

    .line 467
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 474
    :cond_1
    if-eqz v2, :cond_2

    .line 478
    iget-object v1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->mRandom:Ljava/security/SecureRandom;

    invoke-virtual {v1, v2}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v1

    aget v0, v0, v1

    .line 479
    iget-object v1, p0, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->mAllocator:Ljava/util/BitSet;

    invoke-virtual {v1, v0}, Ljava/util/BitSet;->set(I)V

    .line 480
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 475
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "No more content services available"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getBindServiceDelegate(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;
    .locals 2

    .line 460
    new-instance v0, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$DefaultBindDelegate;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$DefaultBindDelegate;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo$DefaultBindDelegate-IA;)V

    return-object v0
.end method

.method public release(Ljava/lang/String;)V
    .locals 3

    .line 485
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 486
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->mAllocator:Ljava/util/BitSet;

    invoke-virtual {v0, p1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 490
    iget-object v0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$DefaultContentPolicy;->mAllocator:Ljava/util/BitSet;

    invoke-virtual {v0, p1}, Ljava/util/BitSet;->clear(I)V

    .line 491
    return-void

    .line 487
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Releasing an unallocated id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
