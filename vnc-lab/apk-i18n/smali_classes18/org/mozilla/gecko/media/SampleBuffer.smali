.class public final Lorg/mozilla/gecko/media/SampleBuffer;
.super Ljava/lang/Object;
.source "SampleBuffer.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/gecko/media/SampleBuffer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    new-instance v0, Lorg/mozilla/gecko/media/SampleBuffer$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/media/SampleBuffer$1;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/media/SampleBuffer;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-class v0, Lorg/mozilla/gecko/media/SampleBuffer;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/mozglue/SharedMemory;

    iput-object p1, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 24
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/mozglue/SharedMemory;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 20
    return-void
.end method

.method private checkBounds(IIII)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    invoke-virtual {v0}, Lorg/mozilla/gecko/mozglue/SharedMemory;->isValid()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 59
    if-ltz p1, :cond_1

    if-ltz p2, :cond_1

    .line 62
    int-to-long v0, p1

    int-to-long v2, p2

    add-long/2addr v0, v2

    .line 63
    int-to-long v2, p3

    cmp-long p1, v0, v2

    if-gtz p1, :cond_0

    if-gt p2, p4, :cond_0

    .line 66
    return-void

    .line 64
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Out-of-bound: buffer too small."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 60
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Illegal source offset/size"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 57
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Invalid state."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static native nativeMemcpy(JJI)V
.end method

.method private static native nativeReadFromDirectBuffer(Ljava/nio/ByteBuffer;JII)V
.end method

.method private static native nativeWriteToDirectBuffer(JLjava/nio/ByteBuffer;II)V
.end method


# virtual methods
.method public capacity()I
    .locals 1

    .line 50
    iget-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    invoke-virtual {v0}, Lorg/mozilla/gecko/mozglue/SharedMemory;->getSize()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public describeContents()I
    .locals 1

    .line 33
    const/4 v0, 0x0

    return v0
.end method

.method public dispose()V
    .locals 1

    .line 123
    iget-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    if-eqz v0, :cond_0

    .line 124
    iget-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    invoke-virtual {v0}, Lorg/mozilla/gecko/mozglue/SharedMemory;->dispose()V

    .line 125
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 127
    :cond_0
    return-void
.end method

.method public isValid()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 131
    iget-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nativeCopy(JIII)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "nsresult"
    .end annotation

    .line 105
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_1

    .line 108
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/SampleBuffer;->capacity()I

    move-result v2

    invoke-direct {p0, p4, p5, v2, p3}, Lorg/mozilla/gecko/media/SampleBuffer;->checkBounds(IIII)V

    .line 110
    :try_start_0
    iget-object p3, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    invoke-virtual {p3}, Lorg/mozilla/gecko/mozglue/SharedMemory;->getPointer()J

    move-result-wide v2

    .line 111
    cmp-long p3, v2, v0

    if-eqz p3, :cond_0

    .line 114
    int-to-long p3, p4

    add-long/2addr v2, p3

    invoke-static {p1, p2, v2, v3, p5}, Lorg/mozilla/gecko/media/SampleBuffer;->nativeMemcpy(JJI)V

    .line 117
    nop

    .line 118
    return-void

    .line 112
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Shared memory not mapped."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 115
    :catch_0
    move-exception p1

    .line 116
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 106
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Null destination pointer."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public readFromByteBuffer(Ljava/nio/ByteBuffer;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-virtual {p0}, Lorg/mozilla/gecko/media/SampleBuffer;->capacity()I

    move-result v1

    invoke-direct {p0, p2, p3, v0, v1}, Lorg/mozilla/gecko/media/SampleBuffer;->checkBounds(IIII)V

    .line 75
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    invoke-virtual {v0}, Lorg/mozilla/gecko/mozglue/SharedMemory;->getPointer()J

    move-result-wide v0

    invoke-static {p1, v0, v1, p2, p3}, Lorg/mozilla/gecko/media/SampleBuffer;->nativeReadFromDirectBuffer(Ljava/nio/ByteBuffer;JII)V

    .line 76
    iget-object p1, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    invoke-virtual {p1}, Lorg/mozilla/gecko/mozglue/SharedMemory;->flush()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    nop

    .line 80
    return-void

    .line 77
    :catch_0
    move-exception p1

    .line 78
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 71
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "SharedMemBuffer only support reading from direct byte buffer."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Buffer: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToByteBuffer(Ljava/nio/ByteBuffer;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 88
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/SampleBuffer;->capacity()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    invoke-direct {p0, p2, p3, v0, v1}, Lorg/mozilla/gecko/media/SampleBuffer;->checkBounds(IIII)V

    .line 93
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    invoke-virtual {v0}, Lorg/mozilla/gecko/mozglue/SharedMemory;->getPointer()J

    move-result-wide v0

    invoke-static {v0, v1, p1, p2, p3}, Lorg/mozilla/gecko/media/SampleBuffer;->nativeWriteToDirectBuffer(JLjava/nio/ByteBuffer;II)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 96
    nop

    .line 97
    return-void

    .line 94
    :catch_0
    move-exception p1

    .line 95
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 89
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "SharedMemBuffer only support writing to direct byte buffer."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 28
    iget-object v0, p0, Lorg/mozilla/gecko/media/SampleBuffer;->mSharedMem:Lorg/mozilla/gecko/mozglue/SharedMemory;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 29
    return-void
.end method
