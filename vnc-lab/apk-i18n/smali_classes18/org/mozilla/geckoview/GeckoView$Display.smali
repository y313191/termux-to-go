.class Lorg/mozilla/geckoview/GeckoView$Display;
.super Ljava/lang/Object;
.source "GeckoView.java"

# interfaces
.implements Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;
.implements Landroidx/core/view/OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Display"
.end annotation


# instance fields
.field private mClippingHeight:I

.field private mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

.field private mDynamicToolbarMaxHeight:I

.field private final mOrigin:[I

.field private mValid:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 117
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    const/4 p1, 0x2

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mOrigin:[I

    .line 117
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView$Display-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView$Display;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    return-void
.end method


# virtual methods
.method public acquire(Lorg/mozilla/geckoview/GeckoDisplay;)V
    .locals 3

    .line 128
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 130
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mValid:Z

    if-nez p1, :cond_0

    .line 131
    return-void

    .line 134
    :cond_0
    iget p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mClippingHeight:I

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView$Display;->setVerticalClipping(I)V

    .line 137
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView$Display;->onGlobalLayout()V

    .line 138
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 139
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object p1

    .line 141
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    new-instance v1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    .line 142
    invoke-virtual {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;-><init>(Landroid/view/Surface;)V

    .line 143
    invoke-virtual {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->surfaceControl(Landroid/view/SurfaceControl;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 144
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->newSurfaceProvider(Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object v1

    .line 145
    invoke-virtual {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getHeight()I

    move-result p1

    invoke-virtual {v1, v2, p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->size(II)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object p1

    .line 146
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->build()Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    move-result-object p1

    .line 141
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoDisplay;->surfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 147
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    iget v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDynamicToolbarMaxHeight:I

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoDisplay;->setDynamicToolbarMaxHeight(I)V

    .line 148
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->maybeSetActive(Z)V

    .line 150
    :cond_1
    return-void
.end method

.method captureFullPage()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 287
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-nez v0, :cond_0

    .line 288
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Display must be created before pixels can be captured"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 292
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay;->captureFullPage()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method capturePixels()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 269
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-nez v0, :cond_0

    .line 270
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Display must be created before pixels can be captured"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 274
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay;->capturePixels()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    .line 227
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-eqz p1, :cond_0

    .line 228
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoDisplay;->windowInsetsChanged(Landroidx/core/view/WindowInsetsCompat;)V

    .line 230
    :cond_0
    return-object p2
.end method

.method public onGlobalLayout()V
    .locals 5

    .line 196
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-nez v0, :cond_0

    .line 197
    return-void

    .line 199
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 200
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mOrigin:[I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 201
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mOrigin:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mOrigin:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoDisplay;->screenOriginChanged(II)V

    .line 203
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 204
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object v0

    .line 205
    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    .line 206
    nop

    .line 208
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    or-int/2addr v1, v2

    .line 207
    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 209
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v4, v0, Landroid/graphics/Insets;->bottom:I

    iget v0, v0, Landroid/graphics/Insets;->left:I

    invoke-virtual {v1, v2, v3, v4, v0}, Lorg/mozilla/geckoview/GeckoDisplay;->safeAreaInsetsChanged(IIII)V

    goto :goto_0

    .line 210
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    .line 211
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object v0

    .line 212
    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v0

    .line 213
    if-eqz v0, :cond_3

    .line 214
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 215
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v2

    .line 216
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v3

    .line 217
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v4

    .line 218
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v0

    .line 214
    invoke-virtual {v1, v2, v3, v4, v0}, Lorg/mozilla/geckoview/GeckoDisplay;->safeAreaInsetsChanged(IIII)V

    goto :goto_1

    .line 210
    :cond_2
    :goto_0
    nop

    .line 222
    :cond_3
    :goto_1
    return-void
.end method

.method public onSurfaceChanged(Landroid/view/Surface;Landroid/view/SurfaceControl;II)V
    .locals 3

    .line 171
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 172
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    new-instance v2, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    invoke-direct {v2, p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;-><init>(Landroid/view/Surface;)V

    .line 174
    invoke-virtual {v2, p2}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->surfaceControl(Landroid/view/SurfaceControl;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object p1

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 175
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->newSurfaceProvider(Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object p1

    .line 176
    invoke-virtual {p1, p3, p4}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->size(II)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;

    move-result-object p1

    .line 177
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->build()Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    move-result-object p1

    .line 172
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoDisplay;->surfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 178
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    iget p2, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDynamicToolbarMaxHeight:I

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoDisplay;->setDynamicToolbarMaxHeight(I)V

    .line 179
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mValid:Z

    if-nez p1, :cond_0

    .line 180
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/GeckoView;->maybeSetActive(Z)V

    .line 183
    :cond_0
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mValid:Z

    .line 184
    return-void
.end method

.method public onSurfaceDestroyed()V
    .locals 2

    .line 188
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay;->surfaceDestroyed()V

    .line 190
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->maybeSetActive(Z)V

    .line 192
    :cond_0
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mValid:Z

    .line 193
    return-void
.end method

.method public release()Lorg/mozilla/geckoview/GeckoDisplay;
    .locals 2

    .line 153
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mValid:Z

    if-eqz v0, :cond_1

    .line 154
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-eqz v0, :cond_0

    .line 155
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay;->surfaceDestroyed()V

    .line 157
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->this$0:Lorg/mozilla/geckoview/GeckoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->maybeSetActive(Z)V

    .line 160
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 161
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 162
    return-object v0
.end method

.method public setDynamicToolbarMaxHeight(I)V
    .locals 1

    .line 246
    iput p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDynamicToolbarMaxHeight:I

    .line 253
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView$Display;->setVerticalClipping(I)V

    .line 255
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-eqz v0, :cond_0

    .line 256
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoDisplay;->setDynamicToolbarMaxHeight(I)V

    .line 258
    :cond_0
    return-void
.end method

.method public setVerticalClipping(I)V
    .locals 1

    .line 238
    iput p1, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mClippingHeight:I

    .line 240
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-eqz v0, :cond_0

    .line 241
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoDisplay;->setVerticalClipping(I)V

    .line 243
    :cond_0
    return-void
.end method

.method public shouldPinOnScreen()Z
    .locals 1

    .line 234
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$Display;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay;->shouldPinOnScreen()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
