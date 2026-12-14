.class public interface abstract Lorg/mozilla/gecko/process/IChildProcess;
.super Ljava/lang/Object;
.source "IChildProcess.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/IChildProcess$_Parcel;,
        Lorg/mozilla/gecko/process/IChildProcess$Stub;,
        Lorg/mozilla/gecko/process/IChildProcess$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "org.mozilla.gecko.process.IChildProcess"

.field public static final STARTED_BUSY:I = 0x2

.field public static final STARTED_FAIL:I = 0x1

.field public static final STARTED_OK:I


# virtual methods
.method public abstract crash()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getPid()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getSurfaceAllocator(ILandroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract start(Lorg/mozilla/gecko/process/IProcessManager;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;[Landroid/os/ParcelFileDescriptor;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
