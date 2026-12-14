.class Lorg/mozilla/geckoview/GeckoRuntime$2;
.super Ljava/lang/Object;
.source "GeckoRuntime.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/geckoview/GeckoRuntime;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1264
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

    .line 1264
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$2;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 2

    .line 1268
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoRuntime;-><init>(Lorg/mozilla/geckoview/GeckoRuntime-IA;)V

    .line 1269
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->readFromParcel(Landroid/os/Parcel;)V

    .line 1270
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

    .line 1264
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$2;->newArray(I)[Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 0

    .line 1276
    new-array p1, p1, [Lorg/mozilla/geckoview/GeckoRuntime;

    return-object p1
.end method
