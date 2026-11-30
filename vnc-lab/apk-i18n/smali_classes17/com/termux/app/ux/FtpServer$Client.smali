.class Lcom/termux/app/ux/FtpServer$Client;
.super Ljava/lang/Thread;
.source "FtpServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/FtpServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Client"
.end annotation


# instance fields
.field private binary:Z

.field private final ctrl:Ljava/net/Socket;

.field private cwd:Ljava/io/File;

.field private pasv:Ljava/net/ServerSocket;

.field private portHost:Ljava/lang/String;

.field private portPort:I

.field private final root:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/net/Socket;Ljava/io/File;)V
    .locals 1

    .line 132
    const-string v0, "ftp-client"

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 126
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/FtpServer$Client;->binary:Z

    .line 128
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/FtpServer$Client;->portHost:Ljava/lang/String;

    .line 129
    const/4 v0, -0x1

    iput v0, p0, Lcom/termux/app/ux/FtpServer$Client;->portPort:I

    .line 133
    iput-object p1, p0, Lcom/termux/app/ux/FtpServer$Client;->ctrl:Ljava/net/Socket;

    .line 134
    iput-object p2, p0, Lcom/termux/app/ux/FtpServer$Client;->root:Ljava/io/File;

    .line 135
    iput-object p2, p0, Lcom/termux/app/ux/FtpServer$Client;->cwd:Ljava/io/File;

    .line 136
    return-void
.end method

.method private closePasv()V
    .locals 1

    .line 482
    iget-object v0, p0, Lcom/termux/app/ux/FtpServer$Client;->pasv:Ljava/net/ServerSocket;

    if-eqz v0, :cond_0

    .line 484
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/FtpServer$Client;->pasv:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 486
    goto :goto_0

    .line 485
    :catch_0
    move-exception v0

    .line 487
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/FtpServer$Client;->pasv:Ljava/net/ServerSocket;

    .line 489
    :cond_0
    return-void
.end method

