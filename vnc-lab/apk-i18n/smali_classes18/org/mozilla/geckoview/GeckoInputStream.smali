.class Lorg/mozilla/geckoview/GeckoInputStream;
.super Ljava/io/InputStream;
.source "GeckoInputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoInputStream$Support;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoInputStream"


# instance fields
.field private mBuffers:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mClosed:Z

.field private mEOF:Z

.field private mHaveError:Z

.field private mReadTimeout:J

.field private mResumed:Z

.field private mSupport:Lorg/mozilla/geckoview/GeckoInputStream$Support;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoInputStream$Support;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 26
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mBuffers:Ljava/util/LinkedList;

    .line 41
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mSupport:Lorg/mozilla/geckoview/GeckoInputStream$Support;

    .line 42
    return-void
.end method

.method private ensureNotClosed()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mClosed:Z

    if-nez v0, :cond_0

    .line 73
    return-void

    .line 71
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Stream is closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method declared-synchronized appendBuffer([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
        exceptionMode = "nsresult"
    .end annotation

    monitor-enter p0

    .line 201
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mClosed:Z

    if-nez v0, :cond_1

    .line 205
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mEOF:Z

    if-nez v0, :cond_0

    .line 209
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mBuffers:Ljava/util/LinkedList;

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 210
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 211
    monitor-exit p0

    return-void

    .line 206
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "EOF, no more data expected"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 202
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Stream is closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 200
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized available()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 61
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mClosed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 62
    monitor-exit p0

    return v1

    .line 65
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mBuffers:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 66
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    monitor-exit p0

    return v1

    .line 60
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 50
    :try_start_0
    invoke-super {p0}, Ljava/io/InputStream;->close()V

    .line 51
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mClosed:Z

    .line 53
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mSupport:Lorg/mozilla/geckoview/GeckoInputStream$Support;

    if-eqz v0, :cond_0

    .line 54
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mSupport:Lorg/mozilla/geckoview/GeckoInputStream$Support;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputStream$Support;->-$$Nest$mclose(Lorg/mozilla/geckoview/GeckoInputStream$Support;)V

    .line 55
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mSupport:Lorg/mozilla/geckoview/GeckoInputStream$Support;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    :cond_0
    monitor-exit p0

    return-void

    .line 49
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized isStreamClosed()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    monitor-enter p0

    .line 189
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mClosed:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mEOF:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    monitor-exit p0

    return v0

    .line 189
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 77
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoInputStream;->ensureNotClosed()V

    .line 80
    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 82
    const/4 v2, 0x0

    .line 83
    :goto_0
    if-ge v2, v0, :cond_1

    .line 84
    rsub-int/lit8 v3, v2, 0x4

    invoke-virtual {p0, v1, v2, v3}, Lorg/mozilla/geckoview/GeckoInputStream;->read([BII)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    if-gez v3, :cond_0

    .line 86
    monitor-exit p0

    const/4 v0, -0x1

    return v0

    .line 89
    :cond_0
    add-int/2addr v2, v3

    .line 90
    goto :goto_0

    .line 92
    :cond_1
    :try_start_1
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v0

    .line 76
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/geckoview/GeckoInputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public declared-synchronized read([BII)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 104
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoInputStream;->ensureNotClosed()V

    .line 106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 107
    :goto_0
    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mEOF:Z

    if-nez v2, :cond_4

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mBuffers:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-nez v2, :cond_4

    .line 108
    iget-wide v2, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mReadTimeout:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    iget-wide v4, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mReadTimeout:J

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    goto :goto_1

    .line 109
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Timed out"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 114
    :cond_1
    :goto_1
    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mResumed:Z

    if-nez v2, :cond_3

    .line 115
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mSupport:Lorg/mozilla/geckoview/GeckoInputStream$Support;

    if-eqz v2, :cond_2

    .line 116
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mSupport:Lorg/mozilla/geckoview/GeckoInputStream$Support;

    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoInputStream$Support;->-$$Nest$mresume(Lorg/mozilla/geckoview/GeckoInputStream$Support;)V

    .line 118
    :cond_2
    const/4 v2, 0x1

    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mResumed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 122
    :cond_3
    :try_start_1
    iget-wide v2, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mReadTimeout:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 123
    :catch_0
    move-exception v2

    .line 124
    :goto_2
    goto :goto_0

    .line 127
    :cond_4
    :try_start_2
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mEOF:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mBuffers:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-nez v0, :cond_6

    .line 128
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mHaveError:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez p1, :cond_5

    .line 133
    monitor-exit p0

    const/4 p1, -0x1

    return p1

    .line 129
    :cond_5
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Unknown error"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 136
    :cond_6
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mBuffers:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 137
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 138
    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 140
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    if-nez p1, :cond_7

    .line 142
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mBuffers:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 145
    :cond_7
    monitor-exit p0

    return p3

    .line 103
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized sendEof()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    monitor-enter p0

    .line 151
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mEOF:Z

    if-nez v0, :cond_0

    .line 155
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mEOF:Z

    .line 156
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    monitor-exit p0

    return-void

    .line 152
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already have EOF"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 150
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized sendError()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    monitor-enter p0

    .line 162
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mEOF:Z

    if-nez v0, :cond_0

    .line 166
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mEOF:Z

    .line 167
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mHaveError:Z

    .line 168
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    monitor-exit p0

    return-void

    .line 163
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already have EOF"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 161
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setReadTimeoutMillis(J)V
    .locals 0

    .line 45
    iput-wide p1, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mReadTimeout:J

    .line 46
    return-void
.end method

.method public declared-synchronized writeError()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    monitor-enter p0

    .line 178
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputStream;->mHaveError:Z

    .line 179
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 180
    monitor-exit p0

    return-void

    .line 177
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
