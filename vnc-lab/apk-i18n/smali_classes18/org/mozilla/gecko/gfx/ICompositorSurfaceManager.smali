.class public interface abstract Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;
.super Ljava/lang/Object;
.source "ICompositorSurfaceManager.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$_Parcel;,
        Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$Stub;,
        Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "org.mozilla.gecko.gfx.ICompositorSurfaceManager"


# virtual methods
.method public abstract onSurfaceChanged(ILandroid/view/Surface;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
