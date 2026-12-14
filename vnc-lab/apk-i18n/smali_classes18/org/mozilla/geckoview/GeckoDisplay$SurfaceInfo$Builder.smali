.class public Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
.super Ljava/lang/Object;
.source "GeckoDisplay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mHeight:I

.field private mLeft:I

.field private mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

.field private mSurface:Landroid/view/Surface;

.field private mSurfaceControl:Landroid/view/SurfaceControl;

.field private mTop:I

.field private mWidth:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmHeight(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mHeight:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLeft(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mLeft:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNewSurfaceProvider(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSurface(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Landroid/view/Surface;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mSurface:Landroid/view/Surface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSurfaceControl(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Landroid/view/SurfaceControl;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mSurfaceControl:Landroid/view/SurfaceControl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTop(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mTop:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWidth(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mWidth:I

    return p0
.end method

.method public constructor <init>(Landroid/view/Surface;)V
    .locals 0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mSurface:Landroid/view/Surface;

    .line 102
    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;
    .locals 2

    .line 174
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mLeft:I

    if-ltz v0, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mTop:I

    if-ltz v0, :cond_0

    .line 178
    new-instance v0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;-><init>(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo-IA;)V

    return-object v0

    .line 175
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Left and Top offsets can not be negative."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public newSurfaceProvider(Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
    .locals 0

    .line 135
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 136
    return-object p0
.end method

.method public offset(II)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
    .locals 0

    .line 148
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mLeft:I

    .line 149
    iput p2, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mTop:I

    .line 150
    return-object p0
.end method

.method public size(II)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
    .locals 0

    .line 162
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mWidth:I

    .line 163
    iput p2, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mHeight:I

    .line 164
    return-object p0
.end method

.method public surfaceControl(Landroid/view/SurfaceControl;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
    .locals 0

    .line 117
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 118
    return-object p0
.end method
