.class Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;
.super Ljava/lang/Object;
.source "GeckoAppShell.java"

# interfaces
.implements Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoAppShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AndroidSScreenCompat"
.end annotation


# instance fields
.field private final mComponentCallbacks:Landroid/content/ComponentCallbacks;

.field private final mWindowContextMap:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/Integer;",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1317
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1318
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0}, Landroidx/collection/SimpleArrayMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->mWindowContextMap:Landroidx/collection/SimpleArrayMap;

    .line 1320
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat$1;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat$1;-><init>(Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;)V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->mComponentCallbacks:Landroid/content/ComponentCallbacks;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;-><init>()V

    return-void
.end method

.method private getDisplayMetrics(I)Landroid/util/DisplayMetrics;
    .locals 0

    .line 1362
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->getWindowContext(I)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    return-object p1
.end method

.method private declared-synchronized getWindowContext(I)Landroid/content/Context;
    .locals 4

    monitor-enter p0

    .line 1337
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->mWindowContextMap:Landroidx/collection/SimpleArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1338
    if-eqz v0, :cond_0

    .line 1339
    monitor-exit p0

    return-object v0

    .line 1343
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "display"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 1344
    invoke-virtual {v0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 1345
    if-nez v0, :cond_2

    .line 1346
    if-eqz p1, :cond_1

    .line 1347
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->getWindowContext(I)Landroid/content/Context;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 1350
    :cond_1
    :try_start_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "No default display found"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1353
    :cond_2
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 1354
    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0

    .line 1355
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->mComponentCallbacks:Landroid/content/ComponentCallbacks;

    invoke-virtual {v0, v1}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 1356
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->mWindowContextMap:Landroidx/collection/SimpleArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1358
    monitor-exit p0

    return-object v0

    .line 1336
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public getDensity(I)F
    .locals 0

    .line 1384
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->getDisplayMetrics(I)Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    return p1
.end method

.method public getDensityDpi(I)I
    .locals 0

    .line 1379
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->getDisplayMetrics(I)Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    return p1
.end method

.method public getDisplay(I)Landroid/view/Display;
    .locals 1

    .line 1389
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->getWindowContext(I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1390
    if-eqz v0, :cond_0

    .line 1391
    return-object v0

    .line 1393
    :cond_0
    if-eqz p1, :cond_1

    .line 1394
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->getWindowContext(I)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p1

    return-object p1

    .line 1397
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "No default display found"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getRotation(I)I
    .locals 0

    .line 1374
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    return p1
.end method

.method public getScreenSize(I)Landroid/graphics/Rect;
    .locals 1

    .line 1367
    nop

    .line 1368
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->getWindowContext(I)Landroid/content/Context;

    move-result-object p1

    const-class v0, Landroid/view/WindowManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 1369
    invoke-interface {p1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized onDisplayRemoved(I)V
    .locals 1

    monitor-enter p0

    .line 1402
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->mWindowContextMap:Landroidx/collection/SimpleArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    .line 1403
    if-eqz p1, :cond_0

    .line 1404
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;->mComponentCallbacks:Landroid/content/ComponentCallbacks;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1406
    :cond_0
    monitor-exit p0

    return-void

    .line 1401
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
