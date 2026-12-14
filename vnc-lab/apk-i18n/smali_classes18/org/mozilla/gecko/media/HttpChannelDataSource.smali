.class public final Lorg/mozilla/gecko/media/HttpChannelDataSource;
.super Landroidx/media3/datasource/BaseDataSource;
.source "HttpChannelDataSource.java"

# interfaces
.implements Landroidx/media3/datasource/HttpDataSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;,
        Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;
    }
.end annotation


# instance fields
.field private mBodyStream:Ljava/io/InputStream;

.field private mBytesRemaining:J

.field private final mChannelProvider:Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;

.field private final mContentTypePredicate:Lcom/google/common/base/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mCurrentDataSpec:Landroidx/media3/datasource/DataSpec;

.field private final mDefaultRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

.field private mFinalUri:Ljava/lang/String;

.field private final mRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

.field private mResponseCode:I

.field private mResponseHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private mTransferStarted:Z

.field private final mUserAgent:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;Ljava/lang/String;Landroidx/media3/datasource/HttpDataSource$RequestProperties;Lcom/google/common/base/Predicate;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;",
            "Ljava/lang/String;",
            "Landroidx/media3/datasource/HttpDataSource$RequestProperties;",
            "Lcom/google/common/base/Predicate<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 116
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroidx/media3/datasource/BaseDataSource;-><init>(Z)V

    .line 103
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mTransferStarted:Z

    .line 104
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    .line 105
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mCurrentDataSpec:Landroidx/media3/datasource/DataSpec;

    .line 106
    iput-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBodyStream:Ljava/io/InputStream;

    .line 107
    const/4 v1, -0x1

    iput v1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseCode:I

    .line 108
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseHeaders:Ljava/util/Map;

    .line 109
    iput-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mFinalUri:Ljava/lang/String;

    .line 117
    iput-object p1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mChannelProvider:Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;

    .line 118
    iput-object p2, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mUserAgent:Ljava/lang/String;

    .line 119
    iput-object p3, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mDefaultRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    .line 120
    iput-object p4, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mContentTypePredicate:Lcom/google/common/base/Predicate;

    .line 121
    new-instance p1, Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    invoke-direct {p1}, Landroidx/media3/datasource/HttpDataSource$RequestProperties;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    .line 122
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;Ljava/lang/String;Landroidx/media3/datasource/HttpDataSource$RequestProperties;Lcom/google/common/base/Predicate;Lorg/mozilla/gecko/media/HttpChannelDataSource-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/HttpChannelDataSource;-><init>(Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;Ljava/lang/String;Landroidx/media3/datasource/HttpDataSource$RequestProperties;Lcom/google/common/base/Predicate;)V

    return-void
.end method