.method private dataConn()Ljava/net/Socket;
    .locals 3

    .line 468
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/FtpServer$Client;->pasv:Ljava/net/ServerSocket;

    if-eqz v0, :cond_0

    .line 469
    iget-object v0, p0, Lcom/termux/app/ux/FtpServer$Client;->pasv:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 470
    invoke-direct {p0}, Lcom/termux/app/ux/FtpServer$Client;->closePasv()V

    .line 471
    return-object v0

    .line 473
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/FtpServer$Client;->portHost:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/termux/app/ux/FtpServer$Client;->portPort:I

    if-lez v0, :cond_1

    .line 474
    new-instance v0, Ljava/net/Socket;

    iget-object v1, p0, Lcom/termux/app/ux/FtpServer$Client;->portHost:Ljava/lang/String;

    iget v2, p0, Lcom/termux/app/ux/FtpServer$Client;->portPort:I

    invoke-direct {v0, v1, v2}, Ljava/net/Socket;-><init>(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 477
    :cond_1
    goto :goto_0

    .line 476
    :catch_0
    move-exception v0

    .line 478
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private dispatch(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 179
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "."

    const-string v5, "USER"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 180
    const-string v0, "331 any name ok, send PASS"

    return-object v0

    .line 182
    :cond_0
    const-string v5, "PASS"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 183
    const-string v0, "230 login ok (anonymous)"

    return-object v0

    .line 185
    :cond_1
    const-string v5, "QUIT"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 186
    const/4 v0, 0x0

    return-object v0

    .line 188
    :cond_2
    const-string v5, "NOOP"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "200 ok"

    if-eqz v5, :cond_3

    .line 189
    return-object v6

    .line 191
    :cond_3
    const-string v5, "SYST"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 192
    const-string v0, "215 UNIX Type: L8"

    return-object v0

    .line 194
    :cond_4
    const-string v5, "FEAT"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 196
    const-string v2, "211-Features:"

    invoke-direct {v1, v0, v2}, Lcom/termux/app/ux/FtpServer$Client;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 197
    const-string v2, " UTF8"

    invoke-direct {v1, v0, v2}, Lcom/termux/app/ux/FtpServer$Client;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 198
    const-string v2, " SIZE"

    invoke-direct {v1, v0, v2}, Lcom/termux/app/ux/FtpServer$Client;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 199
    const-string v2, " MDTM"

    invoke-direct {v1, v0, v2}, Lcom/termux/app/ux/FtpServer$Client;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 200
    const-string v0, "211 end"

    return-object v0

    .line 202
    :cond_5
    const-string v5, "OPTS"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 203
    return-object v6

    .line 205
    :cond_6
    const-string v5, "TYPE"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_8

    .line 206
    if-eqz v3, :cond_7

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "A"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 207
    iput-boolean v7, v1, Lcom/termux/app/ux/FtpServer$Client;->binary:Z

    goto :goto_0

    .line 209
    :cond_7
    iput-boolean v6, v1, Lcom/termux/app/ux/FtpServer$Client;->binary:Z

    .line 211
    :goto_0
    const-string v0, "200 type set"

    return-object v0

    .line 213
    :cond_8
    const-string v5, "PWD"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_39

    const-string v5, "XPWD"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    goto/16 :goto_20

    .line 216
    :cond_9
    const-string v5, "CWD"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v8, "250 directory changed"

    if-eqz v5, :cond_b

    .line 217
    invoke-direct {v1, v3}, Lcom/termux/app/ux/FtpServer$Client;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 218
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 219
    iput-object v0, v1, Lcom/termux/app/ux/FtpServer$Client;->cwd:Ljava/io/File;

    .line 220
    return-object v8

    .line 222
    :cond_a
    const-string v0, "550 no such directory"

    return-object v0

    .line 224
    :cond_b
    const-string v5, "CDUP"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e

    .line 225
    iget-object v0, v1, Lcom/termux/app/ux/FtpServer$Client;->cwd:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 226
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Lcom/termux/app/ux/FtpServer$Client;->root:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_d

    :cond_c
    iget-object v0, v1, Lcom/termux/app/ux/FtpServer$Client;->root:Ljava/io/File;

    :cond_d
    iput-object v0, v1, Lcom/termux/app/ux/FtpServer$Client;->cwd:Ljava/io/File;

    .line 227
    return-object v8

    .line 229
    :cond_e
    const-string v5, "PASV"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v8, 0x3

    const/4 v9, 0x2

    const-string v10, ","

    if-eqz v5, :cond_f

    .line 230
    invoke-direct {v1}, Lcom/termux/app/ux/FtpServer$Client;->closePasv()V

    .line 231
    new-instance v0, Ljava/net/ServerSocket;

    invoke-direct {v0, v7}, Ljava/net/ServerSocket;-><init>(I)V

    iput-object v0, v1, Lcom/termux/app/ux/FtpServer$Client;->pasv:Ljava/net/ServerSocket;

    .line 232
    iget-object v0, v1, Lcom/termux/app/ux/FtpServer$Client;->pasv:Ljava/net/ServerSocket;

    const/16 v2, 0x7530

    invoke-virtual {v0, v2}, Ljava/net/ServerSocket;->setSoTimeout(I)V

    .line 233
    invoke-direct {v1}, Lcom/termux/app/ux/FtpServer$Client;->localIpBytes()[B

    move-result-object v0

    .line 234
    iget-object v2, v1, Lcom/termux/app/ux/FtpServer$Client;->pasv:Ljava/net/ServerSocket;

    invoke-virtual {v2}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v2

    .line 235
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "227 Entering Passive Mode ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-byte v4, v0, v7

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-byte v4, v0, v6

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-byte v4, v0, v9

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-byte v0, v0, v8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v3, v2, 0x8

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 238
    :cond_f
    const-string v5, "PORT"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 239
    invoke-virtual {v3, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 240
    array-length v2, v0

    const/4 v3, 0x6

    if-ne v2, v3, :cond_10

    .line 242
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v3, v0, v7

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v3, v0, v6

    .line 243
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v3, v0, v9

    .line 244
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v3, v0, v8

    .line 245
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/termux/app/ux/FtpServer$Client;->portHost:Ljava/lang/String;

    .line 246
    const/4 v2, 0x4

    aget-object v2, v0, v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    const/4 v3, 0x5

    aget-object v0, v0, v3

    .line 247
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v2

    iput v0, v1, Lcom/termux/app/ux/FtpServer$Client;->portPort:I

    .line 248
    invoke-direct {v1}, Lcom/termux/app/ux/FtpServer$Client;->closePasv()V

    .line 249
    const-string v0, "200 port ok"
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 250
    :catch_0
    move-exception v0

    .line 253
    :cond_10
    const-string v0, "501 bad port"

    return-object v0

    .line 255
    :cond_11
    const-string v4, "LIST"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v8, "NLST"

    const-string v9, "226 transfer complete"

    const-string v10, "425 no data connection"

    if-nez v5, :cond_2d

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    goto/16 :goto_13

    .line 330
    :cond_12
    const-string v4, "RETR"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/high16 v5, 0x10000

    const-string v6, "550 no such file"

    if-eqz v4, :cond_17

    .line 331
    invoke-direct {v1, v3}, Lcom/termux/app/ux/FtpServer$Client;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 332
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_16

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v3

    if-nez v3, :cond_13

    goto :goto_6

    .line 335
    :cond_13
    invoke-direct {v1}, Lcom/termux/app/ux/FtpServer$Client;->dataConn()Ljava/net/Socket;

    move-result-object v3

    .line 336
    if-nez v3, :cond_14

    .line 337
    return-object v10

    .line 340
    :cond_14
    :try_start_1
    const-string v4, "150 opening data connection"

    invoke-direct {v1, v0, v4}, Lcom/termux/app/ux/FtpServer$Client;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 341
    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 342
    new-array v4, v5, [B

    .line 343
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 346
    :goto_1
    :try_start_2
    invoke-virtual {v5, v4}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_15

    .line 347
    invoke-virtual {v0, v4, v7, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .line 349
    :cond_15
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 352
    :try_start_3
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 354
    goto :goto_2

    .line 353
    :catch_1
    move-exception v0

    .line 355
    nop

    .line 358
    :goto_2
    :try_start_4
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 360
    goto :goto_3

    .line 359
    :catch_2
    move-exception v0

    .line 361
    nop

    .line 362
    :goto_3
    return-object v9

    .line 351
    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 352
    :try_start_5
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 354
    goto :goto_4

    .line 353
    :catch_3
    move-exception v0

    .line 355
    :goto_4
    :try_start_6
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 357
    :catchall_1
    move-exception v0

    move-object v2, v0

    .line 358
    :try_start_7
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_4

    .line 360
    goto :goto_5

    .line 359
    :catch_4
    move-exception v0

    .line 361
    :goto_5
    throw v2

    .line 333
    :cond_16
    :goto_6
    return-object v6

    .line 364
    :cond_17
    const-string v4, "STOR"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v8, "APPE"

    if-nez v4, :cond_28

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    goto/16 :goto_c

    .line 398
    :cond_18
    const-string v0, "DELE"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 399
    invoke-direct {v1, v3}, Lcom/termux/app/ux/FtpServer$Client;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 400
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_19

    const-string v0, "250 deleted"

    goto :goto_7

    :cond_19
    const-string v0, "550 cannot delete"

    :goto_7
    return-object v0

    .line 402
    :cond_1a
    const-string v0, "MKD"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    const-string v0, "XMKD"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto/16 :goto_a

    .line 406
    :cond_1b
    const-string v0, "RMD"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    const-string v0, "XRMD"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto/16 :goto_8

    .line 414
    :cond_1c
    const-string v0, "SIZE"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "213 "

    if-eqz v0, :cond_1e

    .line 415
    invoke-direct {v1, v3}, Lcom/termux/app/ux/FtpServer$Client;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 416
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_1d
    return-object v6

    .line 418
    :cond_1e
    const-string v0, "MDTM"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 419
    invoke-direct {v1, v3}, Lcom/termux/app/ux/FtpServer$Client;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 420
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 421
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMddHHmmss"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 422
    const-string v3, "GMT"

    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 423
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/util/Date;

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-direct {v4, v5, v6}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 425
    :cond_1f
    return-object v6

    .line 427
    :cond_20
    const-string v0, "REST"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 428
    const-string v0, "350 restart ok (ignored, stream from start)"

    return-object v0

    .line 430
    :cond_21
    const-string v0, "ABOR"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 431
    const-string v0, "226 abort ok"

    return-object v0

    .line 433
    :cond_22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "502 command not implemented: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 407
    :cond_23
    :goto_8
    invoke-direct {v1, v3}, Lcom/termux/app/ux/FtpServer$Client;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 408
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 409
    if-eqz v2, :cond_24

    array-length v2, v2

    if-lez v2, :cond_24

    .line 410
    const-string v0, "550 directory not empty"

    return-object v0

    .line 412
    :cond_24
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_25

    const-string v0, "250 removed"

    goto :goto_9

    :cond_25
    const-string v0, "550 cannot remove"

    :goto_9
    return-object v0

    .line 403
    :cond_26
    :goto_a
    invoke-direct {v1, v3}, Lcom/termux/app/ux/FtpServer$Client;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 404
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_27

    const-string v0, "257 created"

    goto :goto_b

    :cond_27
    const-string v0, "550 cannot create"

    :goto_b
    return-object v0

    .line 365
    :cond_28
    :goto_c
    invoke-direct {v1, v3}, Lcom/termux/app/ux/FtpServer$Client;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 366
    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    .line 367
    if-eqz v4, :cond_2c

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_29

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_29

    goto :goto_12

    .line 370
    :cond_29
    invoke-direct {v1}, Lcom/termux/app/ux/FtpServer$Client;->dataConn()Ljava/net/Socket;

    move-result-object v4

    .line 371
    if-nez v4, :cond_2a

    .line 372
    return-object v10

    .line 375
    :cond_2a
    :try_start_8
    const-string v6, "150 ready to receive"

    invoke-direct {v1, v0, v6}, Lcom/termux/app/ux/FtpServer$Client;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 376
    invoke-virtual {v4}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 377
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-direct {v6, v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 379
    :try_start_9
    new-array v2, v5, [B

    .line 381
    :goto_d
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_2b

    .line 382
    invoke-virtual {v6, v2, v7, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto :goto_d

    .line 386
    :cond_2b
    :try_start_a
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 388
    goto :goto_e

    .line 387
    :catch_5
    move-exception v0

    .line 389
    nop

    .line 392
    :goto_e
    :try_start_b
    invoke-virtual {v4}, Ljava/net/Socket;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_6

    .line 394
    goto :goto_f

    .line 393
    :catch_6
    move-exception v0

    .line 395
    nop

    .line 396
    :goto_f
    return-object v9

    .line 385
    :catchall_2
    move-exception v0

    move-object v2, v0

    .line 386
    :try_start_c
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_7
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 388
    goto :goto_10

    .line 387
    :catch_7
    move-exception v0

    .line 389
    :goto_10
    :try_start_d
    throw v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 391
    :catchall_3
    move-exception v0

    move-object v2, v0

    .line 392
    :try_start_e
    invoke-virtual {v4}, Ljava/net/Socket;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_8

    .line 394
    goto :goto_11

    .line 393
    :catch_8
    move-exception v0

    .line 395
    :goto_11
    throw v2

    .line 368
    :cond_2c
    :goto_12
    const-string v0, "550 cannot create path"

    return-object v0

    .line 256
    :cond_2d
    :goto_13
    iget-object v0, v1, Lcom/termux/app/ux/FtpServer$Client;->cwd:Ljava/io/File;

    .line 257
    const-string v5, "UTF-8"

    const-string v11, "\r\n"

    if-eqz v3, :cond_30

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_30

    const-string v12, "-"

    invoke-virtual {v3, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_30

    .line 258
    invoke-direct {v1, v3}, Lcom/termux/app/ux/FtpServer$Client;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 259
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v12

    if-eqz v12, :cond_2e

    .line 260
    move-object v0, v3

    goto :goto_16

    .line 261
    :cond_2e
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v12

    if-eqz v12, :cond_30

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_30

    .line 262
    invoke-direct {v1}, Lcom/termux/app/ux/FtpServer$Client;->dataConn()Ljava/net/Socket;

    move-result-object v2

    .line 263
    if-nez v2, :cond_2f

    .line 264
    return-object v10

    .line 267
    :cond_2f
    :try_start_f
    invoke-virtual {v2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 268
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/OutputStream;->write([B)V

    .line 269
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 272
    :try_start_10
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_9

    .line 274
    goto :goto_14

    .line 273
    :catch_9
    move-exception v0

    .line 275
    nop

    .line 276
    :goto_14
    const-string v0, "226 transfer ok"

    return-object v0

    .line 271
    :catchall_4
    move-exception v0

    move-object v3, v0

    .line 272
    :try_start_11
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_a

    .line 274
    goto :goto_15

    .line 273
    :catch_a
    move-exception v0

    .line 275
    :goto_15
    throw v3

    .line 279
    :cond_30
    :goto_16
    invoke-direct {v1}, Lcom/termux/app/ux/FtpServer$Client;->dataConn()Ljava/net/Socket;

    move-result-object v3

    .line 280
    if-nez v3, :cond_31

    .line 281
    return-object v10

    .line 284
    :cond_31
    :try_start_12
    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v8

    .line 285
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 286
    if-eqz v0, :cond_38

    .line 287
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 288
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 289
    array-length v13, v0

    const/4 v14, 0x0

    :goto_17
    if-ge v14, v13, :cond_33

    aget-object v15, v0, v14

    .line 290
    invoke-virtual {v15}, Ljava/io/File;->isDirectory()Z

    move-result v16

    if-eqz v16, :cond_32

    .line 291
    invoke-interface {v10, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    .line 293
    :cond_32
    invoke-interface {v12, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 289
    :goto_18
    add-int/lit8 v14, v14, 0x1

    goto :goto_17

    .line 296
    :cond_33
    invoke-static {v10}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 297
    invoke-static {v12}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 298
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v13, "MMM dd HH:mm"

    sget-object v14, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v0, v13, v14}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 299
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 300
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_5

    const-string v10, "%12d"

    const-string v13, " "

    if-eqz v4, :cond_34

    :try_start_13
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 301
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "drwxrwxr-x 1 owner group               "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    .line 302
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    const/16 v16, 0x0

    new-array v7, v6, [Ljava/lang/Object;

    aput-object v15, v7, v16

    invoke-static {v10, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    new-instance v10, Ljava/util/Date;

    .line 303
    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v14

    invoke-direct {v10, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v10}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 304
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    .line 301
    invoke-virtual {v8, v4}, Ljava/io/OutputStream;->write([B)V

    .line 305
    const/4 v7, 0x0

    goto :goto_19

    .line 306
    :cond_34
    const/16 v16, 0x0

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_35

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 307
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "-rw-rw-r-- 1 owner group               "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 308
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    new-array v14, v6, [Ljava/lang/Object;

    aput-object v12, v14, v16

    invoke-static {v10, v14}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    new-instance v12, Ljava/util/Date;

    .line 309
    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v14

    invoke-direct {v12, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v12}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 310
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    .line 307
    invoke-virtual {v8, v4}, Ljava/io/OutputStream;->write([B)V

    .line 311
    goto :goto_1a

    :cond_35
    goto :goto_1d

    .line 313
    :cond_36
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 314
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/io/OutputStream;->write([B)V

    .line 315
    goto :goto_1b

    .line 316
    :cond_37
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 317
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/io/OutputStream;->write([B)V

    .line 318
    goto :goto_1c

    .line 321
    :cond_38
    :goto_1d
    invoke-virtual {v8}, Ljava/io/OutputStream;->flush()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    .line 324
    :try_start_14
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_b

    .line 326
    goto :goto_1e

    .line 325
    :catch_b
    move-exception v0

    .line 327
    nop

    .line 328
    :goto_1e
    return-object v9

    .line 323
    :catchall_5
    move-exception v0

    move-object v2, v0

    .line 324
    :try_start_15
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_c

    .line 326
    goto :goto_1f

    .line 325
    :catch_c
    move-exception v0

    .line 327
    :goto_1f
    throw v2

    .line 214
    :cond_39
    :goto_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "257 \""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/termux/app/ux/FtpServer$Client;->cwd:Ljava/io/File;

    invoke-direct {v1, v2}, Lcom/termux/app/ux/FtpServer$Client;->rel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\" is current directory"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private localIpBytes()[B
    .locals 10

    .line 492
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->access$000()Ljava/lang/String;

    move-result-object v0

    .line 493
    const/4 v1, 0x4

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 495
    :try_start_0
    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    .line 496
    if-eqz v0, :cond_0

    array-length v2, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v2, v1, :cond_0

    .line 497
    return-object v0

    .line 500
    :cond_0
    goto :goto_0

    .line 499
    :catchall_0
    move-exception v0

    .line 503
    :cond_1
    :goto_0
    :try_start_1
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->localIp()Ljava/lang/String;

    move-result-object v0

    .line 504
    const-string v2, "\\."

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 505
    array-length v2, v0

    if-ne v2, v1, :cond_2

    .line 506
    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    int-to-byte v3, v3

    const/4 v4, 0x1

    aget-object v5, v0, v4

    .line 507
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    int-to-byte v5, v5

    const/4 v6, 0x2

    aget-object v7, v0, v6

    .line 508
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    int-to-byte v7, v7

    const/4 v8, 0x3

    aget-object v0, v0, v8

    .line 509
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-byte v0, v0

    new-array v9, v1, [B

    aput-byte v3, v9, v2

    aput-byte v5, v9, v4

    aput-byte v7, v9, v6

    aput-byte v0, v9, v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 506
    return-object v9

    .line 512
    :cond_2
    goto :goto_1

    .line 511
    :catchall_1
    move-exception v0

    .line 513
    :goto_1
    new-array v0, v1, [B

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 1
        0xat
        0x0t
        0x0t
        0x2t
    .end array-data
.end method

.method private rel(Ljava/io/File;)Ljava/lang/String;
    .locals 2

    .line 458
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 459
    iget-object v0, p0, Lcom/termux/app/ux/FtpServer$Client;->root:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 460
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 461
    const-string p1, "/"

    return-object p1

    .line 463
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private resolve(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 438
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 441
    :cond_0
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 442
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/termux/app/ux/FtpServer$Client;->root:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    .line 444
    :cond_1
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/termux/app/ux/FtpServer$Client;->cwd:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 447
    :goto_0
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 449
    goto :goto_1

    .line 448
    :catch_0
    move-exception p1

    .line 450
    :goto_1
    iget-object p1, p0, Lcom/termux/app/ux/FtpServer$Client;->root:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 451
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 452
    iget-object p1, p0, Lcom/termux/app/ux/FtpServer$Client;->root:Ljava/io/File;

    return-object p1

    .line 454
    :cond_2
    return-object v0

    .line 439
    :cond_3
    :goto_2
    iget-object p1, p0, Lcom/termux/app/ux/FtpServer$Client;->cwd:Ljava/io/File;

    return-object p1
.end method

.method private send(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\r\n"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 174
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 175
    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 140
    nop

    .line 141
    nop

    .line 143
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/FtpServer$Client;->ctrl:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 144
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    iget-object v3, p0, Lcom/termux/app/ux/FtpServer$Client;->ctrl:Ljava/net/Socket;

    invoke-virtual {v3}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 145
    const-string v2, "220 Termux file service FTP ready"

    invoke-direct {p0, v0, v2}, Lcom/termux/app/ux/FtpServer$Client;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 147
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 148
    nop

    .line 149
    const-string v3, ""

    .line 150
    const/16 v4, 0x20

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 151
    if-lez v4, :cond_0

    .line 152
    const/4 v3, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 153
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 155
    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    move-object v6, v3

    move-object v3, v2

    move-object v2, v6

    .line 157
    :goto_1
    invoke-direct {p0, v0, v3, v2}, Lcom/termux/app/ux/FtpServer$Client;->dispatch(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 158
    if-nez v2, :cond_1

    .line 159
    goto :goto_2

    .line 161
    :cond_1
    invoke-direct {p0, v0, v2}, Lcom/termux/app/ux/FtpServer$Client;->send(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 162
    goto :goto_0

    .line 166
    :cond_2
    :goto_2
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/FtpServer$Client;->ctrl:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    goto :goto_3

    .line 163
    :catchall_0
    move-exception v0

    .line 166
    iget-object v0, p0, Lcom/termux/app/ux/FtpServer$Client;->ctrl:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 168
    :goto_3
    goto :goto_4

    .line 167
    :catch_0
    move-exception v0

    .line 169
    nop

    .line 170
    :goto_4
    return-void
.end method
