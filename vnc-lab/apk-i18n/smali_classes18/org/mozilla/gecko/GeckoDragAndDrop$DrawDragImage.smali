.class Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;
.super Landroid/view/View$DragShadowBuilder;
.source "GeckoDragAndDrop.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoDragAndDrop;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DrawDragImage"
.end annotation


# instance fields
.field private final mBitmap:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Landroid/view/View$DragShadowBuilder;-><init>()V

    .line 40
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-lez v0, :cond_0

    .line 41
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    .line 42
    return-void

    .line 44
    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    .line 45
    return-void
.end method


# virtual methods
.method public onDrawShadow(Landroid/graphics/Canvas;)V
    .locals 3

    .line 68
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 69
    invoke-super {p0, p1}, Landroid/view/View$DragShadowBuilder;->onDrawShadow(Landroid/graphics/Canvas;)V

    .line 70
    return-void

    .line 72
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 73
    return-void
.end method

.method public onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_4

    .line 50
    invoke-super {p0, p1, p2}, Landroid/view/View$DragShadowBuilder;->onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V

    .line 51
    iget v0, p1, Landroid/graphics/Point;->x:I

    if-lez v0, :cond_0

    iget v0, p1, Landroid/graphics/Point;->y:I

    if-gtz v0, :cond_1

    .line 54
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Point;->set(II)V

    .line 56
    :cond_1
    iget p1, p2, Landroid/graphics/Point;->x:I

    if-ltz p1, :cond_2

    iget p1, p2, Landroid/graphics/Point;->y:I

    if-gez p1, :cond_3

    .line 59
    :cond_2
    const/4 p1, 0x0

    invoke-virtual {p2, p1, p1}, Landroid/graphics/Point;->set(II)V

    .line 61
    :cond_3
    return-void

    .line 63
    :cond_4
    iget-object p2, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoDragAndDrop$DrawDragImage;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Point;->set(II)V

    .line 64
    return-void
.end method
