.class Lorg/mozilla/geckoview/WebNotification$1;
.super Ljava/lang/Object;
.source "WebNotification.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/geckoview/WebNotification;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 280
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

    .line 280
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebNotification$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/WebNotification;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/WebNotification;
    .locals 2

    .line 283
    new-instance v0, Lorg/mozilla/geckoview/WebNotification;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/mozilla/geckoview/WebNotification;-><init>(Landroid/os/Parcel;Lorg/mozilla/geckoview/WebNotification-IA;)V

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

    .line 280
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebNotification$1;->newArray(I)[Lorg/mozilla/geckoview/WebNotification;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lorg/mozilla/geckoview/WebNotification;
    .locals 0

    .line 288
    new-array p1, p1, [Lorg/mozilla/geckoview/WebNotification;

    return-object p1
.end method
