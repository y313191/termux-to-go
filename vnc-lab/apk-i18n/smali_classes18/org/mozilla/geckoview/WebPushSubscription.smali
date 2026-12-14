.class public Lorg/mozilla/geckoview/WebPushSubscription;
.super Ljava/lang/Object;
.source "WebPushSubscription.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/WebPushSubscription;",
            ">;"
        }
    .end annotation
.end field

.field private static final P256_PUBLIC_KEY_LENGTH:I = 0x41


# instance fields
.field public final appServerKey:[B

.field public final authSecret:[B

.field public final browserPublicKey:[B

.field public final endpoint:Ljava/lang/String;

.field public final scope:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 173
    new-instance v0, Lorg/mozilla/geckoview/WebPushSubscription$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebPushSubscription$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/WebPushSubscription;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->scope:Ljava/lang/String;

    .line 125
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->endpoint:Ljava/lang/String;

    .line 127
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    const/16 v1, 0x41

    if-eqz v0, :cond_0

    .line 128
    new-array v0, v1, [B

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    .line 129
    iget-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readByteArray([B)V

    goto :goto_0

    .line 131
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    .line 134
    :goto_0
    new-array v0, v1, [B

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->browserPublicKey:[B

    .line 135
    iget-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->browserPublicKey:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readByteArray([B)V

    .line 137
    const/16 v0, 0x10

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->authSecret:[B

    .line 138
    iget-object v0, p0, Lorg/mozilla/geckoview/WebPushSubscription;->authSecret:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readByteArray([B)V

    .line 139
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lorg/mozilla/geckoview/WebPushSubscription-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebPushSubscription;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[B[B[B)V
    .locals 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lorg/mozilla/geckoview/WebPushSubscription;->scope:Ljava/lang/String;

    .line 97
    iput-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->endpoint:Ljava/lang/String;

    .line 98
    iput-object p3, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    .line 99
    iput-object p4, p0, Lorg/mozilla/geckoview/WebPushSubscription;->browserPublicKey:[B

    .line 100
    iput-object p5, p0, Lorg/mozilla/geckoview/WebPushSubscription;->authSecret:[B

    .line 102
    const/16 p1, 0x41

    .line 115
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 102
    if-eqz p3, :cond_2

    .line 103
    array-length v0, p3

    if-ne v0, p1, :cond_1

    .line 108
    invoke-static {p3, p4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p3

    if-nez p3, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "appServerKey and browserPublicKey must differ"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 104
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 105
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "appServerKey should be %d bytes"

    invoke-static {p3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 113
    :cond_2
    :goto_0
    array-length p3, p4

    if-ne p3, p1, :cond_4

    .line 118
    array-length p1, p5

    const/16 p2, 0x10

    if-ne p1, p2, :cond_3

    .line 121
    return-void

    .line 119
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "authSecret must be 128 bits"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 114
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 115
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "browserPublicKey should be %d bytes"

    invoke-static {p3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 155
    const/4 v0, 0x0

    return v0
.end method

.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 142
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 143
    const-string v1, "scope"

    iget-object v2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->scope:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    const-string v1, "endpoint"

    iget-object v2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->endpoint:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    iget-object v1, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    if-eqz v1, :cond_0

    .line 146
    iget-object v1, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    invoke-static {v1}, Lorg/mozilla/geckoview/Base64Utils;->encode([B)Ljava/lang/String;

    move-result-object v1

    const-string v2, "appServerKey"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/WebPushSubscription;->browserPublicKey:[B

    invoke-static {v1}, Lorg/mozilla/geckoview/Base64Utils;->encode([B)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browserPublicKey"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    iget-object v1, p0, Lorg/mozilla/geckoview/WebPushSubscription;->authSecret:[B

    invoke-static {v1}, Lorg/mozilla/geckoview/Base64Utils;->encode([B)Ljava/lang/String;

    move-result-object v1

    const-string v2, "authSecret"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 160
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->scope:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 161
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->endpoint:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 163
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 164
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    if-eqz p2, :cond_1

    .line 165
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->appServerKey:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 168
    :cond_1
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->browserPublicKey:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 169
    iget-object p2, p0, Lorg/mozilla/geckoview/WebPushSubscription;->authSecret:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 170
    return-void
.end method
