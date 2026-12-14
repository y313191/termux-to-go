.class public final Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;
.super Ljava/lang/Object;
.source "CompositorSurfaceManager.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "CompSurfManager"


# instance fields
.field private mManager:Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;->mManager:Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;

    .line 18
    return-void
.end method


# virtual methods
.method public declared-synchronized onSurfaceChanged(ILandroid/view/Surface;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "nsresult"
    .end annotation

    monitor-enter p0

    .line 23
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;->mManager:Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;->onSurfaceChanged(ILandroid/view/Surface;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    monitor-exit p0

    return-void

    .line 22
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
