.class public abstract Lorg/mozilla/gecko/process/IChildProcess$Stub;
.super Landroid/os/Binder;
.source "IChildProcess.java"

# interfaces
.implements Lorg/mozilla/gecko/process/IChildProcess;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/IChildProcess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/IChildProcess$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_crash:I = 0x3

.field static final TRANSACTION_getCompositorSurfaceManager:I = 0x4

.field static final TRANSACTION_getPid:I = 0x1

.field static final TRANSACTION_getSurfaceAllocator:I = 0x5

.field static final TRANSACTION_start:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 55
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 56
    const-string v0, "org.mozilla.gecko.process.IChildProcess"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/process/IChildProcess$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 57
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/process/IChildProcess;
    .locals 2

    .line 64
    if-nez p0, :cond_0

    .line 65
    const/4 p0, 0x0

    return-object p0

    .line 67
    :cond_0
    const-string v0, "org.mozilla.gecko.process.IChildProcess"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 68
    if-eqz v0, :cond_1

    instance-of v1, v0, Lorg/mozilla/gecko/process/IChildProcess;

    if-eqz v1, :cond_1

    .line 69
    check-cast v0, Lorg/mozilla/gecko/process/IChildProcess;

    return-object v0

    .line 71
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/process/IChildProcess$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/IChildProcess$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 75
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 79
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const v1, 0xffffff

    if-gt p1, v1, :cond_0

    .line 80
    const-string v1, "org.mozilla.gecko.process.IChildProcess"

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 82
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 140
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 130
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 132
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    .line 133
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/process/IChildProcess$Stub;->getSurfaceAllocator(ILandroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object p1

    .line 134
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 135
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 136
    goto :goto_0

    .line 122
    :pswitch_1
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/IChildProcess$Stub;->getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;

    move-result-object p1

    .line 123
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 124
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 125
    goto :goto_0

    .line 116
    :pswitch_2
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/IChildProcess$Stub;->crash()V

    .line 117
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 118
    goto :goto_0

    .line 94
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/process/IProcessManager$Stub;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/process/IProcessManager;

    move-result-object v2

    .line 96
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 98
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v4

    .line 100
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lorg/mozilla/gecko/process/IChildProcess$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Landroid/os/Bundle;

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 104
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 106
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v8

    .line 108
    sget-object p1, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    move-object v9, p1

    check-cast v9, [Landroid/os/ParcelFileDescriptor;

    .line 109
    move-object v1, p0

    invoke-virtual/range {v1 .. v9}, Lorg/mozilla/gecko/process/IChildProcess$Stub;->start(Lorg/mozilla/gecko/process/IProcessManager;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;[Landroid/os/ParcelFileDescriptor;)I

    move-result p1

    .line 110
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 111
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 112
    goto :goto_0

    .line 86
    :pswitch_4
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/IChildProcess$Stub;->getPid()I

    move-result p1

    .line 87
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 88
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 89
    nop

    .line 143
    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
