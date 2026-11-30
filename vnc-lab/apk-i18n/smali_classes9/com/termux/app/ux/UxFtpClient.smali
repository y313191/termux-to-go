.class public final Lcom/termux/app/ux/UxFtpClient;
.super Ljava/lang/Object;
.source "UxFtpClient.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxFtpClient$Reply;,
        Lcom/termux/app/ux/UxFtpClient$DataChannel;,
        Lcom/termux/app/ux/UxFtpClient$ProgressListener;,
        Lcom/termux/app/ux/UxFtpClient$Entry;
    }
.end annotation


# static fields
.field private static final BUFFER_SIZE:I = 0x10000

.field private static final CONNECT_TIMEOUT_MS:I = 0x3a98

.field private static final DOS_LIST:Ljava/util/regex/Pattern;

.field private static final READ_TIMEOUT_MS:I = 0x7530

.field private static final UNIX_LIST:Ljava/util/regex/Pattern;


# instance fields
.field private volatile mAborted:Z

.field private volatile mActiveChannel:Lcom/termux/app/ux/UxFtpClient$DataChannel;

.field private mControl:Ljava/net/Socket;

.field private mControlTls:Ljavax/net/ssl/SSLSocket;

.field private mDataProtected:Z

.field private final mHost:Ljava/lang/String;

.field private mReader:Ljava/io/BufferedReader;

.field private mSslContext:Ljavax/net/ssl/SSLContext;

.field private mUseMlsd:Z

.field private mUseTls:Z

.field private mWriter:Ljava/io/OutputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 604
    const-string v0, "^([-dlbcps])[rwxsStT-]{9}\\S*\\s+\\d+\\s+\\S+\\s+\\S+\\s+(\\d+)\\s+([A-Za-z]{3}\\s+\\d{1,2}\\s+(?:\\d{1,2}:\\d{2}|\\d{4}))\\s+(.*)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxFtpClient;->UNIX_LIST:Ljava/util/regex/Pattern;

    .line 608
    const-string v0, "^(\\d{2}-\\d{2}-\\d{2,4})\\s+(\\d{1,2}:\\d{2}\\s*[AaPp]?[Mm]?)\\s+(<DIR>|[\\d,]+)\\s+(.*)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxFtpClient;->DOS_LIST:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "host"    # Ljava/lang/String;

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpClient;->mUseTls:Z

    .line 85
    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpClient;->mUseMlsd:Z

    .line 93
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpClient;->mHost:Ljava/lang/String;

    .line 94
    return-void
.end method

.method private abortOr(Ljava/io/IOException;)Ljava/io/IOException;
    .locals 2
    .param p1, "e"    # Ljava/io/IOException;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 346
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFtpClient;->mAborted:Z

    if-eqz v0, :cond_0

    .line 347
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpClient;->drainReplyAfterAbort()V

    .line 348
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u5df2\u53d6\u6d88"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 346
    :cond_0
    throw p1
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxFtpClient;)Z
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxFtpClient;

    .line 41
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFtpClient;->mDataProtected:Z

    return v0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxFtpClient;Ljava/net/Socket;)Ljava/net/Socket;
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxFtpClient;
    .param p1, "x1"    # Ljava/net/Socket;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFtpClient;->wrapDataTls(Ljava/net/Socket;)Ljava/net/Socket;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Ljava/io/Closeable;)V
    .locals 0
    .param p0, "x0"    # Ljava/io/Closeable;

    .line 41
    invoke-static {p0}, Lcom/termux/app/ux/UxFtpClient;->closeQuietly(Ljava/io/Closeable;)V

    return-void
.end method

