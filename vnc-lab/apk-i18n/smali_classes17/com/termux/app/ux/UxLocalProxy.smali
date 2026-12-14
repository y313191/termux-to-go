.class public final Lcom/termux/app/ux/UxLocalProxy;
.super Ljava/lang/Object;
.source "UxLocalProxy.java"


# static fields
.field private static final INSTANCE:Lcom/termux/app/ux/UxLocalProxy;

.field public static final PORT:I = 0x46a0

.field private static final TAG:Ljava/lang/String; = "UxLocalProxy"


# instance fields
.field private volatile hosts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pool:Ljava/util/concurrent/ExecutorService;

.field private server:Ljava/net/ServerSocket;

.field private volatile started:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 58
    new-instance v0, Lcom/termux/app/ux/UxLocalProxy;

    invoke-direct {v0}, Lcom/termux/app/ux/UxLocalProxy;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxLocalProxy;->INSTANCE:Lcom/termux/app/ux/UxLocalProxy;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxLocalProxy;->hosts:Ljava/util/Map;

    .line 68
    return-void
.end method

.method private acceptLoop()V
    .locals 3

    .line 214
    nop

    :goto_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLocalProxy;->started:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxLocalProxy;->server:Ljava/net/ServerSocket;

    if-eqz v0, :cond_1

    .line 216
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLocalProxy;->server:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 217
    iget-object v1, p0, Lcom/termux/app/ux/UxLocalProxy;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/termux/app/ux/UxLocalProxy$2;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLocalProxy$2;-><init>(Lcom/termux/app/ux/UxLocalProxy;Ljava/net/Socket;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 223
    :catchall_0
    move-exception v0

    .line 224
    iget-boolean v1, p0, Lcom/termux/app/ux/UxLocalProxy;->started:Z

    if-eqz v1, :cond_0

    .line 225
    const-string v1, "UxLocalProxy"

    const-string v2, "accept failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 227
    :cond_0
    :goto_1
    goto :goto_0

    .line 229
    :cond_1
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxLocalProxy;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/termux/app/ux/UxLocalProxy;->acceptLoop()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxLocalProxy;Ljava/net/Socket;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLocalProxy;->handle(Ljava/net/Socket;)V

    return-void
.end method

.method static synthetic access$200(Ljava/net/Socket;)V
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/termux/app/ux/UxLocalProxy;->closeQuietly(Ljava/net/Socket;)V

    return-void
.end method

.method private static closeQuietly(Ljava/net/Socket;)V
    .locals 0

    .line 444
    if-eqz p0, :cond_0

    .line 446
    :try_start_0
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 448
    goto :goto_0

    .line 447
    :catchall_0
    move-exception p0

    .line 450
    :cond_0
    :goto_0
    return-void
.end method

.method public static get()Lcom/termux/app/ux/UxLocalProxy;
    .locals 1

    .line 71
    sget-object v0, Lcom/termux/app/ux/UxLocalProxy;->INSTANCE:Lcom/termux/app/ux/UxLocalProxy;

    return-object v0
.end method

.method private handle(Ljava/net/Socket;)V
    .locals 20

    .line 232
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, " "

    const-string v3, "ISO-8859-1"

    const-string v4, "UxLocalProxy"

    .line 234
    const/16 v5, 0x4e20

    const/4 v6, 0x0

    :try_start_0
    invoke-virtual {v2, v5}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 235
    invoke-virtual {v2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 236
    invoke-virtual {v2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v7

    .line 238
    invoke-static {v5}, Lcom/termux/app/ux/UxLocalProxy;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v8

    .line 239
    if-eqz v8, :cond_c

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_0

    move-object/from16 v18, v6

    goto/16 :goto_8

    .line 242
    :cond_0
    invoke-virtual {v8, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 243
    array-length v10, v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/4 v11, 0x2

    if-ge v10, v11, :cond_1

    .line 311
    invoke-static {v6}, Lcom/termux/app/ux/UxLocalProxy;->closeQuietly(Ljava/net/Socket;)V

    .line 244
    return-void

    .line 246
    :cond_1
    const/4 v10, 0x0

    :try_start_1
    aget-object v11, v9, v10

    .line 247
    const/4 v12, 0x1

    aget-object v9, v9, v12

    .line 251
    new-instance v13, Ljava/lang/StringBuilder;

    const/16 v14, 0x200

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 253
    :goto_0
    invoke-static {v5}, Lcom/termux/app/ux/UxLocalProxy;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v14
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const-string v15, "\r\n"

    if-eqz v14, :cond_2

    :try_start_2
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_2

    .line 254
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 304
    :catchall_0
    move-exception v0

    goto/16 :goto_9

    .line 257
    :cond_2
    :try_start_3
    const-string v5, "CONNECT"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    const/16 v14, 0x3a98

    const-string v16, " [hosts]"

    const-string v17, " [dns]"

    move-object/from16 v18, v6

    const-string v6, " -> "

    move/from16 v19, v12

    const-string v12, ":"

    if-eqz v5, :cond_7

    .line 259
    const/16 v0, 0x3a

    :try_start_4
    invoke-virtual {v9, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 260
    if-lez v0, :cond_3

    invoke-virtual {v9, v10, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1

    :cond_3
    move-object v3, v9

    .line 261
    :goto_1
    nop

    .line 262
    if-lez v0, :cond_4

    .line 264
    add-int/lit8 v0, v0, 0x1

    :try_start_5
    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 266
    goto :goto_2

    .line 265
    :catchall_1
    move-exception v0

    .line 268
    :cond_4
    const/16 v0, 0x1bb

    :goto_2
    :try_start_6
    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxLocalProxy;->mapped(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 269
    if-eqz v5, :cond_5

    move-object v8, v5

    goto :goto_3

    :cond_5
    move-object v8, v3

    .line 270
    :goto_3
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "CONNECT "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 271
    if-eqz v5, :cond_6

    move-object/from16 v5, v16

    goto :goto_4

    :cond_6
    move-object/from16 v5, v17

    :goto_4
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 270
    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    new-instance v3, Ljava/net/Socket;

    invoke-direct {v3}, Ljava/net/Socket;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 273
    :try_start_7
    new-instance v5, Ljava/net/InetSocketAddress;

    invoke-direct {v5, v8, v0}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v3, v5, v14}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 274
    const-string v0, "HTTP/1.1 200 Connection Established\r\n\r\n"

    const-string v5, "US-ASCII"

    invoke-virtual {v0, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/io/OutputStream;->write([B)V

    .line 275
    invoke-virtual {v7}, Ljava/io/OutputStream;->flush()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 276
    move-object v6, v3

    goto/16 :goto_7

    .line 304
    :catchall_2
    move-exception v0

    move-object v6, v3

    goto/16 :goto_9

    .line 278
    :cond_7
    :try_start_8
    invoke-static {v9}, Lcom/termux/app/ux/UxLocalProxy;->hostFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 279
    if-eqz v5, :cond_8

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxLocalProxy;->mapped(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    goto :goto_5

    :cond_8
    move-object/from16 v19, v18

    .line 280
    :goto_5
    if-eqz v19, :cond_9

    move-object/from16 v5, v19

    .line 281
    :cond_9
    if-nez v5, :cond_a

    .line 282
    const-string v0, "Bad Request"

    const/16 v3, 0x190

    invoke-static {v7, v3, v0}, Lcom/termux/app/ux/UxLocalProxy;->writeError(Ljava/io/OutputStream;ILjava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 311
    invoke-static/range {v18 .. v18}, Lcom/termux/app/ux/UxLocalProxy;->closeQuietly(Ljava/net/Socket;)V

    .line 283
    return-void

    .line 285
    :cond_a
    :try_start_9
    invoke-static {v9}, Lcom/termux/app/ux/UxLocalProxy;->portFromUri(Ljava/lang/String;)I

    move-result v7

    .line 286
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 287
    if-eqz v19, :cond_b

    move-object/from16 v6, v16

    goto :goto_6

    :cond_b
    move-object/from16 v6, v17

    :goto_6
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 286
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    new-instance v6, Ljava/net/Socket;

    invoke-direct {v6}, Ljava/net/Socket;-><init>()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 289
    :try_start_a
    new-instance v0, Ljava/net/InetSocketAddress;

    invoke-direct {v0, v5, v7}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v6, v0, v14}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 292
    invoke-virtual {v6}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 293
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/io/OutputStream;->write([B)V

    .line 294
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/io/OutputStream;->write([B)V

    .line 295
    invoke-virtual {v15, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/OutputStream;->write([B)V

    .line 296
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 299
    :goto_7
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 300
    nop

    .line 301
    invoke-virtual {v6, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 302
    invoke-direct {v1, v2, v6}, Lcom/termux/app/ux/UxLocalProxy;->relay(Ljava/net/Socket;Ljava/net/Socket;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_a

    .line 304
    :catchall_3
    move-exception v0

    move-object/from16 v6, v18

    goto :goto_9

    .line 239
    :cond_c
    move-object/from16 v18, v6

    .line 311
    :goto_8
    invoke-static/range {v18 .. v18}, Lcom/termux/app/ux/UxLocalProxy;->closeQuietly(Ljava/net/Socket;)V

    .line 240
    return-void

    .line 304
    :catchall_4
    move-exception v0

    move-object/from16 v18, v6

    .line 305
    :goto_9
    :try_start_b
    const-string v3, "handle error"

    invoke-static {v4, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 307
    :try_start_c
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 309
    goto :goto_a

    .line 308
    :catchall_5
    move-exception v0

    .line 311
    :goto_a
    invoke-static {v6}, Lcom/termux/app/ux/UxLocalProxy;->closeQuietly(Ljava/net/Socket;)V

    .line 312
    nop

    .line 313
    return-void

    .line 311
    :catchall_6
    move-exception v0

    invoke-static {v6}, Lcom/termux/app/ux/UxLocalProxy;->closeQuietly(Ljava/net/Socket;)V

    .line 312
    throw v0
.end method

.method private static hostFromUri(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 318
    nop

    .line 319
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 320
    if-ltz v1, :cond_0

    .line 321
    add-int/lit8 v1, v1, 0x3

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 323
    :cond_0
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 324
    const/4 v2, 0x0

    if-lez v1, :cond_1

    .line 325
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 327
    :cond_1
    const/16 v1, 0x40

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 328
    const/4 v3, 0x1

    if-ltz v1, :cond_2

    .line 329
    add-int/2addr v1, v3

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 331
    :cond_2
    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 333
    if-lez v1, :cond_6

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_6

    .line 334
    nop

    .line 335
    nop

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_5

    .line 336
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x30

    if-lt v5, v6, :cond_4

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x39

    if-le v5, v6, :cond_3

    goto :goto_1

    .line 335
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 337
    :cond_4
    :goto_1
    nop

    .line 338
    move v3, v2

    .line 341
    :cond_5
    if-eqz v3, :cond_6

    .line 342
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 345
    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_7

    goto :goto_2

    :cond_7
    move-object v0, p0

    :goto_2
    return-object v0

    .line 346
    :catchall_0
    move-exception p0

    .line 347
    return-object v0
.end method

.method private static looksLikeIp(Ljava/lang/String;)Z
    .locals 7

    .line 186
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 190
    :cond_0
    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, 0x1

    if-ltz v2, :cond_1

    .line 191
    return v3

    .line 193
    :cond_1
    nop

    .line 194
    move v2, v0

    move v4, v2

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v2, v5, :cond_4

    .line 195
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 196
    const/16 v6, 0x30

    if-lt v5, v6, :cond_2

    const/16 v6, 0x39

    if-gt v5, v6, :cond_2

    .line 197
    move v4, v3

    goto :goto_1

    .line 198
    :cond_2
    const/16 v6, 0x2e

    if-eq v5, v6, :cond_3

    if-eq v5, v1, :cond_3

    .line 199
    return v0

    .line 194
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 202
    :cond_4
    return v4

    .line 187
    :cond_5
    :goto_2
    return v0
.end method

.method private mapped(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 207
    if-nez p1, :cond_0

    .line 208
    const/4 p1, 0x0

    return-object p1

    .line 210
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLocalProxy;->hosts:Ljava/util/Map;

    invoke-static {p1}, Lcom/termux/app/ux/UxLocalProxy;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 146
    if-nez p0, :cond_0

    .line 147
    const-string p0, ""

    return-object p0

    .line 149
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 150
    :goto_0
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 151
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 153
    :cond_1
    return-object p0
.end method

.method private static portFromUri(Ljava/lang/String;)I
    .locals 10

    .line 353
    const/16 v1, 0x50

    :try_start_0
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 354
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ltz v0, :cond_0

    const-string v7, "https"

    const/4 v8, 0x0

    const/4 v9, 0x5

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p0

    if-eqz p0, :cond_1

    move p0, v2

    goto :goto_0

    :cond_0
    move-object v4, p0

    :cond_1
    move p0, v3

    .line 355
    :goto_0
    if-ltz v0, :cond_2

    add-int/lit8 v0, v0, 0x3

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    move-object v0, v4

    .line 356
    :goto_1
    const/16 v4, 0x2f

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 357
    if-lez v4, :cond_3

    .line 358
    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 360
    :cond_3
    const/16 v3, 0x3a

    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 361
    if-lez v3, :cond_4

    add-int/2addr v3, v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v3, v2, :cond_4

    .line 362
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 364
    :cond_4
    if-eqz p0, :cond_5

    const/16 v1, 0x1bb

    :cond_5
    return v1

    .line 365
    :catchall_0
    move-exception v0

    .line 366
    return v1
.end method

.method private pump(Ljava/net/Socket;Ljava/net/Socket;)Ljava/lang/Thread;
    .locals 2

    .line 401
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxLocalProxy$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxLocalProxy$3;-><init>(Lcom/termux/app/ux/UxLocalProxy;Ljava/net/Socket;Ljava/net/Socket;)V

    const-string p1, "ux-proxy-pump"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 420
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 421
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 422
    return-object v0
.end method

.method private static putHostsLine(Ljava/util/Map;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 158
    if-nez p1, :cond_0

    .line 159
    return-void

    .line 161
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 162
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "#"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 165
    :cond_1
    const/16 v0, 0x23

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 166
    const/4 v1, 0x0

    if-ltz v0, :cond_2

    .line 167
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 169
    :cond_2
    const-string v0, "\\s+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 170
    array-length v0, p1

    const/4 v2, 0x2

    if-ge v0, v2, :cond_3

    .line 171
    return-void

    .line 173
    :cond_3
    aget-object v0, p1, v1

    .line 174
    invoke-static {v0}, Lcom/termux/app/ux/UxLocalProxy;->looksLikeIp(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 175
    return-void

    .line 177
    :cond_4
    const/4 v1, 0x1

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_6

    .line 178
    aget-object v2, p1, v1

    invoke-static {v2}, Lcom/termux/app/ux/UxLocalProxy;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 179
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    .line 180
    invoke-interface {p0, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 183
    :cond_6
    return-void

    .line 163
    :cond_7
    :goto_1
    return-void
.end method

.method private static readLine(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 429
    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    .line 430
    const/16 v3, 0xa

    if-ne v1, v3, :cond_1

    .line 431
    goto :goto_1

    .line 433
    :cond_1
    const/16 v2, 0xd

    if-eq v1, v2, :cond_0

    .line 434
    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 437
    :cond_2
    :goto_1
    if-ne v1, v2, :cond_3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_3

    .line 438
    const/4 p0, 0x0

    return-object p0

    .line 440
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private relay(Ljava/net/Socket;Ljava/net/Socket;)V
    .locals 2

    .line 386
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxLocalProxy;->pump(Ljava/net/Socket;Ljava/net/Socket;)Ljava/lang/Thread;

    move-result-object v0

    .line 387
    invoke-direct {p0, p2, p1}, Lcom/termux/app/ux/UxLocalProxy;->pump(Ljava/net/Socket;Ljava/net/Socket;)Ljava/lang/Thread;

    move-result-object v1

    .line 389
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 391
    goto :goto_0

    .line 390
    :catch_0
    move-exception v0

    .line 393
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    .line 395
    goto :goto_1

    .line 394
    :catch_1
    move-exception v0

    .line 396
    :goto_1
    invoke-static {p1}, Lcom/termux/app/ux/UxLocalProxy;->closeQuietly(Ljava/net/Socket;)V

    .line 397
    invoke-static {p2}, Lcom/termux/app/ux/UxLocalProxy;->closeQuietly(Ljava/net/Socket;)V

    .line 398
    return-void
.end method

.method private static writeError(Ljava/io/OutputStream;ILjava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 371
    nop

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\r\nContent-Type: text/plain; charset=utf-8\r\nContent-Length: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 374
    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    array-length v1, v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\r\nConnection: close\r\n\r\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 376
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 377
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 378
    return-void
.end method


# virtual methods
.method public reload(Landroid/content/Context;)V
    .locals 9

    .line 110
    const-string v0, "UxLocalProxy"

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 113
    :try_start_0
    const-string v2, "ux_hosts"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    .line 114
    const-string v4, "entries"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 115
    instance-of v4, v2, Ljava/lang/String;

    if-eqz v4, :cond_1

    .line 116
    check-cast v2, Ljava/lang/String;

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v4, v2

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v6, v2, v5

    .line 117
    const-string v7, "\t"

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 118
    array-length v7, v6

    const/4 v8, 0x2

    if-ne v7, v8, :cond_0

    aget-object v7, v6, v3

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_0

    const/4 v7, 0x1

    aget-object v8, v6, v7

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_0

    .line 119
    aget-object v8, v6, v3

    invoke-static {v8}, Lcom/termux/app/ux/UxLocalProxy;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    aget-object v6, v6, v7

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v8, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 116
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 124
    :cond_1
    goto :goto_1

    .line 123
    :catchall_0
    move-exception v2

    .line 128
    :goto_1
    :try_start_1
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v3, "usr/etc/hosts"

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 129
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 130
    new-instance p1, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v2, "UTF-8"

    invoke-direct {v3, v4, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {p1, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 133
    :goto_2
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 134
    invoke-static {v1, v2}, Lcom/termux/app/ux/UxLocalProxy;->putHostsLine(Ljava/util/Map;Ljava/lang/String;)V

    goto :goto_2

    .line 136
    :cond_2
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 140
    :cond_3
    goto :goto_3

    .line 138
    :catchall_1
    move-exception p1

    .line 139
    const-string v2, "reload hosts file failed"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 141
    :goto_3
    iput-object v1, p0, Lcom/termux/app/ux/UxLocalProxy;->hosts:Ljava/util/Map;

    .line 142
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hosts reloaded: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " entries"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    return-void
.end method

.method public declared-synchronized start(Landroid/content/Context;)Z
    .locals 4

    monitor-enter p0

    .line 76
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxLocalProxy;->reload(Landroid/content/Context;)V

    .line 77
    iget-boolean p1, p0, Lcom/termux/app/ux/UxLocalProxy;->started:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 78
    monitor-exit p0

    return v0

    .line 82
    :cond_0
    :try_start_1
    new-instance p1, Ljava/net/ServerSocket;

    invoke-direct {p1}, Ljava/net/ServerSocket;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxLocalProxy;->server:Ljava/net/ServerSocket;

    .line 83
    iget-object p1, p0, Lcom/termux/app/ux/UxLocalProxy;->server:Ljava/net/ServerSocket;

    invoke-virtual {p1, v0}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    .line 84
    iget-object p1, p0, Lcom/termux/app/ux/UxLocalProxy;->server:Ljava/net/ServerSocket;

    new-instance v1, Ljava/net/InetSocketAddress;

    const-string v2, "127.0.0.1"

    invoke-static {v2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    const/16 v3, 0x46a0

    invoke-direct {v1, v2, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    const/16 v2, 0x40

    invoke-virtual {p1, v1, v2}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;I)V

    .line 85
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxLocalProxy;->pool:Ljava/util/concurrent/ExecutorService;

    .line 86
    iput-boolean v0, p0, Lcom/termux/app/ux/UxLocalProxy;->started:Z

    .line 87
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxLocalProxy$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLocalProxy$1;-><init>(Lcom/termux/app/ux/UxLocalProxy;)V

    const-string v2, "ux-proxy-accept"

    invoke-direct {p1, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 93
    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 94
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 95
    const-string p1, "UxLocalProxy"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "listening on 127.0.0.1:18080 with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxLocalProxy;->hosts:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " host entries"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 96
    monitor-exit p0

    return v0

    .line 97
    :catchall_0
    move-exception p1

    .line 98
    :try_start_2
    const-string v0, "UxLocalProxy"

    const-string v1, "start failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 99
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/termux/app/ux/UxLocalProxy;->started:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 100
    monitor-exit p0

    return p1

    .line 75
    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method
