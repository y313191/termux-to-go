.class public final Lorg/mozilla/gecko/gfx/GeckoSurface;
.super Ljava/lang/Object;
.source "GeckoSurface.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/gfx/GeckoSurface;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mHandle:J

.field private volatile mIsAvailable:Z

.field private volatile mIsReleased:Z

.field private mIsSingleBuffer:Z

.field private mOwned:Z

.field private mSurface:Landroid/view/Surface;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Lorg/mozilla/gecko/gfx/GeckoSurface$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/gfx/GeckoSurface$1;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/gfx/GeckoSurface;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 4

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mOwned:Z

    .line 18
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsReleased:Z

    .line 29
    sget-object v2, Landroid/view/Surface;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/Surface;

    iput-object v2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    .line 30
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    .line 31
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    if-ne v2, v0, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iput-boolean v2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsSingleBuffer:Z

    .line 32
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-ne p1, v0, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsAvailable:Z

    .line 33
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "nsresult"
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mOwned:Z

    .line 18
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsReleased:Z

    .line 22
    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    .line 23
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->getHandle()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    .line 24
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->isSingleBuffer()Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsSingleBuffer:Z

    .line 25
    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsAvailable:Z

    .line 26
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 48
    const/4 v0, 0x0

    return v0
.end method

.method public getAvailable()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 94
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsAvailable:Z

    return v0
.end method

.method public getHandle()J
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 84
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    return-wide v0
.end method

.method public getSurface()Landroid/view/Surface;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 89
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    return-object v0
.end method

.method public isReleased()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 99
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsReleased:Z

    return v0
.end method

.method public release()V
    .locals 1

    .line 72
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsReleased:Z

    if-eqz v0, :cond_0

    .line 73
    return-void

    .line 75
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsReleased:Z

    .line 77
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mOwned:Z

    if-eqz v0, :cond_1

    .line 78
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 80
    :cond_1
    return-void
.end method

.method public setAvailable(Z)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 104
    iput-boolean p1, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsAvailable:Z

    .line 105
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 53
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    invoke-virtual {v0, p1, p2}, Landroid/view/Surface;->writeToParcel(Landroid/os/Parcel;I)V

    .line 54
    and-int/lit8 p2, p2, 0x1

    if-nez p2, :cond_0

    .line 62
    iget-object p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mSurface:Landroid/view/Surface;

    invoke-virtual {p2}, Landroid/view/Surface;->release()V

    .line 64
    :cond_0
    const/4 p2, 0x0

    iput-boolean p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mOwned:Z

    .line 66
    iget-wide v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mHandle:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 67
    iget-boolean p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsSingleBuffer:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 68
    iget-boolean p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurface;->mIsAvailable:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 69
    return-void
.end method
