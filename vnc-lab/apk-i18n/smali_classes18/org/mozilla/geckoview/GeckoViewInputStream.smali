.class Lorg/mozilla/geckoview/GeckoViewInputStream;
.super Ljava/lang/Object;
.source "GeckoViewInputStream.java"


# annotations
.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field private static final BUFFER_SIZE:I = 0x1000

.field private static final LOGTAG:Ljava/lang/String; = "GeckoViewInputStream"


# instance fields
.field protected final mBuffer:Ljava/nio/ByteBuffer;

.field private mChannel:Ljava/nio/channels/ReadableByteChannel;

.field private mIs:Ljava/io/InputStream;

.field private mMustGetData:Z

.field private mPos:I

.field private mSize:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/16 v0, 0x1000

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mBuffer:Ljava/nio/ByteBuffer;

    .line 26
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 27
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mMustGetData:Z

    .line 28
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    return-void
.end method


# virtual methods
.method public available()I
    .locals 4

    .line 56
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    goto :goto_1

    .line 60
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mMustGetData:Z

    if-eqz v2, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    iget v2, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    iget v3, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    sub-int/2addr v2, v3

    :goto_0
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 61
    :catch_0
    move-exception v0

    .line 62
    const-string v2, "GeckoViewInputStream"

    const-string v3, "Cannot get the number of available bytes"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    return v1

    .line 57
    :cond_2
    :goto_1
    return v1
.end method

.method protected checkHeaders([[B)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoViewInputStream;->read(J)I

    .line 112
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v3, p1, v2

    .line 113
    array-length v4, v3

    .line 114
    iget v5, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    if-ge v5, v4, :cond_0

    .line 115
    goto :goto_3

    .line 117
    :cond_0
    move v5, v1

    .line 118
    :goto_1
    if-ge v5, v4, :cond_2

    .line 119
    iget-object v6, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v6

    aget-byte v7, v3, v5

    if-eq v6, v7, :cond_1

    .line 120
    goto :goto_2

    .line 118
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 123
    :cond_2
    :goto_2
    if-ne v5, v4, :cond_3

    .line 124
    const/4 p1, 0x1

    return p1

    .line 112
    :cond_3
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 127
    :cond_4
    return v1
.end method

.method public close()V
    .locals 4

    .line 69
    const-string v0, "GeckoViewInputStream"

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    if-nez v1, :cond_0

    .line 70
    return-void

    .line 73
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mChannel:Ljava/nio/channels/ReadableByteChannel;

    invoke-interface {v2}, Ljava/nio/channels/ReadableByteChannel;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    :goto_0
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mChannel:Ljava/nio/channels/ReadableByteChannel;

    .line 78
    goto :goto_1

    .line 77
    :catchall_0
    move-exception v0

    goto :goto_5

    .line 74
    :catch_0
    move-exception v2

    .line 75
    :try_start_1
    const-string v3, "Cannot close the channel"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 81
    :goto_1
    :try_start_2
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 85
    :goto_2
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 86
    goto :goto_3

    .line 85
    :catchall_1
    move-exception v0

    goto :goto_4

    .line 82
    :catch_1
    move-exception v2

    .line 83
    :try_start_3
    const-string v3, "Cannot close the stream"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    .line 87
    :goto_3
    return-void

    .line 85
    :goto_4
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 86
    throw v0

    .line 77
    :goto_5
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mChannel:Ljava/nio/channels/ReadableByteChannel;

    .line 78
    throw v0
.end method

.method public consumedData(I)J
    .locals 2

    .line 96
    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    .line 97
    iget p1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    if-lt p1, v0, :cond_0

    .line 98
    const/4 p1, 0x0

    iput p1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    .line 99
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mMustGetData:Z

    .line 101
    :cond_0
    iget p1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    int-to-long v0, p1

    return-wide v0
.end method

.method public isClosed()Z
    .locals 1

    .line 47
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public read(J)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "nsresult"
    .end annotation

    .line 139
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    const-string v1, "GeckoViewInputStream"

    if-eqz v0, :cond_2

    .line 144
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mMustGetData:Z

    if-nez v0, :cond_0

    .line 145
    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mPos:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    long-to-int p1, p1

    return p1

    .line 148
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mMustGetData:Z

    .line 149
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 152
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mChannel:Ljava/nio/channels/ReadableByteChannel;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-interface {v0, v2}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 156
    nop

    .line 157
    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 158
    return v1

    .line 161
    :cond_1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mSize:I

    int-to-long v0, v0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    long-to-int p1, p1

    return p1

    .line 153
    :catch_0
    move-exception p1

    .line 154
    const-string p2, "Cannot read some bytes"

    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 155
    throw p1

    .line 140
    :cond_2
    const-string p1, "The stream is closed."

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Stream is closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected setInputStream(Ljava/io/InputStream;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mIs:Ljava/io/InputStream;

    .line 38
    invoke-static {p1}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/InputStream;)Ljava/nio/channels/ReadableByteChannel;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewInputStream;->mChannel:Ljava/nio/channels/ReadableByteChannel;

    .line 39
    return-void
.end method
