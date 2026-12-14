.class Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;
.super Ljava/lang/Object;
.source "SurfaceViewWrapper.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/SurfaceViewWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ListenerWrapper"
.end annotation


# instance fields
.field private mHeight:I

.field private mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

.field private mSurface:Landroid/view/Surface;

.field private mWidth:I

.field final synthetic this$0:Lorg/mozilla/gecko/SurfaceViewWrapper;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHeight(Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mHeight:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSurface(Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;)Landroid/view/Surface;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mSurface:Landroid/view/Surface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWidth(Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mWidth:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmListener(Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;)V
    .locals 0

    iput-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/SurfaceViewWrapper;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 119
    iput-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->this$0:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/SurfaceViewWrapper;Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;-><init>(Lorg/mozilla/gecko/SurfaceViewWrapper;)V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 2

    .line 138
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mSurface:Landroid/view/Surface;

    .line 139
    iput p2, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mWidth:I

    .line 140
    iput p3, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mHeight:I

    .line 141
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    if-eqz p1, :cond_0

    .line 142
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mSurface:Landroid/view/Surface;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1, p2, p3}, Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;->onSurfaceChanged(Landroid/view/Surface;Landroid/view/SurfaceControl;II)V

    .line 144
    :cond_0
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 158
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    if-eqz p1, :cond_0

    .line 159
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    invoke-interface {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;->onSurfaceDestroyed()V

    .line 161
    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mSurface:Landroid/view/Surface;

    .line 162
    const/4 p1, 0x0

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 2

    .line 149
    iput p2, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mWidth:I

    .line 150
    iput p3, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mHeight:I

    .line 151
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    if-eqz p1, :cond_0

    .line 152
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    iget-object p2, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mSurface:Landroid/view/Surface;

    iget p3, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mWidth:I

    iget v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mHeight:I

    const/4 v1, 0x0

    invoke-interface {p1, p2, v1, p3, v0}, Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;->onSurfaceChanged(Landroid/view/Surface;Landroid/view/SurfaceControl;II)V

    .line 154
    :cond_0
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 4

    .line 167
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mSurface:Landroid/view/Surface;

    .line 168
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    if-eqz p1, :cond_0

    .line 169
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mSurface:Landroid/view/Surface;

    iget v1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mWidth:I

    iget v2, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mHeight:I

    const/4 v3, 0x0

    invoke-interface {p1, v0, v3, v1, v2}, Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;->onSurfaceChanged(Landroid/view/Surface;Landroid/view/SurfaceControl;II)V

    .line 171
    :cond_0
    return-void
.end method

.method public reset()V
    .locals 1

    .line 129
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mWidth:I

    .line 130
    iput v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mHeight:I

    .line 131
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mSurface:Landroid/view/Surface;

    .line 132
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 1

    .line 180
    iget-object p2, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    if-eqz p2, :cond_0

    .line 181
    iget-object p2, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    iget-object v0, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->this$0:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    invoke-interface {p2, p1, v0, p3, p4}, Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;->onSurfaceChanged(Landroid/view/Surface;Landroid/view/SurfaceControl;II)V

    .line 183
    :cond_0
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 175
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 187
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    if-eqz p1, :cond_0

    .line 188
    iget-object p1, p0, Lorg/mozilla/gecko/SurfaceViewWrapper$ListenerWrapper;->mListener:Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;

    invoke-interface {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;->onSurfaceDestroyed()V

    .line 190
    :cond_0
    return-void
.end method