.method private static getFirstHeader(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 398
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 399
    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static isCompressed(Ljava/util/Map;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)Z"
        }
    .end annotation

    .line 403
    const-string v0, "Content-Encoding"

    invoke-static {p0, v0}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->getFirstHeader(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 404
    if-eqz p0, :cond_0

    const-string v0, "identity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$open$0(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 226
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private readFromStream([BII)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;
        }
    .end annotation

    .line 343
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBodyStream:Ljava/io/InputStream;

    const/4 v1, 0x2

    const/4 v2, -0x1

    if-nez v0, :cond_2

    .line 344
    iget-wide p1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    const-wide/16 v3, -0x1

    cmp-long p1, p1, v3

    if-eqz p1, :cond_1

    iget-wide p1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    const-wide/16 v3, 0x0

    cmp-long p1, p1, v3

    if-gtz p1, :cond_0

    goto :goto_0

    .line 345
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Response body unavailable"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mCurrentDataSpec:Landroidx/media3/datasource/DataSpec;

    invoke-static {p1, p2, v1}, Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;->createForIOException(Ljava/io/IOException;Landroidx/media3/datasource/DataSpec;I)Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;

    move-result-object p1

    throw p1

    .line 350
    :cond_1
    :goto_0
    return v2

    .line 353
    :cond_2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBodyStream:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 354
    if-ne p1, v2, :cond_3

    goto :goto_1

    :cond_3
    move v2, p1

    :goto_1
    return v2

    .line 355
    :catch_0
    move-exception p1

    .line 356
    iget-object p2, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mCurrentDataSpec:Landroidx/media3/datasource/DataSpec;

    invoke-static {p1, p2, v1}, Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;->createForIOException(Ljava/io/IOException;Landroidx/media3/datasource/DataSpec;I)Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;

    move-result-object p1

    throw p1
.end method

.method private readResponseBody(Landroidx/media3/datasource/DataSpec;)[B
    .locals 4

    .line 380
    iget-object p1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBodyStream:Ljava/io/InputStream;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 381
    new-array p1, v0, [B

    return-object p1

    .line 383
    :cond_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 384
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 387
    :goto_0
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBodyStream:Ljava/io/InputStream;

    invoke-virtual {v2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    .line 388
    invoke-virtual {p1, v1, v0, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 392
    :cond_1
    goto :goto_1

    .line 390
    :catch_0
    move-exception v0

    .line 393
    :goto_1
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1
.end method

.method private skipFully(JLandroidx/media3/datasource/DataSpec;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;
        }
    .end annotation

    .line 363
    nop

    .line 364
    const/16 v0, 0x1000

    new-array v1, v0, [B

    .line 365
    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-lez v2, :cond_1

    .line 366
    int-to-long v2, v0

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 367
    const/4 v3, 0x0

    invoke-direct {p0, v1, v3, v2}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->readFromStream([BII)I

    move-result v2

    .line 368
    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 374
    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->bytesTransferred(I)V

    .line 375
    int-to-long v2, v2

    sub-long/2addr p1, v2

    .line 376
    goto :goto_0

    .line 369
    :cond_0
    new-instance p1, Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;

    const/16 p2, 0x7d8

    const/4 v0, 0x1

    invoke-direct {p1, p3, p2, v0}, Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;-><init>(Landroidx/media3/datasource/DataSpec;II)V

    throw p1

    .line 377
    :cond_1
    return-void
.end method

.method private static toIOException(Ljava/lang/Throwable;)Ljava/io/IOException;
    .locals 2

    .line 412
    instance-of v0, p0, Lorg/mozilla/geckoview/WebRequestError;

    if-eqz v0, :cond_4

    .line 413
    move-object v0, p0

    check-cast v0, Lorg/mozilla/geckoview/WebRequestError;

    iget v0, v0, Lorg/mozilla/geckoview/WebRequestError;->code:I

    .line 414
    const/16 v1, 0x25

    if-eq v0, v1, :cond_3

    const/16 v1, 0x36

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 418
    :cond_0
    const/16 v1, 0x33

    if-ne v0, v1, :cond_1

    .line 419
    new-instance v0, Ljava/net/SocketTimeoutException;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/SocketTimeoutException;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 421
    :cond_1
    const/16 v1, 0x93

    if-eq v0, v1, :cond_2

    const/16 v1, 0x43

    if-eq v0, v1, :cond_2

    const/16 v1, 0x23

    if-ne v0, v1, :cond_4

    .line 424
    :cond_2
    new-instance v0, Ljava/net/ConnectException;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/ConnectException;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 416
    :cond_3
    :goto_0
    new-instance v0, Ljava/net/UnknownHostException;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/UnknownHostException;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 427
    :cond_4
    instance-of v0, p0, Ljava/io/IOException;

    if-eqz v0, :cond_5

    check-cast p0, Ljava/io/IOException;

    goto :goto_1

    :cond_5
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    move-object p0, v0

    :goto_1
    return-object p0
.end method


# virtual methods
.method public clearAllRequestProperties()V
    .locals 1

    .line 136
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    invoke-virtual {v0}, Landroidx/media3/datasource/HttpDataSource$RequestProperties;->clear()V

    .line 137
    return-void
.end method

.method public clearRequestProperty(Ljava/lang/String;)V
    .locals 1

    .line 131
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    invoke-virtual {v0, p1}, Landroidx/media3/datasource/HttpDataSource$RequestProperties;->remove(Ljava/lang/String;)V

    .line 132
    return-void
.end method

.method public close()V
    .locals 4

    .line 321
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBodyStream:Ljava/io/InputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 323
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBodyStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 325
    goto :goto_0

    .line 324
    :catch_0
    move-exception v0

    .line 326
    :goto_0
    iput-object v1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBodyStream:Ljava/io/InputStream;

    .line 328
    :cond_0
    iput-object v1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mCurrentDataSpec:Landroidx/media3/datasource/DataSpec;

    .line 329
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    .line 330
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseCode:I

    .line 331
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseHeaders:Ljava/util/Map;

    .line 332
    iput-object v1, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mFinalUri:Ljava/lang/String;

    .line 333
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mTransferStarted:Z

    if-eqz v0, :cond_1

    .line 334
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mTransferStarted:Z

    .line 335
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->transferEnded()V

    .line 337
    :cond_1
    return-void
.end method

.method public getResponseCode()I
    .locals 1

    .line 141
    iget v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseCode:I

    return v0
.end method

.method public getResponseHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 152
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mFinalUri:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 153
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mFinalUri:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 155
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mCurrentDataSpec:Landroidx/media3/datasource/DataSpec;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mCurrentDataSpec:Landroidx/media3/datasource/DataSpec;

    iget-object v0, v0, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public open(Landroidx/media3/datasource/DataSpec;)J
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;
        }
    .end annotation

    .line 160
    move-object v1, p0

    move-object/from16 v7, p1

    iget-boolean v0, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mTransferStarted:Z

    if-nez v0, :cond_13

    .line 163
    iput-object v7, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mCurrentDataSpec:Landroidx/media3/datasource/DataSpec;

    .line 164
    const-wide/16 v2, -0x1

    iput-wide v2, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    .line 165
    const/4 v0, -0x1

    iput v0, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseCode:I

    .line 166
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseHeaders:Ljava/util/Map;

    .line 167
    const/4 v0, 0x0

    iput-object v0, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mFinalUri:Ljava/lang/String;

    .line 169
    new-instance v4, Lorg/mozilla/geckoview/WebRequest$Builder;

    iget-object v5, v7, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/mozilla/geckoview/WebRequest$Builder;-><init>(Ljava/lang/String;)V

    .line 170
    iget-object v5, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mDefaultRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    if-eqz v5, :cond_0

    .line 172
    iget-object v5, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mDefaultRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    invoke-virtual {v5}, Landroidx/media3/datasource/HttpDataSource$RequestProperties;->getSnapshot()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 173
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v8, v6}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 174
    goto :goto_0

    .line 176
    :cond_0
    iget-object v5, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    invoke-virtual {v5}, Landroidx/media3/datasource/HttpDataSource$RequestProperties;->getSnapshot()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 177
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v8, v6}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 178
    goto :goto_1

    .line 179
    :cond_1
    iget-object v5, v7, Landroidx/media3/datasource/DataSpec;->httpRequestHeaders:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 180
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v8, v6}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 181
    goto :goto_2

    .line 182
    :cond_2
    iget-wide v5, v7, Landroidx/media3/datasource/DataSpec;->position:J

    iget-wide v8, v7, Landroidx/media3/datasource/DataSpec;->length:J

    invoke-static {v5, v6, v8, v9}, Landroidx/media3/datasource/HttpUtil;->buildRangeRequestHeader(JJ)Ljava/lang/String;

    move-result-object v5

    .line 183
    if-eqz v5, :cond_3

    .line 184
    const-string v6, "Range"

    invoke-virtual {v4, v6, v5}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 186
    :cond_3
    iget-object v5, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mUserAgent:Ljava/lang/String;

    if-eqz v5, :cond_4

    .line 187
    const-string v5, "User-Agent"

    iget-object v6, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mUserAgent:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 192
    :cond_4
    const/4 v5, 0x1

    invoke-virtual {v7, v5}, Landroidx/media3/datasource/DataSpec;->isFlagSet(I)Z

    move-result v6

    if-nez v6, :cond_5

    .line 193
    const-string v6, "Accept-Encoding"

    const-string v8, "identity"

    invoke-virtual {v4, v6, v8}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 196
    :cond_5
    invoke-virtual/range {p0 .. p1}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->transferInitializing(Landroidx/media3/datasource/DataSpec;)V

    .line 203
    :try_start_0
    iget-object v6, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mChannelProvider:Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;

    invoke-virtual {v4}, Lorg/mozilla/geckoview/WebRequest$Builder;->build()Lorg/mozilla/geckoview/WebRequest;

    move-result-object v4

    invoke-interface {v6, v4}, Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;->openChannel(Lorg/mozilla/geckoview/WebRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v4

    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoResult;->poll()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/geckoview/WebResponse;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 211
    nop

    .line 213
    if-eqz v4, :cond_12

    .line 221
    iget v6, v4, Lorg/mozilla/geckoview/WebResponse;->statusCode:I

    iput v6, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseCode:I

    .line 224
    new-instance v6, Ljava/util/TreeMap;

    sget-object v8, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v6, v8}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 225
    iget-object v8, v4, Lorg/mozilla/geckoview/WebResponse;->headers:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 226
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    new-instance v11, Lorg/mozilla/gecko/media/HttpChannelDataSource$$ExternalSyntheticLambda0;

    invoke-direct {v11}, Lorg/mozilla/gecko/media/HttpChannelDataSource$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v6, v10, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    goto :goto_3

    .line 228
    :cond_6
    invoke-static {v6}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v6

    iput-object v6, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseHeaders:Ljava/util/Map;

    .line 229
    iget-object v6, v4, Lorg/mozilla/geckoview/WebResponse;->uri:Ljava/lang/String;

    iput-object v6, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mFinalUri:Ljava/lang/String;

    .line 230
    iget-object v4, v4, Lorg/mozilla/geckoview/WebResponse;->body:Ljava/io/InputStream;

    iput-object v4, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBodyStream:Ljava/io/InputStream;

    .line 232
    iget v4, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseCode:I

    const-string v6, "Content-Range"

    const/16 v8, 0xc8

    const-wide/16 v9, 0x0

    if-lt v4, v8, :cond_f

    iget v4, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseCode:I

    const/16 v11, 0x12b

    if-le v4, v11, :cond_7

    goto/16 :goto_7

    .line 258
    :cond_7
    iget-object v0, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mContentTypePredicate:Lcom/google/common/base/Predicate;

    if-eqz v0, :cond_9

    .line 259
    iget-object v0, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseHeaders:Ljava/util/Map;

    const-string v4, "Content-Type"

    invoke-static {v0, v4}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->getFirstHeader(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 260
    if-eqz v0, :cond_9

    iget-object v4, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mContentTypePredicate:Lcom/google/common/base/Predicate;

    invoke-interface {v4, v0}, Lcom/google/common/base/Predicate;->apply(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_4

    .line 261
    :cond_8
    new-instance v2, Landroidx/media3/datasource/HttpDataSource$InvalidContentTypeException;

    invoke-direct {v2, v0, v7}, Landroidx/media3/datasource/HttpDataSource$InvalidContentTypeException;-><init>(Ljava/lang/String;Landroidx/media3/datasource/DataSpec;)V

    throw v2

    .line 265
    :cond_9
    :goto_4
    iget v0, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseCode:I

    if-ne v0, v8, :cond_a

    iget-wide v11, v7, Landroidx/media3/datasource/DataSpec;->position:J

    cmp-long v0, v11, v9

    if-eqz v0, :cond_a

    iget-wide v11, v7, Landroidx/media3/datasource/DataSpec;->position:J

    goto :goto_5

    :cond_a
    move-wide v11, v9

    .line 266
    :goto_5
    iget-object v0, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseHeaders:Ljava/util/Map;

    invoke-static {v0}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->isCompressed(Ljava/util/Map;)Z

    move-result v0

    .line 267
    if-nez v0, :cond_d

    .line 268
    iget-wide v13, v7, Landroidx/media3/datasource/DataSpec;->length:J

    cmp-long v0, v13, v2

    if-eqz v0, :cond_b

    .line 269
    iget-wide v2, v7, Landroidx/media3/datasource/DataSpec;->length:J

    iput-wide v2, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    goto :goto_6

    .line 271
    :cond_b
    iget-object v0, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseHeaders:Ljava/util/Map;

    .line 273
    const-string v4, "Content-Length"

    invoke-static {v0, v4}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->getFirstHeader(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v4, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseHeaders:Ljava/util/Map;

    .line 274
    invoke-static {v4, v6}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->getFirstHeader(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 272
    invoke-static {v0, v4}, Landroidx/media3/datasource/HttpUtil;->getContentLength(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v13

    .line 275
    nop

    .line 276
    cmp-long v0, v13, v2

    if-eqz v0, :cond_c

    sub-long v2, v13, v11

    :cond_c
    iput-wide v2, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    .line 277
    goto :goto_6

    .line 280
    :cond_d
    iget-wide v2, v7, Landroidx/media3/datasource/DataSpec;->length:J

    iput-wide v2, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    .line 283
    :goto_6
    iput-boolean v5, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mTransferStarted:Z

    .line 284
    invoke-virtual/range {p0 .. p1}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->transferStarted(Landroidx/media3/datasource/DataSpec;)V

    .line 286
    cmp-long v0, v11, v9

    if-lez v0, :cond_e

    .line 287
    invoke-direct {p0, v11, v12, v7}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->skipFully(JLandroidx/media3/datasource/DataSpec;)V

    .line 289
    :cond_e
    iget-wide v2, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    return-wide v2

    .line 233
    :cond_f
    :goto_7
    iget v2, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseCode:I

    const/16 v3, 0x1a0

    if-ne v2, v3, :cond_10

    .line 234
    iget-object v2, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseHeaders:Ljava/util/Map;

    .line 235
    invoke-static {v2, v6}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->getFirstHeader(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroidx/media3/datasource/HttpUtil;->getDocumentSize(Ljava/lang/String;)J

    move-result-wide v11

    .line 236
    iget-wide v13, v7, Landroidx/media3/datasource/DataSpec;->position:J

    cmp-long v2, v13, v11

    if-nez v2, :cond_10

    .line 237
    iput-wide v9, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    .line 238
    iput-boolean v5, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mTransferStarted:Z

    .line 239
    invoke-virtual/range {p0 .. p1}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->transferStarted(Landroidx/media3/datasource/DataSpec;)V

    .line 240
    return-wide v9

    .line 243
    :cond_10
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->readResponseBody(Landroidx/media3/datasource/DataSpec;)[B

    move-result-object v8

    .line 244
    new-instance v9, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;

    iget v4, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseCode:I

    .line 247
    iget v2, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseCode:I

    if-ne v2, v3, :cond_11

    .line 248
    new-instance v0, Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;

    const/16 v2, 0x7d8

    invoke-direct {v0, v7, v2, v5}, Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;-><init>(Landroidx/media3/datasource/DataSpec;II)V

    move-object v5, v0

    goto :goto_8

    .line 252
    :cond_11
    move-object v5, v0

    :goto_8
    iget-object v6, v1, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mResponseHeaders:Ljava/util/Map;

    const/4 v0, 0x0

    move-object v2, v9

    move v3, v4

    move-object v4, v0

    move-object/from16 v7, p1

    invoke-direct/range {v2 .. v8}, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;-><init>(ILjava/lang/String;Ljava/io/IOException;Ljava/util/Map;Landroidx/media3/datasource/DataSpec;[B)V

    throw v9

    .line 214
    :cond_12
    new-instance v0, Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;

    const-string v2, "No response received"

    const/16 v3, 0x7d1

    invoke-direct {v0, v2, v7, v3, v5}, Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;-><init>(Ljava/lang/String;Landroidx/media3/datasource/DataSpec;II)V

    throw v0

    .line 208
    :catchall_0
    move-exception v0

    .line 209
    nop

    .line 210
    invoke-static {v0}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->toIOException(Ljava/lang/Throwable;)Ljava/io/IOException;

    move-result-object v0

    .line 209
    invoke-static {v0, v7, v5}, Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;->createForIOException(Ljava/io/IOException;Landroidx/media3/datasource/DataSpec;I)Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;

    move-result-object v0

    throw v0

    .line 204
    :catch_0
    move-exception v0

    .line 205
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 206
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    invoke-static {v0, v7, v5}, Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;->createForIOException(Ljava/io/IOException;Landroidx/media3/datasource/DataSpec;I)Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;

    move-result-object v0

    throw v0

    .line 161
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "DataSource is already open"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public read([BII)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/datasource/HttpDataSource$HttpDataSourceException;
        }
    .end annotation

    .line 295
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mTransferStarted:Z

    if-eqz v0, :cond_5

    .line 298
    if-nez p3, :cond_0

    .line 299
    const/4 p1, 0x0

    return p1

    .line 301
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    iget-wide v4, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gtz v0, :cond_1

    .line 302
    return v1

    .line 306
    :cond_1
    iget-wide v4, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_2

    int-to-long v4, p3

    iget-wide v6, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int p3, v4

    .line 307
    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->readFromStream([BII)I

    move-result p1

    .line 308
    if-ne p1, v1, :cond_3

    .line 309
    return v1

    .line 312
    :cond_3
    iget-wide p2, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    cmp-long p2, p2, v2

    if-eqz p2, :cond_4

    .line 313
    iget-wide p2, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mBytesRemaining:J

    .line 315
    :cond_4
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/HttpChannelDataSource;->bytesTransferred(I)V

    .line 316
    return p1

    .line 296
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "read() called before open()"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 126
    iget-object v0, p0, Lorg/mozilla/gecko/media/HttpChannelDataSource;->mRequestProperties:Landroidx/media3/datasource/HttpDataSource$RequestProperties;

    invoke-virtual {v0, p1, p2}, Landroidx/media3/datasource/HttpDataSource$RequestProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    return-void
.end method
