.class Lorg/mozilla/gecko/media/Sample$1;
.super Ljava/lang/Object;
.source "Sample.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/Sample;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/gecko/media/Sample;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private obtainSample(Landroid/os/Parcel;)Lorg/mozilla/gecko/media/Sample;
    .locals 3

    .line 169
    invoke-static {}, Lorg/mozilla/gecko/media/Sample;->obtain()Lorg/mozilla/gecko/media/Sample;

    move-result-object v0

    .line 170
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, v0, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 171
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    .line 172
    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/Sample;->-$$Nest$mreadInfo(Lorg/mozilla/gecko/media/Sample;Landroid/os/Parcel;)V

    .line 173
    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/Sample;->-$$Nest$mreadCrypto(Lorg/mozilla/gecko/media/Sample;Landroid/os/Parcel;)V

    .line 174
    return-object v0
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

    .line 157
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/Sample$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/gecko/media/Sample;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/gecko/media/Sample;
    .locals 0

    .line 160
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Sample$1;->obtainSample(Landroid/os/Parcel;)Lorg/mozilla/gecko/media/Sample;

    move-result-object p1

    return-object p1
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

    .line 157
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/Sample$1;->newArray(I)[Lorg/mozilla/gecko/media/Sample;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lorg/mozilla/gecko/media/Sample;
    .locals 0

    .line 165
    new-array p1, p1, [Lorg/mozilla/gecko/media/Sample;

    return-object p1
.end method
