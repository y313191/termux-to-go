.class public interface abstract Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
.super Ljava/lang/Object;
.source "ISurfaceAllocator.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/gfx/ISurfaceAllocator$_Parcel;,
        Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;,
        Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "org.mozilla.gecko.gfx.ISurfaceAllocator"


# virtual methods
.method public abstract acquireSurface(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract releaseSurface(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
