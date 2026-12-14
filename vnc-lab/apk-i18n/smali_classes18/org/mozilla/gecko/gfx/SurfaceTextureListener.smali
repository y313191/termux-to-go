.class final Lorg/mozilla/gecko/gfx/SurfaceTextureListener;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "SurfaceTextureListener.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# direct methods
.method private constructor <init>()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 14
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    return-void
.end method

.method private native nativeOnFrameAvailable()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        stubName = "OnFrameAvailable"
    .end annotation
.end method


# virtual methods
.method protected native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method protected finalize()V
    .locals 0

    .line 22
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/SurfaceTextureListener;->disposeNative()V

    .line 23
    return-void
.end method

.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 31
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/gfx/SurfaceTextureListener;->nativeOnFrameAvailable()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    goto :goto_0

    .line 32
    :catch_0
    move-exception p1

    .line 36
    :goto_0
    return-void
.end method
