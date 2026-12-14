.class Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;
.super Ljava/lang/Object;
.source "GeckoMediaDrmBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PostRequestTask"
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "PostRequestTask"


# instance fields
.field private volatile mCancelled:Z

.field private mDrmRequest:[B

.field private mPromiseId:I

.field private mResponseBody:[B

.field private mURL:Ljava/lang/String;

.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;


# direct methods
.method static bridge synthetic -$$Nest$fputmCancelled(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mCancelled:Z

    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;ILjava/lang/String;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x10,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 543
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 544
    iput p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mPromiseId:I

    .line 545
    iput-object p3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mURL:Ljava/lang/String;

    .line 546
    iput-object p4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mDrmRequest:[B

    .line 547
    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 551
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mCancelled:Z

    if-eqz v0, :cond_0

    .line 552
    return-void

    .line 554
    :cond_0
    nop

    .line 555
    nop

    .line 557
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URI;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mURL:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "&signedRequest="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mDrmRequest:[B

    invoke-direct {v3, v4}, Ljava/lang/String;-><init>([B)V

    const-string v4, "UTF-8"

    .line 558
    invoke-static {v3, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 559
    invoke-static {v1}, Lorg/mozilla/gecko/util/ProxySelector;->openConnectionWithProxy(Ljava/net/URI;)Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 560
    :try_start_1
    const-string v2, "POST"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 564
    const-string v2, "Accept"

    const-string v3, "*/*"

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    const-string v2, "User-Agent"

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-static {v3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->-$$Nest$mgetCDMUserAgent(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 566
    const-string v2, "Content-Type"

    const-string v3, "application/json"

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->connect()V

    .line 571
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 572
    const/16 v3, 0xc8

    if-ne v2, v3, :cond_3

    .line 573
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    sget-object v5, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 575
    :try_start_2
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 577
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 578
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 580
    :cond_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 581
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mResponseBody:[B

    .line 583
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mResponseBody:[B

    if-eqz v0, :cond_2

    const-string v0, "PostRequestTask"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "response length="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mResponseBody:[B

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/net/URISyntaxException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 584
    :cond_2
    move-object v0, v2

    goto :goto_1

    .line 589
    :catch_0
    move-exception v0

    goto :goto_2

    .line 587
    :catch_1
    move-exception v0

    goto/16 :goto_3

    .line 585
    :cond_3
    :try_start_3
    const-string v3, "PostRequestTask"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Provisioning, server returned HTTP error code :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/net/URISyntaxException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 592
    :goto_1
    if-eqz v1, :cond_4

    .line 593
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 596
    :cond_4
    if-eqz v0, :cond_7

    .line 597
    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_6

    goto/16 :goto_4

    .line 592
    :catchall_0
    move-exception v2

    move-object v6, v2

    move-object v2, v0

    move-object v0, v6

    goto/16 :goto_6

    .line 589
    :catch_2
    move-exception v2

    move-object v6, v2

    move-object v2, v0

    move-object v0, v6

    goto :goto_2

    .line 587
    :catch_3
    move-exception v2

    move-object v6, v2

    move-object v2, v0

    move-object v0, v6

    goto :goto_3

    .line 592
    :catchall_1
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    move-object v1, v2

    goto :goto_6

    .line 589
    :catch_4
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    move-object v1, v2

    .line 590
    :goto_2
    :try_start_5
    const-string v3, "PostRequestTask"

    const-string v4, "Got exception during creating uri ..."

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 592
    if-eqz v1, :cond_5

    .line 593
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 596
    :cond_5
    if-eqz v2, :cond_7

    .line 597
    :try_start_6
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_4

    .line 587
    :catch_5
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    move-object v1, v2

    .line 588
    :goto_3
    :try_start_7
    const-string v3, "PostRequestTask"

    const-string v4, "Got exception during posting provisioning request ..."

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 592
    if-eqz v1, :cond_6

    .line 593
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 596
    :cond_6
    if-eqz v2, :cond_7

    .line 597
    :try_start_8
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6

    goto :goto_4

    .line 599
    :catch_6
    move-exception v0

    .line 600
    const-string v1, "PostRequestTask"

    const-string v2, "Exception during closing in ..."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 602
    goto :goto_5

    .line 601
    :cond_7
    :goto_4
    nop

    .line 603
    :goto_5
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    monitor-enter v0

    .line 604
    :try_start_9
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mCancelled:Z

    if-nez v1, :cond_8

    .line 605
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    iget v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mPromiseId:I

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->mResponseBody:[B

    invoke-static {v1, v2, v3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->-$$Nest$monProvisionResponse(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;I[B)V

    .line 607
    :cond_8
    monitor-exit v0

    .line 608
    return-void

    .line 607
    :catchall_2
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    throw v1

    .line 592
    :catchall_3
    move-exception v0

    :goto_6
    if-eqz v1, :cond_9

    .line 593
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 596
    :cond_9
    if-eqz v2, :cond_a

    .line 597
    :try_start_a
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_7

    goto :goto_7

    .line 599
    :catch_7
    move-exception v1

    .line 600
    const-string v2, "PostRequestTask"

    const-string v3, "Exception during closing in ..."

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_8

    .line 601
    :cond_a
    :goto_7
    nop

    .line 602
    :goto_8
    throw v0
.end method
