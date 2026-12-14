.class interface abstract Lorg/mozilla/gecko/process/ServiceAllocator$ContentAllocationPolicy;
.super Ljava/lang/Object;
.source "ServiceAllocator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/ServiceAllocator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "ContentAllocationPolicy"
.end annotation


# virtual methods
.method public abstract allocate()Ljava/lang/String;
.end method

.method public abstract getBindServiceDelegate(Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;)Lorg/mozilla/gecko/process/ServiceAllocator$BindServiceDelegate;
.end method

.method public abstract release(Ljava/lang/String;)V
.end method
