.class public final Lorg/mozilla/gecko/util/HardwareUtils;
.super Ljava/lang/Object;
.source "HardwareUtils.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoHardwareUtils"

.field private static volatile sInited:Z

.field private static volatile sIsLargeTablet:Z

.field private static volatile sIsSmallTablet:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .locals 3

    const-class v0, Lorg/mozilla/gecko/util/HardwareUtils;

    monitor-enter v0

    .line 22
    :try_start_0
    sget-boolean v1, Lorg/mozilla/gecko/util/HardwareUtils;->sInited:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 23
    monitor-exit v0

    return-void

    .line 27
    :cond_0
    nop

    .line 28
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 p0, p0, 0xf

    .line 30
    const/4 v1, 0x4

    const/4 v2, 0x1

    if-ne p0, v1, :cond_1

    .line 31
    sput-boolean v2, Lorg/mozilla/gecko/util/HardwareUtils;->sIsLargeTablet:Z

    goto :goto_0

    .line 32
    :cond_1
    const/4 v1, 0x3

    if-ne p0, v1, :cond_2

    .line 33
    sput-boolean v2, Lorg/mozilla/gecko/util/HardwareUtils;->sIsSmallTablet:Z

    .line 36
    :cond_2
    :goto_0
    sput-boolean v2, Lorg/mozilla/gecko/util/HardwareUtils;->sInited:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 37
    monitor-exit v0

    return-void

    .line 21
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static isTablet(Landroid/content/Context;)Z
    .locals 1

    .line 40
    sget-boolean v0, Lorg/mozilla/gecko/util/HardwareUtils;->sInited:Z

    if-nez v0, :cond_0

    .line 41
    invoke-static {p0}, Lorg/mozilla/gecko/util/HardwareUtils;->init(Landroid/content/Context;)V

    .line 43
    :cond_0
    sget-boolean p0, Lorg/mozilla/gecko/util/HardwareUtils;->sIsLargeTablet:Z

    if-nez p0, :cond_2

    sget-boolean p0, Lorg/mozilla/gecko/util/HardwareUtils;->sIsSmallTablet:Z

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
