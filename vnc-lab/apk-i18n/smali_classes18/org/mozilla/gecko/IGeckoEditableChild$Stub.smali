.class public abstract Lorg/mozilla/gecko/IGeckoEditableChild$Stub;
.super Landroid/os/Binder;
.source "IGeckoEditableChild.java"

# interfaces
.implements Lorg/mozilla/gecko/IGeckoEditableChild;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/IGeckoEditableChild;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/IGeckoEditableChild$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onImeAddCompositionRange:I = 0x5

.field static final TRANSACTION_onImeInsertImage:I = 0x9

.field static final TRANSACTION_onImeReplaceText:I = 0x4

.field static final TRANSACTION_onImeRequestCommit:I = 0x8

.field static final TRANSACTION_onImeRequestCursorUpdates:I = 0x7

.field static final TRANSACTION_onImeSynchronize:I = 0x3

.field static final TRANSACTION_onImeUpdateComposition:I = 0x6

.field static final TRANSACTION_onKeyEvent:I = 0x2

.field static final TRANSACTION_transferParent:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 63
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 64
    const-string v0, "org.mozilla.gecko.IGeckoEditableChild"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 65
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/IGeckoEditableChild;
    .locals 2

    .line 72
    if-nez p0, :cond_0

    .line 73
    const/4 p0, 0x0

    return-object p0

    .line 75
    :cond_0
    const-string v0, "org.mozilla.gecko.IGeckoEditableChild"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 76
    if-eqz v0, :cond_1

    instance-of v1, v0, Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz v1, :cond_1

    .line 77
    check-cast v0, Lorg/mozilla/gecko/IGeckoEditableChild;

    return-object v0

    .line 79
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/IGeckoEditableChild$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 83
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 87
    move-object/from16 v14, p0

    move/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v15, 0x1

    if-lt v0, v15, :cond_0

    const v2, 0xffffff

    if-gt v0, v2, :cond_0

    .line 88
    const-string v2, "org.mozilla.gecko.IGeckoEditableChild"

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 90
    :cond_0
    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 210
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 201
    :pswitch_0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    .line 203
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 204
    invoke-virtual {v14, v0, v1}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeInsertImage([BLjava/lang/String;)V

    .line 205
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 206
    goto/16 :goto_3

    .line 194
    :pswitch_1
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeRequestCommit()V

    .line 195
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 196
    goto/16 :goto_3

    .line 187
    :pswitch_2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 188
    invoke-virtual {v14, v0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeRequestCursorUpdates(I)V

    .line 189
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 190
    goto/16 :goto_3

    .line 175
    :pswitch_3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 177
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 179
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 180
    invoke-virtual {v14, v0, v2, v1}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeUpdateComposition(III)V

    .line 181
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 182
    goto/16 :goto_3

    .line 151
    :pswitch_4
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 153
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 155
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 157
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 159
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 161
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_1

    move v8, v15

    goto :goto_0

    :cond_1
    move v8, v2

    .line 163
    :goto_0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 165
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v10

    .line 167
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v11

    .line 168
    move-object/from16 v0, p0

    move v1, v3

    move v2, v4

    move v3, v5

    move v4, v6

    move v5, v7

    move v6, v8

    move v7, v9

    move v8, v10

    move v9, v11

    invoke-virtual/range {v0 .. v9}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeAddCompositionRange(IIIIIZIII)V

    .line 169
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 170
    goto/16 :goto_3

    .line 139
    :pswitch_5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 141
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 143
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 144
    invoke-virtual {v14, v0, v2, v1}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeReplaceText(IILjava/lang/String;)V

    .line 145
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 146
    goto/16 :goto_3

    .line 132
    :pswitch_6
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeSynchronize()V

    .line 133
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 134
    goto/16 :goto_3

    .line 103
    :pswitch_7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 105
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 107
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 109
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 111
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 113
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v8

    .line 115
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v10

    .line 117
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v11

    .line 119
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v12

    .line 121
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_2

    move v13, v15

    goto :goto_1

    :cond_2
    move v13, v2

    .line 123
    :goto_1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_3

    move/from16 v16, v15

    goto :goto_2

    :cond_3
    move/from16 v16, v2

    .line 125
    :goto_2
    sget-object v0, Landroid/view/KeyEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v1, v0}, Lorg/mozilla/gecko/IGeckoEditableChild$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Landroid/view/KeyEvent;

    .line 126
    move-object/from16 v0, p0

    move v1, v3

    move v2, v4

    move v3, v5

    move v4, v6

    move v5, v7

    move-wide v6, v8

    move v8, v10

    move v9, v11

    move v10, v12

    move v11, v13

    move/from16 v12, v16

    move-object/from16 v13, v17

    invoke-virtual/range {v0 .. v13}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V

    .line 127
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 128
    goto :goto_3

    .line 95
    :pswitch_8
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/IGeckoEditableParent;

    move-result-object v0

    .line 96
    invoke-virtual {v14, v0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V

    .line 97
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 98
    nop

    .line 213
    :goto_3
    return v15

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
