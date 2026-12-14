.class public abstract Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;
.super Landroid/os/Binder;
.source "ICodecCallbacks.java"

# interfaces
.implements Lorg/mozilla/gecko/media/ICodecCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/ICodecCallbacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/ICodecCallbacks$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onError:I = 0x5

.field static final TRANSACTION_onInputPending:I = 0x2

.field static final TRANSACTION_onInputQueued:I = 0x1

.field static final TRANSACTION_onOutput:I = 0x4

.field static final TRANSACTION_onOutputFormatChanged:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 42
    const-string v0, "org.mozilla.gecko.media.ICodecCallbacks"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 43
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/media/ICodecCallbacks;
    .locals 2

    .line 50
    if-nez p0, :cond_0

    .line 51
    const/4 p0, 0x0

    return-object p0

    .line 53
    :cond_0
    const-string v0, "org.mozilla.gecko.media.ICodecCallbacks"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 54
    if-eqz v0, :cond_1

    instance-of v1, v0, Lorg/mozilla/gecko/media/ICodecCallbacks;

    if-eqz v1, :cond_1

    .line 55
    check-cast v0, Lorg/mozilla/gecko/media/ICodecCallbacks;

    return-object v0

    .line 57
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 61
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 65
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const v1, 0xffffff

    if-gt p1, v1, :cond_0

    .line 66
    const-string v1, "org.mozilla.gecko.media.ICodecCallbacks"

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 68
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 107
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 101
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 102
    :goto_0
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->onError(Z)V

    .line 103
    goto :goto_1

    .line 94
    :pswitch_1
    sget-object p1, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/Sample;

    .line 95
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->onOutput(Lorg/mozilla/gecko/media/Sample;)V

    .line 96
    goto :goto_1

    .line 87
    :pswitch_2
    sget-object p1, Lorg/mozilla/gecko/media/FormatParam;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/FormatParam;

    .line 88
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->onOutputFormatChanged(Lorg/mozilla/gecko/media/FormatParam;)V

    .line 89
    goto :goto_1

    .line 80
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1

    .line 81
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->onInputPending(J)V

    .line 82
    goto :goto_1

    .line 73
    :pswitch_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1

    .line 74
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->onInputQueued(J)V

    .line 75
    nop

    .line 110
    :goto_1
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
