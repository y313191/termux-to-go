.class Lorg/mozilla/gecko/util/GeckoBundle$1;
.super Ljava/lang/Object;
.source "GeckoBundle.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/GeckoBundle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/gecko/util/GeckoBundle;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1165
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 1168
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1169
    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->readFromParcel(Landroid/os/Parcel;)V

    .line 1170
    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1165
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle$1;->newArray(I)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1175
    new-array p1, p1, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p1
.end method
