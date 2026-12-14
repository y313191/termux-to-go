.class public Lorg/mozilla/gecko/SurfaceViewWrapper;
.super Ljava/lang/Object;
.source "SurfaceViewWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;,
        Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "SurfaceViewWrapper"


# instance fields
.field private mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

.field mSurfaceView:Landroid/view/SurfaceView;

.field mTextureView:Landroid/view/TextureView;

.field private mView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;-><init>(Lorg/mozilla/gecko/SurfaceViewWrapper;Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper-IA;)V

    iput-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    .line 34
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->initSurfaceView(Landroid/content/Context;)V

    .line 35
    return-void
.end method

.method private initSurfaceView(Landroid/content/Context;)V
    .locals 1

    .line 38
    new-instance v0, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/MagnifiableSurfaceView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    .line 39
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/SurfaceView;->setBackgroundColor(I)V

    .line 40
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    const/4 v0, -0x2

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 41
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    iput-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mView:Landroid/view/View;

    .line 42
    return-void
.end method


# virtual methods
.method public getHeight()I
    .locals 1

    .line 85
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    .line 86
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    return v0

    .line 88
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    invoke-static {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->-$$Nest$fgetmHeight(Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;)I

    move-result v0

    return v0
.end method

.method public getSurface()Landroid/view/Surface;
    .locals 1

    .line 104
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v0

    return-object v0

    .line 108
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    invoke-static {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->-$$Nest$fgetmSurface(Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;)Landroid/view/Surface;

    move-result-object v0

    return-object v0
.end method

.method public getSurfaceControl()Landroid/view/SurfaceControl;
    .locals 2

    .line 96
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    .line 97
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    return-object v0

    .line 100
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 112
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mView:Landroid/view/View;

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .line 78
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->right:I

    return v0

    .line 81
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    invoke-static {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->-$$Nest$fgetmWidth(Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;)I

    move-result v0

    return v0
.end method

.method public setBackgroundColor(I)V
    .locals 1

    .line 65
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    .line 66
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0, p1}, Landroid/view/SurfaceView;->setBackgroundColor(I)V

    goto :goto_0

    .line 68
    :cond_0
    const-string p1, "SurfaceViewWrapper"

    const-string v0, "TextureView doesn\'t support background color."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    :goto_0
    return-void
.end method

.method public setListener(Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->-$$Nest$fputmListener(Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;)V

    .line 74
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 75
    return-void
.end method

.method public useSurfaceView(Landroid/content/Context;)V
    .locals 2

    .line 45
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mTextureView:Landroid/view/TextureView;

    if-eqz v0, :cond_0

    .line 46
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    iget-object v1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z

    .line 47
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mTextureView:Landroid/view/TextureView;

    .line 49
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->reset()V

    .line 50
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->initSurfaceView(Landroid/content/Context;)V

    .line 51
    return-void
.end method

.method public useTextureView(Landroid/content/Context;)V
    .locals 2

    .line 54
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    iget-object v1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    .line 56
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mSurfaceView:Landroid/view/SurfaceView;

    .line 58
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->reset()V

    .line 59
    new-instance v0, Landroid/view/TextureView;

    invoke-direct {v0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mTextureView:Landroid/view/TextureView;

    .line 60
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mTextureView:Landroid/view/TextureView;

    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mListenerWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 61
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mTextureView:Landroid/view/TextureView;

    iput-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper;->mView:Landroid/view/View;

    .line 62
    return-void
.end method
