.class public Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;
.super Ljava/lang/Object;
.source "GeckoDisplay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoDisplay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SurfaceInfo"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
    }
.end annotation


# instance fields
.field final mHeight:I

.field final mLeft:I

.field final mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

.field final mSurface:Landroid/view/Surface;

.field final mSurfaceControl:Landroid/view/SurfaceControl;

.field final mTop:I

.field final mWidth:I


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)V
    .locals 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->-$$Nest$fgetmSurface(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurface:Landroid/view/Surface;

    .line 77
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->-$$Nest$fgetmSurfaceControl(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Landroid/view/SurfaceControl;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 78
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->-$$Nest$fgetmNewSurfaceProvider(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 79
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->-$$Nest$fgetmLeft(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mLeft:I

    .line 80
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->-$$Nest$fgetmTop(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mTop:I

    .line 81
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->-$$Nest$fgetmWidth(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mWidth:I

    .line 82
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->-$$Nest$fgetmHeight(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mHeight:I

    .line 83
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;-><init>(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)V

    return-void
.end method
