.class public Lorg/mozilla/geckoview/WebNotification;
.super Ljava/lang/Object;
.source "WebNotification.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/WebNotification;",
            ">;"
        }
    .end annotation
.end field

.field private static final IMAGE_URL_LENGTH_MAX:I = 0x96

.field private static final VERSION:I = 0x3


# instance fields
.field public final actions:[Lorg/mozilla/geckoview/WebNotificationAction;

.field public final imageUrl:Ljava/lang/String;

.field public final lang:Ljava/lang/String;

.field private final mCookie:Ljava/lang/String;

.field public final origin:Ljava/lang/String;

.field public final privateBrowsing:Z

.field public final requireInteraction:Z

.field public final silent:Z

.field public final source:Ljava/lang/String;

.field public final tag:Ljava/lang/String;

.field public final text:Ljava/lang/String;

.field public final textDirection:Ljava/lang/String;

.field public final title:Ljava/lang/String;

.field public final vibrate:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 279
    new-instance v0, Lorg/mozilla/geckoview/WebNotification$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebNotification$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/WebNotification;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 5

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 238
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 239
    const/4 v1, 0x3

    const/4 v2, 0x1

    if-lt v0, v2, :cond_5

    if-gt v0, v1, :cond_5

    .line 242
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->title:Ljava/lang/String;

    .line 243
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    .line 244
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    .line 245
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->text:Ljava/lang/String;

    .line 246
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    .line 247
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->textDirection:Ljava/lang/String;

    .line 248
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->lang:Ljava/lang/String;

    .line 249
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iput-boolean v1, p0, Lorg/mozilla/geckoview/WebNotification;->requireInteraction:Z

    .line 250
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->source:Ljava/lang/String;

    .line 251
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-ne v1, v2, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    iput-boolean v1, p0, Lorg/mozilla/geckoview/WebNotification;->silent:Z

    .line 252
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-ne v1, v2, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    move v1, v3

    :goto_2
    iput-boolean v1, p0, Lorg/mozilla/geckoview/WebNotification;->privateBrowsing:Z

    .line 253
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->vibrate:[I

    .line 258
    const-string v1, ""

    if-ne v0, v2, :cond_3

    .line 259
    new-array p1, v3, [Lorg/mozilla/geckoview/WebNotificationAction;

    iput-object p1, p0, Lorg/mozilla/geckoview/WebNotification;->actions:[Lorg/mozilla/geckoview/WebNotificationAction;

    .line 260
    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    .line 261
    return-void

    .line 264
    :cond_3
    const-class v2, Lorg/mozilla/geckoview/WebNotificationAction;

    .line 267
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    const-class v3, Lorg/mozilla/geckoview/WebNotificationAction;

    .line 266
    invoke-static {p1, v2, v3}, Landroidx/core/os/ParcelCompat;->readParcelableArrayTyped(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class;)[Landroid/os/Parcelable;

    move-result-object v2

    .line 265
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/os/Parcelable;

    .line 268
    array-length v3, v2

    const-class v4, [Lorg/mozilla/geckoview/WebNotificationAction;

    invoke-static {v2, v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lorg/mozilla/geckoview/WebNotificationAction;

    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->actions:[Lorg/mozilla/geckoview/WebNotificationAction;

    .line 270
    const/4 v2, 0x2

    if-ne v0, v2, :cond_4

    .line 271
    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    .line 272
    return-void

    .line 275
    :cond_4
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    .line 276
    return-void

    .line 240
    :cond_5
    new-instance p1, Landroid/os/ParcelFormatException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Mismatched version: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " expected: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/ParcelFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lorg/mozilla/geckoview/WebNotification-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebNotification;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZZ[I[Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 143
    iput-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    .line 144
    iput-object p3, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    .line 145
    iput-object p1, p0, Lorg/mozilla/geckoview/WebNotification;->title:Ljava/lang/String;

    .line 146
    iput-object p4, p0, Lorg/mozilla/geckoview/WebNotification;->text:Ljava/lang/String;

    .line 147
    iput-object p5, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    .line 148
    iput-object p6, p0, Lorg/mozilla/geckoview/WebNotification;->textDirection:Ljava/lang/String;

    .line 149
    iput-object p7, p0, Lorg/mozilla/geckoview/WebNotification;->lang:Ljava/lang/String;

    .line 150
    iput-boolean p8, p0, Lorg/mozilla/geckoview/WebNotification;->requireInteraction:Z

    .line 151
    invoke-virtual {p9}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p9, 0x0

    :cond_0
    iput-object p9, p0, Lorg/mozilla/geckoview/WebNotification;->source:Ljava/lang/String;

    .line 152
    iput-boolean p10, p0, Lorg/mozilla/geckoview/WebNotification;->silent:Z

    .line 153
    iput-object p12, p0, Lorg/mozilla/geckoview/WebNotification;->vibrate:[I

    .line 154
    iput-boolean p11, p0, Lorg/mozilla/geckoview/WebNotification;->privateBrowsing:Z

    .line 155
    array-length p1, p13

    const-class p2, [Lorg/mozilla/geckoview/WebNotificationAction;

    invoke-static {p13, p1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/mozilla/geckoview/WebNotificationAction;

    iput-object p1, p0, Lorg/mozilla/geckoview/WebNotification;->actions:[Lorg/mozilla/geckoview/WebNotificationAction;

    .line 156
    iput-object p14, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    .line 157
    return-void
.end method


# virtual methods
.method public click()V
    .locals 3

    .line 176
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 177
    iget-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    const/4 v1, 0x0

    iget-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lorg/mozilla/gecko/GeckoAppShell;->onNotificationClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    return-void
.end method

.method public click(Ljava/lang/String;)V
    .locals 2

    .line 189
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 190
    iget-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lorg/mozilla/gecko/GeckoAppShell;->onNotificationClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    return-void
.end method

.method public describeContents()I
    .locals 1

    .line 211
    const/4 v0, 0x0

    return v0
.end method

.method public dismiss()V
    .locals 2

    .line 199
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 200
    iget-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->onNotificationClose(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    return-void
.end method

.method public show()V
    .locals 3

    .line 165
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 166
    iget-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    iget-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lorg/mozilla/gecko/GeckoAppShell;->onNotificationShow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 216
    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 217
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 218
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 219
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 220
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->text:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 221
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0x96

    if-ge p2, v0, :cond_0

    .line 222
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_0

    .line 224
    :cond_0
    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 226
    :goto_0
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->textDirection:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 227
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->lang:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 228
    iget-boolean p2, p0, Lorg/mozilla/geckoview/WebNotification;->requireInteraction:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 229
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->source:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 230
    iget-boolean p2, p0, Lorg/mozilla/geckoview/WebNotification;->silent:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 231
    iget-boolean p2, p0, Lorg/mozilla/geckoview/WebNotification;->privateBrowsing:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 232
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->vibrate:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 233
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->actions:[Lorg/mozilla/geckoview/WebNotificationAction;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/os/Parcel;->writeParcelableArray([Landroid/os/Parcelable;I)V

    .line 234
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 235
    return-void
.end method
