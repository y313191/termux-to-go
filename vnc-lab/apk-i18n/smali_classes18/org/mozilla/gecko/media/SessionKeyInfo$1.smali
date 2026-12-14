.class Lorg/mozilla/gecko/media/SessionKeyInfo$1;
.super Ljava/lang/Object;
.source "SessionKeyInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/SessionKeyInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/gecko/media/SessionKeyInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 34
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

    .line 34
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/SessionKeyInfo$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/gecko/media/SessionKeyInfo;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/gecko/media/SessionKeyInfo;
    .locals 2

    .line 37
    new-instance v0, Lorg/mozilla/gecko/media/SessionKeyInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/mozilla/gecko/media/SessionKeyInfo;-><init>(Landroid/os/Parcel;Lorg/mozilla/gecko/media/SessionKeyInfo-IA;)V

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

    .line 34
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/SessionKeyInfo$1;->newArray(I)[Lorg/mozilla/gecko/media/SessionKeyInfo;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lorg/mozilla/gecko/media/SessionKeyInfo;
    .locals 0

    .line 42
    new-array p1, p1, [Lorg/mozilla/gecko/media/SessionKeyInfo;

    return-object p1
.end method
