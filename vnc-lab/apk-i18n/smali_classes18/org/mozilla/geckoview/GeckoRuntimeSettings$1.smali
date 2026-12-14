.class Lorg/mozilla/geckoview/GeckoRuntimeSettings$1;
.super Ljava/lang/Object;
.source "GeckoRuntimeSettings.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoRuntimeSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/geckoview/GeckoRuntimeSettings;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 2676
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

    .line 2676
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2679
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>()V

    .line 2680
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->readFromParcel(Landroid/os/Parcel;)V

    .line 2681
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

    .line 2676
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$1;->newArray(I)[Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 0

    .line 2686
    new-array p1, p1, [Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    return-object p1
.end method
