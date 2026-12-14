.class public final Lorg/mozilla/geckoview/OverscrollEdgeEffect;
.super Ljava/lang/Object;
.source "OverscrollEdgeEffect.java"


# static fields
.field static final AXIS_X:I = 0x0

.field static final AXIS_Y:I = 0x1

.field private static final BOTTOM:I = 0x1

.field private static final LEFT:I = 0x2

.field private static final RIGHT:I = 0x3

.field private static final TOP:I

.field private static sPaintField:Ljava/lang/reflect/Field;


# instance fields
.field private final mEdges:[Landroid/widget/EdgeEffect;

.field private mHeight:I

.field private mInvalidationCallback:Ljava/lang/Runnable;

.field private mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mWidth:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    const/4 v0, 0x4

    new-array v0, v0, [Landroid/widget/EdgeEffect;

    iput-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 43
    return-void
.end method

.method private static draw(Landroid/widget/EdgeEffect;Landroid/graphics/Canvas;FFF)Z
    .locals 1

    .line 238
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 239
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 240
    invoke-virtual {p1, p4}, Landroid/graphics/Canvas;->rotate(F)V

    .line 241
    invoke-virtual {p0, p1}, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z

    move-result p0

    .line 242
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 244
    return p0
.end method

.method private getEdgeForAxisAndSide(IF)Landroid/widget/EdgeEffect;
    .locals 2

    .line 133
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 134
    cmpg-float p1, p2, v0

    if-gez p1, :cond_0

    .line 135
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 p2, 0x0

    aget-object p1, p1, p2

    return-object p1

    .line 137
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    aget-object p1, p1, v1

    return-object p1

    .line 140
    :cond_1
    cmpg-float p1, p2, v0

    if-gez p1, :cond_2

    .line 141
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 p2, 0x2

    aget-object p1, p1, p2

    return-object p1

    .line 143
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 p2, 0x3

    aget-object p1, p1, p2

    return-object p1
.end method

.method private setBlendMode(Landroid/widget/EdgeEffect;)V
    .locals 2

    .line 49
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_1

    .line 52
    sget-object v0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->sPaintField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    .line 54
    :try_start_0
    const-class v0, Landroid/widget/EdgeEffect;

    const-string v1, "mPaint"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->sPaintField:Ljava/lang/reflect/Field;

    .line 55
    sget-object v0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->sPaintField:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    goto :goto_0

    .line 56
    :catch_0
    move-exception p1

    .line 58
    return-void

    .line 63
    :cond_0
    :goto_0
    :try_start_1
    sget-object v0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->sPaintField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Paint;

    .line 64
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    .line 65
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1

    .line 68
    goto :goto_1

    .line 66
    :catch_1
    move-exception p1

    .line 70
    :goto_1
    return-void

    .line 73
    :cond_1
    sget-object v0, Landroid/graphics/BlendMode;->SRC:Landroid/graphics/BlendMode;

    invoke-virtual {p1, v0}, Landroid/widget/EdgeEffect;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 74
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 199
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 201
    iget-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 202
    return-void

    .line 205
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 206
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 209
    nop

    .line 210
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v1

    if-nez v1, :cond_1

    .line 211
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    aget-object v1, v1, v2

    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-static {v1, p1, v3, v4, v5}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->draw(Landroid/widget/EdgeEffect;Landroid/graphics/Canvas;FFF)Z

    move-result v1

    or-int/2addr v2, v1

    .line 214
    :cond_1
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 v3, 0x1

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v1

    if-nez v1, :cond_2

    .line 215
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    aget-object v1, v1, v3

    iget v3, v0, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    const/high16 v5, 0x43340000    # 180.0f

    invoke-static {v1, p1, v3, v4, v5}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->draw(Landroid/widget/EdgeEffect;Landroid/graphics/Canvas;FFF)Z

    move-result v1

    or-int/2addr v2, v1

    .line 218
    :cond_2
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 v3, 0x2

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v1

    if-nez v1, :cond_3

    .line 219
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    aget-object v1, v1, v3

    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    const/high16 v5, 0x43870000    # 270.0f

    invoke-static {v1, p1, v3, v4, v5}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->draw(Landroid/widget/EdgeEffect;Landroid/graphics/Canvas;FFF)Z

    move-result v1

    or-int/2addr v2, v1

    .line 222
    :cond_3
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 v3, 0x3

    aget-object v1, v1, v3

    invoke-virtual {v1}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v1

    if-nez v1, :cond_4

    .line 223
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    aget-object v1, v1, v3

    iget v3, v0, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-static {v1, p1, v3, v0, v4}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->draw(Landroid/widget/EdgeEffect;Landroid/graphics/Canvas;FFF)Z

    move-result p1

    or-int/2addr v2, p1

    .line 227
    :cond_4
    if-eqz v2, :cond_5

    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    if-eqz p1, :cond_5

    .line 228
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 230
    :cond_5
    return-void
.end method

.method public getInvalidationCallback()Ljava/lang/Runnable;
    .locals 1

    .line 118
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 119
    iget-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    return-object v0
.end method

.method setDistance(FI)V
    .locals 1

    .line 181
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    .line 182
    return-void

    .line 185
    :cond_0
    float-to-int v0, p1

    int-to-float v0, v0

    invoke-direct {p0, p2, v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->getEdgeForAxisAndSide(IF)Landroid/widget/EdgeEffect;

    move-result-object v0

    .line 186
    if-nez p2, :cond_1

    iget p2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mWidth:I

    goto :goto_0

    :cond_1
    iget p2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mHeight:I

    :goto_0
    int-to-float p2, p2

    div-float/2addr p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/EdgeEffect;->onPull(F)V

    .line 188
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    .line 189
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 191
    :cond_2
    return-void
.end method

.method public setInvalidationCallback(Ljava/lang/Runnable;)V
    .locals 0

    .line 107
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 108
    iput-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    .line 109
    return-void
.end method

.method setSession(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 96
    return-void
.end method

.method setSize(II)V
    .locals 2

    .line 123
    iget-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {v0, p2, p1}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 124
    iget-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-virtual {v0, p2, p1}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 125
    iget-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0, p1, p2}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 126
    iget-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0, p1, p2}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 128
    iput p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mWidth:I

    .line 129
    iput p2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mHeight:I

    .line 130
    return-void
.end method

.method public setTheme(Landroid/content/Context;)V
    .locals 4

    .line 82
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 84
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 85
    new-instance v1, Landroid/widget/EdgeEffect;

    invoke-direct {v1, p1}, Landroid/widget/EdgeEffect;-><init>(Landroid/content/Context;)V

    .line 86
    iget v2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mWidth:I

    if-nez v2, :cond_0

    iget v2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mHeight:I

    if-eqz v2, :cond_1

    .line 87
    :cond_0
    iget v2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mWidth:I

    iget v3, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mHeight:I

    invoke-virtual {v1, v2, v3}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 89
    :cond_1
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setBlendMode(Landroid/widget/EdgeEffect;)V

    .line 90
    iget-object v2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    aput-object v1, v2, v0

    .line 84
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 92
    :cond_2
    return-void
.end method

.method setVelocity(FI)V
    .locals 1

    .line 149
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-nez v0, :cond_2

    .line 150
    const/4 p1, 0x1

    if-ne p2, p1, :cond_0

    .line 151
    iget-object p2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 v0, 0x0

    aget-object p2, p2, v0

    invoke-virtual {p2}, Landroid/widget/EdgeEffect;->onRelease()V

    .line 152
    iget-object p2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    aget-object p1, p2, p1

    invoke-virtual {p1}, Landroid/widget/EdgeEffect;->onRelease()V

    goto :goto_0

    .line 154
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 p2, 0x2

    aget-object p1, p1, p2

    invoke-virtual {p1}, Landroid/widget/EdgeEffect;->onRelease()V

    .line 155
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    const/4 p2, 0x3

    aget-object p1, p1, p2

    invoke-virtual {p1}, Landroid/widget/EdgeEffect;->onRelease()V

    .line 158
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 159
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 161
    :cond_1
    return-void

    .line 164
    :cond_2
    invoke-direct {p0, p2, p1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->getEdgeForAxisAndSide(IF)Landroid/widget/EdgeEffect;

    move-result-object p2

    .line 167
    invoke-virtual {p2}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v0

    if-nez v0, :cond_3

    .line 168
    invoke-virtual {p2}, Landroid/widget/EdgeEffect;->onRelease()V

    goto :goto_1

    .line 171
    :cond_3
    float-to-int p1, p1

    invoke-virtual {p2, p1}, Landroid/widget/EdgeEffect;->onAbsorb(I)V

    .line 174
    :goto_1
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    if-eqz p1, :cond_4

    .line 175
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 177
    :cond_4
    return-void
.end method
