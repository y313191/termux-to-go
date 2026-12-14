.class Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;
.super Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NonContentConnection"
.end annotation


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;I)V
    .locals 1

    .line 368
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-direct {p0, p1, p2, v0, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V

    .line 369
    invoke-static {p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 372
    return-void

    .line 370
    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    const-string p2, "Attempt to create a NonContentConnection as CONTENT"

    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method


# virtual methods
.method protected onAppBackground()V
    .locals 1

    .line 379
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->IDLE:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;->setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Z

    .line 380
    return-void
.end method

.method protected onAppForeground()V
    .locals 1

    .line 375
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;->setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Z

    .line 376
    return-void
.end method
