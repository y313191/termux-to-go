.class final Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;
.super Ljava/lang/Object;
.source "SurfaceHolderFrameWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/common/video/SurfaceHolderFrameWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "InternalImage"
.end annotation


# instance fields
.field final image:Landroid/media/Image;

.field final imageWriter:Landroid/media/ImageWriter;

.field final needsCopy:Z


# direct methods
.method constructor <init>(Landroid/media/Image;Landroid/media/ImageWriter;Z)V
    .locals 0
    .param p1, "image"    # Landroid/media/Image;
    .param p2, "imageWriter"    # Landroid/media/ImageWriter;
    .param p3, "needsCopy"    # Z

    .line 578
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 579
    iput-object p1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;->image:Landroid/media/Image;

    .line 580
    iput-object p2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;->imageWriter:Landroid/media/ImageWriter;

    .line 581
    iput-boolean p3, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;->needsCopy:Z

    .line 582
    return-void
.end method
