.class public Lorg/mozilla/gecko/process/MemoryController;
.super Ljava/lang/Object;
.source "MemoryController.java"

# interfaces
.implements Landroid/content/ComponentCallbacks2;


# static fields
.field private static final CRITICAL:I = 0x2

.field private static final LOGTAG:Ljava/lang/String; = "MemoryController"

.field private static final LOW:I = 0x0

.field private static final LOW_MEMORY_ONGOING_RESET_TIME_MS:J = 0x2710L

.field private static final MODERATE:I = 0x1


# instance fields
.field private mLastLowMemoryNotificationTime:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/gecko/process/MemoryController;->mLastLowMemoryNotificationTime:J

    return-void
.end method

.method private memoryLevelFromTrim(I)I
    .locals 1

    .line 26
    const/16 v0, 0x50

    if-ge p1, v0, :cond_2

    const/16 v0, 0xf

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 29
    :cond_0
    const/16 v0, 0x28

    if-lt p1, v0, :cond_1

    .line 30
    const/4 p1, 0x1

    return p1

    .line 32
    :cond_1
    const/4 p1, 0x0

    return p1

    .line 28
    :cond_2
    :goto_0
    const/4 p1, 0x2

    return p1
.end method

.method private onMemoryNotification(I)V
    .locals 6

    .line 50
    if-nez p1, :cond_0

    .line 52
    return-void

    .line 59
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 60
    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    iget-wide v2, p0, Lorg/mozilla/gecko/process/MemoryController;->mLastLowMemoryNotificationTime:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    cmp-long p1, v2, v4

    if-ltz p1, :cond_1

    goto :goto_0

    .line 71
    :cond_1
    const-string p1, "low-memory-ongoing"

    goto :goto_1

    .line 64
    :cond_2
    :goto_0
    nop

    .line 65
    iput-wide v0, p0, Lorg/mozilla/gecko/process/MemoryController;->mLastLowMemoryNotificationTime:J

    const-string p1, "low-memory"

    .line 74
    :goto_1
    const-string v0, "memory-pressure"

    invoke-static {v0, p1}, Lorg/mozilla/gecko/GeckoAppShell;->notifyObservers(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 41
    return-void
.end method

.method public onLowMemory()V
    .locals 2

    .line 45
    const-string v0, "MemoryController"

    const-string v1, "onLowMemory"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/process/MemoryController;->onMemoryNotification(I)V

    .line 47
    return-void
.end method

.method public onTrimMemory(I)V
    .locals 2

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onTrimMemory("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MemoryController"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/MemoryController;->memoryLevelFromTrim(I)I

    move-result p1

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/MemoryController;->onMemoryNotification(I)V

    .line 38
    return-void
.end method
