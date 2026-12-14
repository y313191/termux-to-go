.class Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;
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
    name = "JellyBeanMR1ScreenCompat"
.end annotation


# instance fields
.field private mDensity:Ljava/lang/Float;

.field private mDensityDpi:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1260
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->mDensityDpi:I

    .line 1261
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->mDensity:Ljava/lang/Float;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;-><init>()V

    return-void
.end method

.method private static getDisplayMetrics()Landroid/util/DisplayMetrics;
    .locals 1

    .line 1264
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getDensity(I)F
    .locals 0

    .line 1291
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->mDensity:Ljava/lang/Float;

    if-nez p1, :cond_0

    .line 1292
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->mDensity:Ljava/lang/Float;

    .line 1294
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->mDensity:Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1
.end method

.method public getDensityDpi(I)I
    .locals 0

    .line 1283
    iget p1, p0, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->mDensityDpi:I

    if-nez p1, :cond_0

    .line 1284
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    iput p1, p0, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->mDensityDpi:I

    .line 1286
    :cond_0
    iget p1, p0, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->mDensityDpi:I

    return p1
.end method

.method public getDisplay(I)Landroid/view/Display;
    .locals 2

    .line 1300
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "display"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 1301
    invoke-virtual {v0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 1302
    if-eqz v0, :cond_0

    .line 1303
    return-object v0

    .line 1305
    :cond_0
    if-eqz p1, :cond_1

    .line 1306
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    return-object p1

    .line 1309
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "No default display found"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getRotation(I)I
    .locals 0

    .line 1278
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    return p1
.end method

.method public getScreenSize(I)Landroid/graphics/Rect;
    .locals 3

    .line 1270
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    .line 1271
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 1272
    invoke-virtual {p1, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 1273
    new-instance p1, Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    const/4 v2, 0x0

    invoke-direct {p1, v2, v2, v1, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p1
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    .line 1313
    return-void
.end method
