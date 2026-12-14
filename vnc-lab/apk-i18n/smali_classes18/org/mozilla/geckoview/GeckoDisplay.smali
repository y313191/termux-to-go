.class public Lorg/mozilla/geckoview/GeckoDisplay;
.super Ljava/lang/Object;
.source "GeckoDisplay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;,
        Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;,
        Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;
    }
.end annotation


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method protected constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 37
    return-void
.end method

.method private static getKeyboardHeight(Landroidx/core/view/WindowInsetsCompat;)I
    .locals 2

    .line 681
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_2

    .line 682
    invoke-virtual {p0}, Landroidx/core/view/WindowInsetsCompat;->toWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    .line 683
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 684
    return v0

    .line 688
    :cond_0
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Insets;->bottom:I

    .line 689
    if-nez v1, :cond_1

    .line 690
    return v0

    .line 692
    :cond_1
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v1, p0

    return v1

    .line 695
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_3

    .line 696
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroidx/core/graphics/Insets;->bottom:I

    return p0

    .line 699
    :cond_3
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoDisplay;->getSystemWindowInsetsBottom(Landroidx/core/view/WindowInsetsCompat;)I

    move-result p0

    return p0
.end method

.method private static getSystemWindowInsetsBottom(Landroidx/core/view/WindowInsetsCompat;)I
    .locals 0

    .line 704
    invoke-virtual {p0}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsets()Landroidx/core/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroidx/core/graphics/Insets;->bottom:I

    return p0
.end method


# virtual methods
.method public captureFullPage()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 338
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoDisplay;->screenshot()Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->captureFullPage()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public capturePixels()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 324
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoDisplay;->screenshot()Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->capture()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public safeAreaInsetsChanged(IIII)V
    .locals 1

    .line 249
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 251
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 252
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession;->onSafeAreaInsetsChanged(IIII)V

    .line 254
    :cond_0
    return-void
.end method

.method public screenOriginChanged(II)V
    .locals 1

    .line 231
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 233
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 234
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->onScreenOriginChanged(II)V

    .line 236
    :cond_0
    return-void
.end method

.method public screenshot()Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 2

    .line 677
    new-instance v0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    return-object v0
.end method

.method public setDynamicToolbarMaxHeight(I)V
    .locals 1

    .line 267
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 269
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 270
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setDynamicToolbarMaxHeight(I)V

    .line 272
    :cond_0
    return-void
.end method

.method public setVerticalClipping(I)V
    .locals 1

    .line 285
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 287
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 288
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFixedBottomOffset(I)V

    .line 290
    :cond_0
    return-void
.end method

.method public shouldPinOnScreen()Z
    .locals 1

    .line 304
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 305
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->shouldPinOnScreen()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public surfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V
    .locals 1

    .line 197
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 199
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 200
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 202
    :cond_0
    return-void
.end method

.method public surfaceDestroyed()V
    .locals 1

    .line 213
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 215
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 216
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceDestroyed()V

    .line 218
    :cond_0
    return-void
.end method

.method public windowInsetsChanged(Landroidx/core/view/WindowInsetsCompat;)V
    .locals 1

    .line 714
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 716
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay;->getKeyboardHeight(Landroidx/core/view/WindowInsetsCompat;)I

    move-result p1

    .line 718
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 719
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->onKeyboardHeight(I)V

    .line 721
    :cond_0
    return-void
.end method
