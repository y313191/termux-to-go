.class Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$1;
.super Ljava/lang/Object;
.source "ContentBlocking.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1791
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

    .line 1791
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
    .locals 2

    .line 1794
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1795
    new-instance v1, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v1, v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Ljava/lang/String;)V

    .line 1796
    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->readFromParcel(Landroid/os/Parcel;)V

    .line 1797
    return-object v1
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

    .line 1791
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$1;->newArray(I)[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
    .locals 0

    .line 1802
    new-array p1, p1, [Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    return-object p1
.end method