.method private attachStreams(Ljava/net/Socket;Z)V
    .locals 4
    .param p1, "socket"    # Ljava/net/Socket;
    .param p2, "buffered"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mReader:Ljava/io/BufferedReader;

    .line 168
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 169
    .local v0, "raw":Ljava/io/OutputStream;
    if-eqz p2, :cond_0

    new-instance v1, Ljava/io/BufferedOutputStream;

    invoke-direct {v1, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    iput-object v1, p0, Lcom/termux/app/ux/UxFtpClient;->mWriter:Ljava/io/OutputStream;

    .line 170
    return-void
.end method

.method private closeQuietly()V
    .locals 1

    .line 743
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControlTls:Ljavax/net/ssl/SSLSocket;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 744
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 745
    return-void
.end method

.method private static closeQuietly(Ljava/io/Closeable;)V
    .locals 1
    .param p0, "closeable"    # Ljava/io/Closeable;

    .line 748
    if-nez p0, :cond_0

    return-void

    .line 750
    :cond_0
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 753
    goto :goto_0

    .line 751
    :catch_0
    move-exception v0

    .line 754
    :goto_0
    return-void
.end method

.method private command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;
    .locals 1
    .param p1, "line"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 683
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFtpClient;->write(Ljava/lang/String;)V

    .line 684
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpClient;->readReply()Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v0

    return-object v0
.end method

.method private connect(ILjava/lang/String;Ljava/lang/String;ZZ)V
    .locals 7
    .param p1, "port"    # I
    .param p2, "user"    # Ljava/lang/String;
    .param p3, "password"    # Ljava/lang/String;
    .param p4, "secure"    # Z
    .param p5, "trustAll"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    .line 119
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    new-instance v1, Ljava/net/InetSocketAddress;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpClient;->mHost:Ljava/lang/String;

    invoke-direct {v1, v2, p1}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 120
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    const/16 v1, 0x7530

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 123
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxFtpClient;->attachStreams(Ljava/net/Socket;Z)V

    .line 125
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpClient;->readReply()Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v0

    .line 126
    .local v0, "greeting":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v2, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v2, v2, 0x64

    const/4 v3, 0x2

    if-ne v2, v3, :cond_8

    .line 130
    if-eqz p4, :cond_4

    .line 131
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/termux/app/ux/UxFtpClient;->mUseTls:Z

    .line 132
    const-string v4, "AUTH TLS"

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v4

    .line 133
    .local v4, "auth":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v5, v4, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    const/16 v6, 0xea

    if-eq v5, v6, :cond_2

    iget v5, v4, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    const/16 v6, 0x14e

    if-ne v5, v6, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    iget v2, v4, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v2, v2, 0x64

    const/4 v5, 0x5

    if-ne v2, v5, :cond_1

    .line 143
    iput-boolean v1, p0, Lcom/termux/app/ux/UxFtpClient;->mUseTls:Z

    goto :goto_1

    .line 145
    :cond_1
    iput-boolean v1, p0, Lcom/termux/app/ux/UxFtpClient;->mUseTls:Z

    goto :goto_1

    .line 134
    :cond_2
    :goto_0
    invoke-direct {p0, p5}, Lcom/termux/app/ux/UxFtpClient;->startTls(Z)V

    .line 136
    const-string v1, "PBSZ 0"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    .line 137
    const-string v1, "PROT P"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v1

    .line 138
    .local v1, "prot":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v5, v1, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v5, v5, 0x64

    if-ne v5, v3, :cond_3

    .line 140
    iput-boolean v2, p0, Lcom/termux/app/ux/UxFtpClient;->mDataProtected:Z

    .line 141
    .end local v1    # "prot":Lcom/termux/app/ux/UxFtpClient$Reply;
    nop

    .line 147
    .end local v4    # "auth":Lcom/termux/app/ux/UxFtpClient$Reply;
    :goto_1
    goto :goto_2

    .line 139
    .restart local v1    # "prot":Lcom/termux/app/ux/UxFtpClient$Reply;
    .restart local v4    # "auth":Lcom/termux/app/ux/UxFtpClient$Reply;
    :cond_3
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u670d\u52a1\u5668\u4e0d\u652f\u6301\u52a0\u5bc6\u6570\u636e\u8fde\u63a5\uff1a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v1, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 148
    .end local v1    # "prot":Lcom/termux/app/ux/UxFtpClient$Reply;
    .end local v4    # "auth":Lcom/termux/app/ux/UxFtpClient$Reply;
    :cond_4
    iput-boolean v1, p0, Lcom/termux/app/ux/UxFtpClient;->mUseTls:Z

    .line 151
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "USER "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v1

    .line 152
    .local v1, "userReply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v2, v1, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    const/16 v4, 0x14b

    const-string v5, "\u767b\u5f55\u5931\u8d25\uff1a"

    if-ne v2, v4, :cond_6

    .line 153
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PASS "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v2

    .line 154
    .local v2, "passReply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v4, v2, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v4, v4, 0x64

    if-ne v4, v3, :cond_5

    .end local v2    # "passReply":Lcom/termux/app/ux/UxFtpClient$Reply;
    goto :goto_3

    .line 155
    .restart local v2    # "passReply":Lcom/termux/app/ux/UxFtpClient$Reply;
    :cond_5
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v2, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 156
    .end local v2    # "passReply":Lcom/termux/app/ux/UxFtpClient$Reply;
    :cond_6
    iget v2, v1, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v2, v2, 0x64

    if-ne v2, v3, :cond_7

    :goto_3
    nop

    .line 161
    const-string v2, "OPTS UTF8 ON"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    .line 162
    const-string v2, "TYPE I"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    .line 163
    return-void

    .line 157
    :cond_7
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 127
    .end local v1    # "userReply":Lcom/termux/app/ux/UxFtpClient$Reply;
    :cond_8
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u670d\u52a1\u5668\u62d2\u7edd\u8fde\u63a5\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private copy(Ljava/io/InputStream;Ljava/io/OutputStream;JLcom/termux/app/ux/UxFtpClient$ProgressListener;)V
    .locals 17
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "out"    # Ljava/io/OutputStream;
    .param p3, "total"    # J
    .param p5, "listener"    # Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 524
    move-wide/from16 v0, p3

    move-object/from16 v2, p5

    const/high16 v3, 0x10000

    new-array v3, v3, [B

    .line 525
    .local v3, "buffer":[B
    const-wide/16 v4, 0x0

    .line 527
    .local v4, "done":J
    const-wide/16 v6, 0x0

    .line 528
    .local v6, "lastReport":J
    :cond_0
    :goto_0
    move-object/from16 v8, p1

    invoke-virtual {v8, v3}, Ljava/io/InputStream;->read([B)I

    move-result v9

    move v10, v9

    .local v10, "read":I
    if-lez v9, :cond_2

    .line 529
    move-object/from16 v9, p0

    iget-boolean v11, v9, Lcom/termux/app/ux/UxFtpClient;->mAborted:Z

    if-nez v11, :cond_1

    .line 530
    const/4 v11, 0x0

    move-object/from16 v12, p2

    invoke-virtual {v12, v3, v11, v10}, Ljava/io/OutputStream;->write([BII)V

    .line 531
    int-to-long v13, v10

    add-long/2addr v4, v13

    .line 533
    if-eqz v2, :cond_0

    sub-long v13, v4, v6

    const-wide/32 v15, 0x20000

    cmp-long v11, v13, v15

    if-ltz v11, :cond_0

    .line 534
    move-wide v6, v4

    .line 535
    invoke-interface {v2, v4, v5, v0, v1}, Lcom/termux/app/ux/UxFtpClient$ProgressListener;->onProgress(JJ)V

    goto :goto_0

    .line 529
    :cond_1
    move-object/from16 v12, p2

    new-instance v11, Ljava/io/IOException;

    const-string v13, "\u5df2\u53d6\u6d88"

    invoke-direct {v11, v13}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v11

    .line 538
    :cond_2
    move-object/from16 v9, p0

    move-object/from16 v12, p2

    if-eqz v2, :cond_3

    invoke-interface {v2, v4, v5, v0, v1}, Lcom/termux/app/ux/UxFtpClient$ProgressListener;->onProgress(JJ)V

    .line 539
    :cond_3
    return-void
.end method

.method private drainReplyAfterAbort()V
    .locals 3

    .line 352
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 354
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getSoTimeout()I

    move-result v0

    .line 355
    .local v0, "previous":I
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    const/16 v2, 0xbb8

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 357
    :try_start_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpClient;->readReply()Lcom/termux/app/ux/UxFtpClient$Reply;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 359
    :try_start_2
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 360
    nop

    .line 363
    .end local v0    # "previous":I
    goto :goto_0

    .line 359
    .restart local v0    # "previous":I
    :catchall_0
    move-exception v1

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    invoke-virtual {v2, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 360
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 361
    .end local v0    # "previous":I
    :catch_0
    move-exception v0

    .line 364
    :goto_0
    return-void

    .line 352
    :cond_1
    :goto_1
    return-void
.end method

.method public static open(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZ)Lcom/termux/app/ux/UxFtpClient;
    .locals 7
    .param p0, "host"    # Ljava/lang/String;
    .param p1, "port"    # I
    .param p2, "user"    # Ljava/lang/String;
    .param p3, "password"    # Ljava/lang/String;
    .param p4, "secure"    # Z
    .param p5, "trustAll"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    new-instance v0, Lcom/termux/app/ux/UxFtpClient;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxFtpClient;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    .line 108
    .local v1, "client":Lcom/termux/app/ux/UxFtpClient;
    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .end local p1    # "port":I
    .end local p2    # "user":Ljava/lang/String;
    .end local p3    # "password":Ljava/lang/String;
    .end local p4    # "secure":Z
    .end local p5    # "trustAll":Z
    .local v2, "port":I
    .local v3, "user":Ljava/lang/String;
    .local v4, "password":Ljava/lang/String;
    .local v5, "secure":Z
    .local v6, "trustAll":Z
    :try_start_0
    invoke-direct/range {v1 .. v6}, Lcom/termux/app/ux/UxFtpClient;->connect(ILjava/lang/String;Ljava/lang/String;ZZ)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 109
    return-object v1

    .line 110
    :catch_0
    move-exception v0

    move-object p1, v0

    .line 111
    .local p1, "e":Ljava/io/IOException;
    invoke-direct {v1}, Lcom/termux/app/ux/UxFtpClient;->closeQuietly()V

    .line 112
    throw p1
.end method

.method private openDataChannel()Lcom/termux/app/ux/UxFtpClient$DataChannel;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 438
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mHost:Ljava/lang/String;

    .line 440
    .local v0, "host":Ljava/lang/String;
    const-string v1, "PASV"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v1

    .line 441
    .local v1, "pasv":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v2, v1, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v2, v2, 0x64

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eq v2, v4, :cond_1

    .line 443
    const-string v2, "EPSV"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v2

    .line 444
    .local v2, "epsv":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v5, v2, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v5, v5, 0x64

    if-ne v5, v4, :cond_0

    .line 446
    iget-object v4, v2, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-static {v4}, Lcom/termux/app/ux/UxFtpClient;->parseEpsvPort(Ljava/lang/String;)I

    move-result v2

    .line 447
    .local v2, "port":I
    goto :goto_0

    .line 445
    .local v2, "epsv":Lcom/termux/app/ux/UxFtpClient$Reply;
    :cond_0
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u670d\u52a1\u5668\u4e0d\u63a5\u53d7\u88ab\u52a8\u6a21\u5f0f\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 448
    .end local v2    # "epsv":Lcom/termux/app/ux/UxFtpClient$Reply;
    :cond_1
    iget-object v2, v1, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-static {v2}, Lcom/termux/app/ux/UxFtpClient;->parsePasv(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 449
    .local v2, "hostAndPort":[Ljava/lang/String;
    if-eqz v2, :cond_4

    .line 451
    const/4 v4, 0x1

    aget-object v4, v2, v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 454
    .local v4, "port":I
    aget-object v5, v2, v3

    .line 455
    .local v5, "announced":Ljava/lang/String;
    if-eqz v5, :cond_2

    const-string v6, "0.0.0.0"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    .line 456
    move-object v0, v5

    move v2, v4

    goto :goto_0

    .line 459
    .end local v2    # "hostAndPort":[Ljava/lang/String;
    .end local v5    # "announced":Ljava/lang/String;
    :cond_2
    move v2, v4

    .end local v4    # "port":I
    .local v2, "port":I
    :goto_0
    if-lez v2, :cond_3

    const v4, 0xffff

    if-gt v2, v4, :cond_3

    .line 462
    new-instance v4, Ljava/net/Socket;

    invoke-direct {v4}, Ljava/net/Socket;-><init>()V

    .line 464
    .local v4, "socket":Ljava/net/Socket;
    :try_start_0
    new-instance v5, Ljava/net/InetSocketAddress;

    invoke-direct {v5, v0, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v6, 0x3a98

    invoke-virtual {v4, v5, v6}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 466
    invoke-virtual {v4, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 469
    new-instance v3, Lcom/termux/app/ux/UxFtpClient$DataChannel;

    const/4 v5, 0x0

    invoke-direct {v3, p0, v5}, Lcom/termux/app/ux/UxFtpClient$DataChannel;-><init>(Lcom/termux/app/ux/UxFtpClient;Lcom/termux/app/ux/UxFtpClient$1;)V

    .line 470
    .local v3, "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    iput-object v4, v3, Lcom/termux/app/ux/UxFtpClient$DataChannel;->socket:Ljava/net/Socket;

    .line 471
    new-instance v5, Ljava/io/BufferedInputStream;

    invoke-virtual {v4}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    const/high16 v7, 0x10000

    invoke-direct {v5, v6, v7}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    iput-object v5, v3, Lcom/termux/app/ux/UxFtpClient$DataChannel;->input:Ljava/io/InputStream;

    .line 472
    new-instance v5, Ljava/io/BufferedOutputStream;

    invoke-virtual {v4}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    invoke-direct {v5, v6, v7}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    iput-object v5, v3, Lcom/termux/app/ux/UxFtpClient$DataChannel;->output:Ljava/io/OutputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 473
    return-object v3

    .line 474
    .end local v3    # "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    :catch_0
    move-exception v3

    .line 475
    .local v3, "e":Ljava/io/IOException;
    invoke-static {v4}, Lcom/termux/app/ux/UxFtpClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 476
    throw v3

    .line 460
    .end local v3    # "e":Ljava/io/IOException;
    .end local v4    # "socket":Ljava/net/Socket;
    :cond_3
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u670d\u52a1\u5668\u8fd4\u56de\u4e86\u65e0\u6548\u7684\u6570\u636e\u7aef\u53e3\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 450
    .local v2, "hostAndPort":[Ljava/lang/String;
    :cond_4
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u65e0\u6cd5\u89e3\u6790\u88ab\u52a8\u6a21\u5f0f\u5e94\u7b54\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private static parseEpsvPort(Ljava/lang/String;)I
    .locals 5
    .param p0, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 512
    const-string v0, "\\(\\|{3}(\\d+)\\|"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 513
    .local v0, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 516
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    .line 517
    :catch_0
    move-exception v1

    .line 518
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u65e0\u6548\u7684 EPSV \u7aef\u53e3\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 514
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e0\u6cd5\u89e3\u6790 EPSV \u5e94\u7b54\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static parseListLine(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Entry;
    .locals 15
    .param p0, "line"    # Ljava/lang/String;

    .line 614
    sget-object v0, Lcom/termux/app/ux/UxFtpClient;->UNIX_LIST:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 615
    .local v1, "unix":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const-string v2, ".."

    const-string v3, "."

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x0

    if-eqz v0, :cond_3

    .line 616
    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 618
    .local v0, "name":Ljava/lang/String;
    const-string v4, " -> "

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 619
    .local v4, "arrow":I
    if-lez v4, :cond_0

    const/4 v7, 0x0

    invoke-virtual {v0, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_0
    move-object v8, v0

    .line 620
    .end local v0    # "name":Ljava/lang/String;
    .local v8, "name":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 622
    :cond_1
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "d"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 623
    .local v9, "directory":Z
    const-wide/16 v2, 0x0

    .line 624
    .local v2, "size":J
    const/4 v0, 0x2

    :try_start_0
    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v2, v6

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    move-wide v10, v2

    .line 625
    .end local v2    # "size":J
    .local v10, "size":J
    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->parseUnixTime(Ljava/lang/String;)J

    move-result-wide v12

    .line 626
    .local v12, "modified":J
    new-instance v7, Lcom/termux/app/ux/UxFtpClient$Entry;

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxFtpClient$Entry;-><init>(Ljava/lang/String;ZJJ)V

    return-object v7

    .line 620
    .end local v9    # "directory":Z
    .end local v10    # "size":J
    .end local v12    # "modified":J
    :cond_2
    :goto_1
    return-object v6

    .line 629
    .end local v4    # "arrow":I
    .end local v8    # "name":Ljava/lang/String;
    :cond_3
    sget-object v0, Lcom/termux/app/ux/UxFtpClient;->DOS_LIST:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 630
    .local v7, "dos":Ljava/util/regex/Matcher;
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 631
    invoke-virtual {v7, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 632
    .local v9, "name":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    .line 633
    :cond_4
    invoke-virtual {v7, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "<DIR>"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    .line 634
    .local v10, "directory":Z
    const-wide/16 v2, 0x0

    .line 635
    .restart local v2    # "size":J
    if-nez v10, :cond_5

    .line 636
    :try_start_1
    invoke-virtual {v7, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, ","

    const-string v5, ""

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-wide v2, v4

    move-wide v11, v2

    goto :goto_2

    :catch_1
    move-exception v0

    .line 638
    :cond_5
    move-wide v11, v2

    .end local v2    # "size":J
    .local v11, "size":J
    :goto_2
    new-instance v8, Lcom/termux/app/ux/UxFtpClient$Entry;

    const-wide/16 v13, 0x0

    invoke-direct/range {v8 .. v14}, Lcom/termux/app/ux/UxFtpClient$Entry;-><init>(Ljava/lang/String;ZJJ)V

    return-object v8

    .line 632
    .end local v10    # "directory":Z
    .end local v11    # "size":J
    :cond_6
    :goto_3
    return-object v6

    .line 641
    .end local v9    # "name":Ljava/lang/String;
    :cond_7
    return-object v6
.end method

.method private static parseMlsdLine(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Entry;
    .locals 19
    .param p0, "line"    # Ljava/lang/String;

    .line 559
    move-object/from16 v1, p0

    const/16 v0, 0x20

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 560
    .local v2, "space":I
    const/4 v3, 0x0

    if-gtz v2, :cond_0

    return-object v3

    .line 561
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 562
    .local v5, "facts":Ljava/lang/String;
    add-int/lit8 v0, v2, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 563
    .local v7, "name":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "."

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, ".."

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object/from16 v16, v3

    goto/16 :goto_5

    .line 565
    :cond_1
    const/4 v0, 0x0

    .line 566
    .local v0, "directory":Z
    const-wide/16 v8, 0x0

    .line 567
    .local v8, "size":J
    const-wide/16 v10, 0x0

    .line 568
    .local v10, "modified":J
    const-string v6, ";"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v12, v6

    move-wide v13, v10

    const/4 v11, 0x0

    move-wide v9, v8

    move v8, v0

    .end local v0    # "directory":Z
    .end local v10    # "modified":J
    .local v8, "directory":Z
    .local v9, "size":J
    .local v13, "modified":J
    :goto_0
    if-ge v11, v12, :cond_6

    aget-object v15, v6, v11

    .line 569
    .local v15, "fact":Ljava/lang/String;
    const/16 v0, 0x3d

    move-object/from16 v16, v3

    invoke-virtual {v15, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 570
    .local v3, "equals":I
    if-gtz v3, :cond_2

    goto/16 :goto_4

    .line 571
    :cond_2
    invoke-virtual {v15, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 572
    .local v4, "key":Ljava/lang/String;
    add-int/lit8 v0, v3, 0x1

    invoke-virtual {v15, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 573
    .local v1, "value":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_3
    goto :goto_1

    :sswitch_0
    const-string v0, "type"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_2

    :sswitch_1
    const-string v0, "size"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_2

    :sswitch_2
    const-string v0, "modify"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    goto :goto_2

    :goto_1
    const/4 v0, -0x1

    :goto_2
    packed-switch v0, :pswitch_data_0

    goto :goto_4

    .line 583
    :pswitch_0
    invoke-static {v1}, Lcom/termux/app/ux/UxFtpClient;->parseMlsdTime(Ljava/lang/String;)J

    move-result-wide v13

    .line 584
    goto :goto_4

    .line 580
    :pswitch_1
    :try_start_0
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v17
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-wide/from16 v9, v17

    .end local v9    # "size":J
    .local v17, "size":J
    goto :goto_4

    .end local v17    # "size":J
    .restart local v9    # "size":J
    :catch_0
    move-exception v0

    .line 581
    goto :goto_4

    .line 576
    :pswitch_2
    const-string v0, "cdir"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "pdir"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    .line 577
    :cond_4
    const-string v0, "dir"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    .line 578
    .end local v8    # "directory":Z
    .restart local v0    # "directory":Z
    move v8, v0

    goto :goto_4

    .line 576
    .end local v0    # "directory":Z
    .restart local v8    # "directory":Z
    :cond_5
    :goto_3
    return-object v16

    .line 568
    .end local v1    # "value":Ljava/lang/String;
    .end local v3    # "equals":I
    .end local v4    # "key":Ljava/lang/String;
    .end local v15    # "fact":Ljava/lang/String;
    :goto_4
    add-int/lit8 v11, v11, 0x1

    const/4 v4, 0x0

    move-object/from16 v1, p0

    move-object/from16 v3, v16

    goto :goto_0

    .line 589
    :cond_6
    new-instance v6, Lcom/termux/app/ux/UxFtpClient$Entry;

    move-wide v11, v13

    .end local v13    # "modified":J
    .local v11, "modified":J
    invoke-direct/range {v6 .. v12}, Lcom/termux/app/ux/UxFtpClient$Entry;-><init>(Ljava/lang/String;ZJJ)V

    return-object v6

    .line 563
    .end local v8    # "directory":Z
    .end local v9    # "size":J
    .end local v11    # "modified":J
    :cond_7
    move-object/from16 v16, v3

    :goto_5
    return-object v16

    :sswitch_data_0
    .sparse-switch
        -0x3fb48746 -> :sswitch_2
        0x35e001 -> :sswitch_1
        0x368f3a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static parseMlsdTime(Ljava/lang/String;)J
    .locals 7
    .param p0, "value"    # Ljava/lang/String;

    .line 594
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xe

    if-le v0, v2, :cond_0

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p0

    .line 596
    .local v0, "digits":Ljava/lang/String;
    :goto_0
    const-wide/16 v2, 0x0

    :try_start_0
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "yyyyMMddHHmmss"

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 597
    .local v4, "format":Ljava/text/SimpleDateFormat;
    new-instance v5, Ljava/text/ParsePosition;

    invoke-direct {v5, v1}, Ljava/text/ParsePosition;-><init>(I)V

    invoke-virtual {v4, v0, v5}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;

    move-result-object v1

    .line 598
    .local v1, "date":Ljava/util/Date;
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return-wide v2

    .line 599
    .end local v1    # "date":Ljava/util/Date;
    .end local v4    # "format":Ljava/text/SimpleDateFormat;
    :catch_0
    move-exception v1

    .line 600
    .local v1, "e":Ljava/lang/Exception;
    return-wide v2
.end method

.method private static parsePasv(Ljava/lang/String;)[Ljava/lang/String;
    .locals 5
    .param p0, "text"    # Ljava/lang/String;

    .line 497
    const-string v0, "."

    const-string v1, "\\((\\d+),(\\d+),(\\d+),(\\d+),(\\d+),(\\d+)\\)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 498
    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 499
    .local v1, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    .line 501
    :cond_0
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 502
    const/4 v4, 0x3

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 503
    .local v0, "host":Ljava/lang/String;
    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    mul-int/lit16 v2, v2, 0x100

    const/4 v4, 0x6

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v2, v4

    .line 504
    .local v2, "port":I
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    .line 505
    .end local v0    # "host":Ljava/lang/String;
    .end local v2    # "port":I
    :catch_0
    move-exception v0

    .line 506
    .local v0, "e":Ljava/lang/NumberFormatException;
    return-object v3
.end method

.method private static parseUnixTime(Ljava/lang/String;)J
    .locals 10
    .param p0, "value"    # Ljava/lang/String;

    .line 645
    const-string v0, "MMM d HH:mm"

    const-string v1, "MMM d yyyy"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_2

    aget-object v3, v0, v2

    .line 647
    .local v3, "pattern":Ljava/lang/String;
    :try_start_0
    new-instance v4, Ljava/text/SimpleDateFormat;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v3, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 648
    .local v4, "format":Ljava/text/SimpleDateFormat;
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "\\s+"

    const-string v7, " "

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/text/ParsePosition;

    invoke-direct {v6, v1}, Ljava/text/ParsePosition;-><init>(I)V

    invoke-virtual {v4, v5, v6}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;

    move-result-object v5

    .line 649
    .local v5, "date":Ljava/util/Date;
    if-eqz v5, :cond_1

    .line 652
    const-string v6, "HH:mm"

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 653
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    .line 654
    .local v6, "now":Ljava/util/Calendar;
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    .line 655
    .local v7, "parsed":Ljava/util/Calendar;
    invoke-virtual {v7, v5}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 656
    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Ljava/util/Calendar;->get(I)I

    move-result v9

    invoke-virtual {v7, v8, v9}, Ljava/util/Calendar;->set(II)V

    .line 657
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    return-wide v0

    .line 659
    .end local v6    # "now":Ljava/util/Calendar;
    .end local v7    # "parsed":Ljava/util/Calendar;
    :cond_0
    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 663
    .end local v4    # "format":Ljava/text/SimpleDateFormat;
    .end local v5    # "date":Ljava/util/Date;
    :cond_1
    goto :goto_1

    .line 661
    :catch_0
    move-exception v4

    .line 645
    .end local v3    # "pattern":Ljava/lang/String;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 665
    :cond_2
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private readListing(Ljava/io/InputStream;Z)Ljava/util/List;
    .locals 4
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "mlsd"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Z)",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxFtpClient$Entry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 546
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 547
    .local v0, "entries":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpClient$Entry;>;"
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 549
    .local v1, "reader":Ljava/io/BufferedReader;
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "line":Ljava/lang/String;
    if-eqz v2, :cond_3

    .line 550
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 551
    :cond_0
    if-eqz p2, :cond_1

    invoke-static {v3}, Lcom/termux/app/ux/UxFtpClient;->parseMlsdLine(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Entry;

    move-result-object v2

    goto :goto_1

    :cond_1
    invoke-static {v3}, Lcom/termux/app/ux/UxFtpClient;->parseListLine(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Entry;

    move-result-object v2

    .line 552
    .local v2, "entry":Lcom/termux/app/ux/UxFtpClient$Entry;
    :goto_1
    if-eqz v2, :cond_2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 553
    .end local v2    # "entry":Lcom/termux/app/ux/UxFtpClient$Entry;
    :cond_2
    goto :goto_0

    .line 554
    :cond_3
    return-object v0
.end method

.method private readReply()Lcom/termux/app/ux/UxFtpClient$Reply;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 695
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mReader:Ljava/io/BufferedReader;

    if-eqz v0, :cond_7

    .line 696
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mReader:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 697
    .local v0, "line":Ljava/lang/String;
    if-eqz v0, :cond_6

    .line 698
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "\u65e0\u6cd5\u8bc6\u522b\u7684\u5e94\u7b54\uff1a"

    const/4 v3, 0x3

    if-lt v1, v3, :cond_5

    .line 702
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 705
    .local v2, "code":I
    nop

    .line 707
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    const-string v6, ""

    const/4 v7, 0x4

    if-le v5, v7, :cond_0

    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_0
    move-object v5, v6

    :goto_0
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 708
    .local v4, "text":Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v3, :cond_4

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v8, 0x2d

    if-ne v5, v8, :cond_4

    .line 709
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 711
    .local v1, "terminator":Ljava/lang/String;
    :goto_1
    iget-object v3, p0, Lcom/termux/app/ux/UxFtpClient;->mReader:Ljava/io/BufferedReader;

    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 712
    .local v3, "next":Ljava/lang/String;
    if-nez v3, :cond_1

    goto :goto_2

    .line 713
    :cond_1
    invoke-virtual {v3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/16 v8, 0xa

    if-eqz v5, :cond_3

    .line 714
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    if-le v8, v7, :cond_2

    invoke-virtual {v3, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    :cond_2
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 715
    goto :goto_2

    .line 717
    :cond_3
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 718
    .end local v3    # "next":Ljava/lang/String;
    goto :goto_1

    .line 720
    .end local v1    # "terminator":Ljava/lang/String;
    :cond_4
    :goto_2
    new-instance v1, Lcom/termux/app/ux/UxFtpClient$Reply;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/termux/app/ux/UxFtpClient$Reply;-><init>(ILjava/lang/String;)V

    return-object v1

    .line 703
    .end local v2    # "code":I
    .end local v4    # "text":Ljava/lang/StringBuilder;
    :catch_0
    move-exception v1

    .line 704
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 698
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :cond_5
    new-instance v1, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 697
    :cond_6
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u670d\u52a1\u5668\u65ad\u5f00\u4e86\u8fde\u63a5"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 695
    .end local v0    # "line":Ljava/lang/String;
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u8fde\u63a5\u5df2\u5173\u95ed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private startTls(Z)V
    .locals 6
    .param p1, "trustAll"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 174
    :try_start_0
    const-string v0, "TLS"

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mSslContext:Ljavax/net/ssl/SSLContext;

    .line 175
    const/4 v0, 0x0

    .line 176
    .local v0, "trustManagers":[Ljavax/net/ssl/TrustManager;
    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 177
    new-array v2, v1, [Ljavax/net/ssl/TrustManager;

    new-instance v3, Lcom/termux/app/ux/UxFtpClient$1;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxFtpClient$1;-><init>(Lcom/termux/app/ux/UxFtpClient;)V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    move-object v0, v2

    .line 183
    :cond_0
    iget-object v2, p0, Lcom/termux/app/ux/UxFtpClient;->mSslContext:Ljavax/net/ssl/SSLContext;

    new-instance v3, Ljava/security/SecureRandom;

    invoke-direct {v3}, Ljava/security/SecureRandom;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v0, v3}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 185
    iget-object v2, p0, Lcom/termux/app/ux/UxFtpClient;->mSslContext:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v2}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    iget-object v4, p0, Lcom/termux/app/ux/UxFtpClient;->mHost:Ljava/lang/String;

    iget-object v5, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    .line 186
    invoke-virtual {v5}, Ljava/net/Socket;->getPort()I

    move-result v5

    invoke-virtual {v2, v3, v4, v5, v1}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object v2

    check-cast v2, Ljavax/net/ssl/SSLSocket;

    .line 187
    .local v2, "ssl":Ljavax/net/ssl/SSLSocket;
    invoke-virtual {v2, v1}, Ljavax/net/ssl/SSLSocket;->setUseClientMode(Z)V

    .line 188
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 190
    iput-object v2, p0, Lcom/termux/app/ux/UxFtpClient;->mControlTls:Ljavax/net/ssl/SSLSocket;

    .line 191
    iput-object v2, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    .line 192
    iget-object v3, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    const/16 v4, 0x7530

    invoke-virtual {v3, v4}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 193
    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxFtpClient;->attachStreams(Ljava/net/Socket;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 198
    .end local v0    # "trustManagers":[Ljavax/net/ssl/TrustManager;
    .end local v2    # "ssl":Ljavax/net/ssl/SSLSocket;
    nop

    .line 199
    return-void

    .line 196
    :catch_0
    move-exception v0

    .line 197
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TLS \u63e1\u624b\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 194
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 195
    .local v0, "e":Ljava/io/IOException;
    throw v0
.end method

.method private wrapDataTls(Ljava/net/Socket;)Ljava/net/Socket;
    .locals 4
    .param p1, "plain"    # Ljava/net/Socket;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 485
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mSslContext:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpClient;->mHost:Ljava/lang/String;

    .line 486
    invoke-virtual {p1}, Ljava/net/Socket;->getPort()I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {v0, p1, v1, v2, v3}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/SSLSocket;

    .line 487
    .local v0, "ssl":Ljavax/net/ssl/SSLSocket;
    invoke-virtual {v0, v3}, Ljavax/net/ssl/SSLSocket;->setUseClientMode(Z)V

    .line 488
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->startHandshake()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 489
    return-object v0

    .line 490
    .end local v0    # "ssl":Ljavax/net/ssl/SSLSocket;
    :catch_0
    move-exception v0

    .line 491
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6570\u636e\u8fde\u63a5\u52a0\u5bc6\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private write(Ljava/lang/String;)V
    .locals 3
    .param p1, "line"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 688
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mWriter:Ljava/io/OutputStream;

    if-eqz v0, :cond_0

    .line 689
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mWriter:Ljava/io/OutputStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\r\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 690
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mWriter:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 691
    return-void

    .line 688
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u8fde\u63a5\u5df2\u5173\u95ed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public abort()V
    .locals 1

    .line 336
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpClient;->mAborted:Z

    .line 337
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mActiveChannel:Lcom/termux/app/ux/UxFtpClient$DataChannel;

    .line 338
    .local v0, "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->closeSocketOnly()V

    .line 339
    :cond_0
    return-void
.end method

.method public close()V
    .locals 1

    .line 725
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mWriter:Ljava/io/OutputStream;

    if-eqz v0, :cond_0

    .line 727
    :try_start_0
    const-string v0, "QUIT"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->write(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 730
    goto :goto_0

    .line 728
    :catch_0
    move-exception v0

    .line 732
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mWriter:Ljava/io/OutputStream;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 733
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mReader:Ljava/io/BufferedReader;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 734
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControlTls:Ljavax/net/ssl/SSLSocket;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 735
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 736
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mWriter:Ljava/io/OutputStream;

    .line 737
    iput-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mReader:Ljava/io/BufferedReader;

    .line 738
    iput-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControlTls:Ljavax/net/ssl/SSLSocket;

    .line 739
    iput-object v0, p0, Lcom/termux/app/ux/UxFtpClient;->mControl:Ljava/net/Socket;

    .line 740
    return-void
.end method

.method public cwd(Ljava/lang/String;)V
    .locals 4
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CWD "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v0

    .line 218
    .local v0, "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v1, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v1, v1, 0x64

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 220
    return-void

    .line 219
    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e0\u6cd5\u8fdb\u5165\u76ee\u5f55\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public deleteDirectory(Ljava/lang/String;)V
    .locals 4
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RMD "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v0

    .line 236
    .local v0, "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v1, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v1, v1, 0x64

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 238
    return-void

    .line 237
    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5220\u9664\u76ee\u5f55\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public deleteFile(Ljava/lang/String;)V
    .locals 4
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DELE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v0

    .line 230
    .local v0, "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v1, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v1, v1, 0x64

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 232
    return-void

    .line 231
    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5220\u9664\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public download(Ljava/lang/String;Ljava/io/OutputStream;JLcom/termux/app/ux/UxFtpClient$ProgressListener;)V
    .locals 9
    .param p1, "remotePath"    # Ljava/lang/String;
    .param p2, "out"    # Ljava/io/OutputStream;
    .param p3, "expectedSize"    # J
    .param p5, "listener"    # Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 286
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpClient;->mAborted:Z

    .line 287
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpClient;->openDataChannel()Lcom/termux/app/ux/UxFtpClient$DataChannel;

    move-result-object v1

    .line 288
    .local v1, "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    iput-object v1, p0, Lcom/termux/app/ux/UxFtpClient;->mActiveChannel:Lcom/termux/app/ux/UxFtpClient$DataChannel;

    .line 290
    const/4 v2, 0x0

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RETR "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v0

    .line 291
    .local v0, "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v3, v3, 0x64
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x1

    if-eq v3, v4, :cond_1

    :try_start_1
    iget v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v3, v3, 0x64

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    goto :goto_0

    .line 292
    :cond_0
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u4e0b\u8f7d\u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v1    # "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    .end local p1    # "remotePath":Ljava/lang/String;
    .end local p2    # "out":Ljava/io/OutputStream;
    .end local p3    # "expectedSize":J
    .end local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    throw v3
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 301
    .end local v0    # "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    .restart local v1    # "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    .restart local p1    # "remotePath":Ljava/lang/String;
    .restart local p2    # "out":Ljava/io/OutputStream;
    .restart local p3    # "expectedSize":J
    .restart local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    :catchall_0
    move-exception v0

    move-object v3, p0

    move-object v5, p2

    move-wide v6, p3

    move-object v8, p5

    goto :goto_2

    .line 298
    :catch_0
    move-exception v0

    move-object v3, p0

    move-object v5, p2

    move-wide v6, p3

    move-object v8, p5

    goto :goto_1

    .line 294
    .restart local v0    # "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    :cond_1
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->startTls()V

    .line 295
    iget-object v4, v1, Lcom/termux/app/ux/UxFtpClient$DataChannel;->input:Ljava/io/InputStream;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v3, p0

    move-object v5, p2

    move-wide v6, p3

    move-object v8, p5

    .end local p2    # "out":Ljava/io/OutputStream;
    .end local p3    # "expectedSize":J
    .end local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .local v5, "out":Ljava/io/OutputStream;
    .local v6, "expectedSize":J
    .local v8, "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    :try_start_3
    invoke-direct/range {v3 .. v8}, Lcom/termux/app/ux/UxFtpClient;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;JLcom/termux/app/ux/UxFtpClient$ProgressListener;)V

    .line 296
    invoke-virtual {v5}, Ljava/io/OutputStream;->flush()V

    .line 297
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpClient;->readReply()Lcom/termux/app/ux/UxFtpClient$Reply;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 301
    nop

    .end local v0    # "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iput-object v2, v3, Lcom/termux/app/ux/UxFtpClient;->mActiveChannel:Lcom/termux/app/ux/UxFtpClient$DataChannel;

    .line 302
    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->close()V

    .line 303
    nop

    .line 304
    return-void

    .line 298
    :catch_1
    move-exception v0

    goto :goto_1

    .line 301
    .end local v5    # "out":Ljava/io/OutputStream;
    .end local v6    # "expectedSize":J
    .end local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .restart local p2    # "out":Ljava/io/OutputStream;
    .restart local p3    # "expectedSize":J
    .restart local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    :catchall_1
    move-exception v0

    move-object v3, p0

    move-object v5, p2

    move-wide v6, p3

    move-object v8, p5

    .end local p2    # "out":Ljava/io/OutputStream;
    .end local p3    # "expectedSize":J
    .end local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .restart local v5    # "out":Ljava/io/OutputStream;
    .restart local v6    # "expectedSize":J
    .restart local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    goto :goto_2

    .line 298
    .end local v5    # "out":Ljava/io/OutputStream;
    .end local v6    # "expectedSize":J
    .end local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .restart local p2    # "out":Ljava/io/OutputStream;
    .restart local p3    # "expectedSize":J
    .restart local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    :catch_2
    move-exception v0

    move-object v3, p0

    move-object v5, p2

    move-wide v6, p3

    move-object v8, p5

    .line 299
    .end local p2    # "out":Ljava/io/OutputStream;
    .end local p3    # "expectedSize":J
    .end local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .local v0, "e":Ljava/io/IOException;
    .restart local v5    # "out":Ljava/io/OutputStream;
    .restart local v6    # "expectedSize":J
    .restart local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    :goto_1
    :try_start_4
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->abortOr(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p2

    .end local v1    # "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    .end local v5    # "out":Ljava/io/OutputStream;
    .end local v6    # "expectedSize":J
    .end local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .end local p1    # "remotePath":Ljava/lang/String;
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 301
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v1    # "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    .restart local v5    # "out":Ljava/io/OutputStream;
    .restart local v6    # "expectedSize":J
    .restart local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .restart local p1    # "remotePath":Ljava/lang/String;
    :catchall_2
    move-exception v0

    :goto_2
    iput-object v2, v3, Lcom/termux/app/ux/UxFtpClient;->mActiveChannel:Lcom/termux/app/ux/UxFtpClient$DataChannel;

    .line 302
    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->close()V

    .line 303
    throw v0
.end method

.method public list(Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxFtpClient$Entry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, ""

    .line 254
    .local v0, "argument":Ljava/lang/String;
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpClient;->openDataChannel()Lcom/termux/app/ux/UxFtpClient$DataChannel;

    move-result-object v1

    .line 257
    .local v1, "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v3, p0, Lcom/termux/app/ux/UxFtpClient;->mUseMlsd:Z

    if-eqz v3, :cond_2

    const-string v3, "MLSD"

    goto :goto_2

    :cond_2
    const-string v3, "LIST"

    :goto_2
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v2

    .line 258
    .local v2, "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget-boolean v3, p0, Lcom/termux/app/ux/UxFtpClient;->mUseMlsd:Z

    if-eqz v3, :cond_5

    iget v3, v2, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    const/16 v4, 0x1f4

    if-eq v3, v4, :cond_3

    iget v3, v2, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    const/16 v4, 0x1f6

    if-eq v3, v4, :cond_3

    iget v3, v2, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    const/16 v4, 0x1f8

    if-ne v3, v4, :cond_5

    .line 260
    :cond_3
    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->discard()V

    .line 261
    const/4 v1, 0x0

    .line 262
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/termux/app/ux/UxFtpClient;->mUseMlsd:Z

    .line 263
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxFtpClient;->list(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 275
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->close()V

    .line 263
    :cond_4
    return-object v3

    .line 265
    :cond_5
    :try_start_1
    iget v3, v2, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v3, v3, 0x64

    const/4 v4, 0x1

    if-ne v3, v4, :cond_7

    .line 266
    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->startTls()V

    .line 267
    iget-object v3, v1, Lcom/termux/app/ux/UxFtpClient$DataChannel;->input:Ljava/io/InputStream;

    iget-boolean v4, p0, Lcom/termux/app/ux/UxFtpClient;->mUseMlsd:Z

    invoke-direct {p0, v3, v4}, Lcom/termux/app/ux/UxFtpClient;->readListing(Ljava/io/InputStream;Z)Ljava/util/List;

    move-result-object v3

    .line 268
    .local v3, "entries":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpClient$Entry;>;"
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpClient;->readReply()Lcom/termux/app/ux/UxFtpClient$Reply;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 269
    nop

    .line 275
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->close()V

    .line 269
    :cond_6
    return-object v3

    .line 272
    .end local v3    # "entries":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpClient$Entry;>;"
    :cond_7
    :try_start_2
    iget v3, v2, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v3, v3, 0x64

    const/4 v4, 0x2

    if-ne v3, v4, :cond_9

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 275
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->close()V

    .line 272
    :cond_8
    return-object v3

    .line 273
    :cond_9
    :try_start_3
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8bfb\u53d6\u76ee\u5f55\u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v2, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "argument":Ljava/lang/String;
    .end local v1    # "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    .end local p1    # "path":Ljava/lang/String;
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 275
    .end local v2    # "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    .restart local v0    # "argument":Ljava/lang/String;
    .restart local v1    # "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    .restart local p1    # "path":Ljava/lang/String;
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->close()V

    .line 276
    :cond_a
    throw v2
.end method

.method public mkdir(Ljava/lang/String;)V
    .locals 4
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MKD "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v0

    .line 224
    .local v0, "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v1, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v1, v1, 0x64

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 226
    return-void

    .line 225
    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65b0\u5efa\u76ee\u5f55\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public pwd()Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 207
    const-string v0, "PWD"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v0

    .line 208
    .local v0, "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v1, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v1, v1, 0x64

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    const-string v1, "/"

    return-object v1

    .line 210
    :cond_0
    iget-object v1, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    const/16 v2, 0x22

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 211
    .local v1, "first":I
    iget-object v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 212
    .local v2, "last":I
    if-ltz v1, :cond_1

    if-le v2, v1, :cond_1

    iget-object v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 213
    :cond_1
    iget-object v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    return-object v3
.end method

.method public rename(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "from"    # Ljava/lang/String;
    .param p2, "to"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RNFR "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v0

    .line 243
    .local v0, "first":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v1, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v1, v1, 0x64

    const-string v2, "\u91cd\u547d\u540d\u5931\u8d25\uff1a"

    const/4 v3, 0x2

    if-eq v1, v3, :cond_1

    iget v1, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v1, v1, 0x64

    const/4 v4, 0x3

    if-ne v1, v4, :cond_0

    goto :goto_0

    .line 244
    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 245
    :cond_1
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RNTO "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v1

    .line 246
    .local v1, "second":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v4, v1, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v4, v4, 0x64

    if-ne v4, v3, :cond_2

    .line 248
    return-void

    .line 247
    :cond_2
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v1, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public size(Ljava/lang/String;)J
    .locals 6
    .param p1, "remotePath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SIZE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v0

    .line 369
    .local v0, "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v1, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v1, v1, 0x64

    const/4 v2, 0x2

    const-wide/16 v3, -0x1

    if-eq v1, v2, :cond_0

    return-wide v3

    .line 371
    :cond_0
    :try_start_0
    iget-object v1, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "[^0-9].*$"

    const-string v5, ""

    invoke-virtual {v1, v2, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v1

    .line 372
    :catch_0
    move-exception v1

    .line 373
    .local v1, "e":Ljava/lang/Exception;
    return-wide v3
.end method

.method public upload(Ljava/lang/String;Ljava/io/InputStream;JLcom/termux/app/ux/UxFtpClient$ProgressListener;)V
    .locals 9
    .param p1, "remotePath"    # Ljava/lang/String;
    .param p2, "in"    # Ljava/io/InputStream;
    .param p3, "totalSize"    # J
    .param p5, "listener"    # Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 309
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpClient;->mAborted:Z

    .line 310
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpClient;->openDataChannel()Lcom/termux/app/ux/UxFtpClient$DataChannel;

    move-result-object v1

    .line 311
    .local v1, "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    iput-object v1, p0, Lcom/termux/app/ux/UxFtpClient;->mActiveChannel:Lcom/termux/app/ux/UxFtpClient$DataChannel;

    .line 313
    const/4 v2, 0x0

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "STOR "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->command(Ljava/lang/String;)Lcom/termux/app/ux/UxFtpClient$Reply;

    move-result-object v0

    .line 314
    .local v0, "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iget v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v3, v3, 0x64
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x1

    if-eq v3, v4, :cond_1

    :try_start_1
    iget v3, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->code:I

    div-int/lit8 v3, v3, 0x64

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    goto :goto_0

    .line 315
    :cond_0
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u4e0a\u4f20\u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/termux/app/ux/UxFtpClient$Reply;->text:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v1    # "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    .end local p1    # "remotePath":Ljava/lang/String;
    .end local p2    # "in":Ljava/io/InputStream;
    .end local p3    # "totalSize":J
    .end local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    throw v3
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 326
    .end local v0    # "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    .restart local v1    # "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    .restart local p1    # "remotePath":Ljava/lang/String;
    .restart local p2    # "in":Ljava/io/InputStream;
    .restart local p3    # "totalSize":J
    .restart local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    :catchall_0
    move-exception v0

    move-object v3, p0

    move-object v4, p2

    move-wide v6, p3

    move-object v8, p5

    goto :goto_2

    .line 323
    :catch_0
    move-exception v0

    move-object v3, p0

    move-object v4, p2

    move-wide v6, p3

    move-object v8, p5

    goto :goto_1

    .line 317
    .restart local v0    # "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    :cond_1
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->startTls()V

    .line 318
    iget-object v5, v1, Lcom/termux/app/ux/UxFtpClient$DataChannel;->output:Ljava/io/OutputStream;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v3, p0

    move-object v4, p2

    move-wide v6, p3

    move-object v8, p5

    .end local p2    # "in":Ljava/io/InputStream;
    .end local p3    # "totalSize":J
    .end local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .local v4, "in":Ljava/io/InputStream;
    .local v6, "totalSize":J
    .local v8, "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    :try_start_3
    invoke-direct/range {v3 .. v8}, Lcom/termux/app/ux/UxFtpClient;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;JLcom/termux/app/ux/UxFtpClient$ProgressListener;)V

    .line 319
    iget-object p2, v1, Lcom/termux/app/ux/UxFtpClient$DataChannel;->output:Ljava/io/OutputStream;

    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 321
    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->closeOutput()V

    .line 322
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpClient;->readReply()Lcom/termux/app/ux/UxFtpClient$Reply;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 326
    nop

    .end local v0    # "reply":Lcom/termux/app/ux/UxFtpClient$Reply;
    iput-object v2, v3, Lcom/termux/app/ux/UxFtpClient;->mActiveChannel:Lcom/termux/app/ux/UxFtpClient$DataChannel;

    .line 327
    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->close()V

    .line 328
    nop

    .line 329
    return-void

    .line 323
    :catch_1
    move-exception v0

    goto :goto_1

    .line 326
    .end local v4    # "in":Ljava/io/InputStream;
    .end local v6    # "totalSize":J
    .end local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .restart local p2    # "in":Ljava/io/InputStream;
    .restart local p3    # "totalSize":J
    .restart local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    :catchall_1
    move-exception v0

    move-object v3, p0

    move-object v4, p2

    move-wide v6, p3

    move-object v8, p5

    .end local p2    # "in":Ljava/io/InputStream;
    .end local p3    # "totalSize":J
    .end local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .restart local v4    # "in":Ljava/io/InputStream;
    .restart local v6    # "totalSize":J
    .restart local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    goto :goto_2

    .line 323
    .end local v4    # "in":Ljava/io/InputStream;
    .end local v6    # "totalSize":J
    .end local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .restart local p2    # "in":Ljava/io/InputStream;
    .restart local p3    # "totalSize":J
    .restart local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    :catch_2
    move-exception v0

    move-object v3, p0

    move-object v4, p2

    move-wide v6, p3

    move-object v8, p5

    .line 324
    .end local p2    # "in":Ljava/io/InputStream;
    .end local p3    # "totalSize":J
    .end local p5    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .local v0, "e":Ljava/io/IOException;
    .restart local v4    # "in":Ljava/io/InputStream;
    .restart local v6    # "totalSize":J
    .restart local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    :goto_1
    :try_start_4
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpClient;->abortOr(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p2

    .end local v1    # "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    .end local v4    # "in":Ljava/io/InputStream;
    .end local v6    # "totalSize":J
    .end local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .end local p1    # "remotePath":Ljava/lang/String;
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 326
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v1    # "channel":Lcom/termux/app/ux/UxFtpClient$DataChannel;
    .restart local v4    # "in":Ljava/io/InputStream;
    .restart local v6    # "totalSize":J
    .restart local v8    # "listener":Lcom/termux/app/ux/UxFtpClient$ProgressListener;
    .restart local p1    # "remotePath":Ljava/lang/String;
    :catchall_2
    move-exception v0

    :goto_2
    iput-object v2, v3, Lcom/termux/app/ux/UxFtpClient;->mActiveChannel:Lcom/termux/app/ux/UxFtpClient$DataChannel;

    .line 327
    invoke-virtual {v1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;->close()V

    .line 328
    throw v0
.end method
