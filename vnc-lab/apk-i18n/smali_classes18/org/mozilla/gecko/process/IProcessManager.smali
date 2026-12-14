.class public interface abstract Lorg/mozilla/gecko/process/IProcessManager;
.super Ljava/lang/Object;
.source "IProcessManager.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/IProcessManager$Stub;,
        Lorg/mozilla/gecko/process/IProcessManager$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "org.mozilla.gecko.process.IProcessManager"


# virtual methods
.method public abstract getEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getSurfaceAllocator(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
