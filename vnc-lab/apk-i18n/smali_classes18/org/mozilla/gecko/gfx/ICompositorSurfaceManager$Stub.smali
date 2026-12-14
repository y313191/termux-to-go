.class public abstract Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$Stub;
.super Landroid/os/Binder;
.source "ICompositorSurfaceManager.java"

# interfaces
.implements Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onSurfaceChanged:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 30
    const-string v0, "org.mozilla.gecko.gfx.ICompositorSurfaceManager"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 31
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;
    .locals 2

    .line 38
    if-nez p0, :cond_0

    .line 39
    const/4 p0, 0x0

    return-object p0

    .line 41
    :cond_0
    const-string v0, "org.mozilla.gecko.gfx.ICompositorSurfaceManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 42
    if-eqz v0, :cond_1

    instance-of v1, v0, Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;

    if-eqz v1, :cond_1

    .line 43
    check-cast v0, Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;

    return-object v0

    .line 45
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 49
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 53
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const v1, 0xffffff

    if-gt p1, v1, :cond_0

    .line 54
    const-string v1, "org.mozilla.gecko.gfx.ICompositorSurfaceManager"

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 56
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 70
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 61
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 63
    sget-object p4, Landroid/view/Surface;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p4}, Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/Surface;

    .line 64
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$Stub;->onSurfaceChanged(ILandroid/view/Surface;)V

    .line 65
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 66
    nop

    .line 73
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
