.class Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;
.super Ljava/lang/Object;
.source "MagnifiableSurfaceView.java"

# interfaces
.implements Landroid/view/SurfaceHolder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/MagnifiableSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SurfaceHolderWrapper"
.end annotation


# instance fields
.field private final mHolder:Landroid/view/SurfaceHolder;

.field private final mSurface:Landroid/view/Surface;

.field final synthetic this$0:Lorg/mozilla/gecko/MagnifiableSurfaceView;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/MagnifiableSurfaceView;Landroid/view/SurfaceHolder;Landroid/view/Surface;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->this$0:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p2, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    .line 69
    iput-object p3, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mSurface:Landroid/view/Surface;

    .line 70
    return-void
.end method


# virtual methods
.method public addCallback(Landroid/view/SurfaceHolder$Callback;)V
    .locals 1

    .line 74
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, p1}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 75
    return-void
.end method

.method public getSurface()Landroid/view/Surface;
    .locals 1

    .line 135
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mSurface:Landroid/view/Surface;

    return-object v0
.end method

.method public getSurfaceFrame()Landroid/graphics/Rect;
    .locals 1

    .line 130
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method public isCreating()Z
    .locals 1

    .line 84
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->isCreating()Z

    move-result v0

    return v0
.end method

.method public lockCanvas()Landroid/graphics/Canvas;
    .locals 1

    .line 115
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    return-object v0
.end method

.method public lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;
    .locals 1

    .line 120
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, p1}, Landroid/view/SurfaceHolder;->lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;

    move-result-object p1

    return-object p1
.end method

.method public removeCallback(Landroid/view/SurfaceHolder$Callback;)V
    .locals 1

    .line 79
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, p1}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 80
    return-void
.end method

.method public setFixedSize(II)V
    .locals 1

    .line 95
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, p1, p2}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    .line 96
    return-void
.end method

.method public setFormat(I)V
    .locals 1

    .line 105
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, p1}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 106
    return-void
.end method

.method public setKeepScreenOn(Z)V
    .locals 1

    .line 110
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, p1}, Landroid/view/SurfaceHolder;->setKeepScreenOn(Z)V

    .line 111
    return-void
.end method

.method public setSizeFromLayout()V
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->setSizeFromLayout()V

    .line 101
    return-void
.end method

.method public setType(I)V
    .locals 1

    .line 90
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, p1}, Landroid/view/SurfaceHolder;->setType(I)V

    .line 91
    return-void
.end method

.method public unlockCanvasAndPost(Landroid/graphics/Canvas;)V
    .locals 1

    .line 125
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0, p1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 126
    return-void
.end method
