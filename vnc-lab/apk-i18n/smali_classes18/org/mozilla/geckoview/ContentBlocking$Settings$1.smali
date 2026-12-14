.class Lorg/mozilla/geckoview/ContentBlocking$Settings$1;
.super Ljava/lang/Object;
.source "ContentBlocking.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking$Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/geckoview/ContentBlocking$Settings;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1225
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

    .line 1225
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1228
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-direct {v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>()V

    .line 1229
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->readFromParcel(Landroid/os/Parcel;)V

    .line 1230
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

    .line 1225
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings$1;->newArray(I)[Lorg/mozilla/geckoview/ContentBlocking$Settings;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 0

    .line 1235
    new-array p1, p1, [Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object p1
.end method
