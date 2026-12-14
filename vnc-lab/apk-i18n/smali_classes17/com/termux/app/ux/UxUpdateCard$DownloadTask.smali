.class final Lcom/termux/app/ux/UxUpdateCard$DownloadTask;
.super Landroid/os/AsyncTask;
.source "UxUpdateCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxUpdateCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DownloadTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxUpdateCard;


# direct methods
.method private constructor <init>(Lcom/termux/app/ux/UxUpdateCard;)V
    .locals 0

    .line 380
    iput-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/termux/app/ux/UxUpdateCard;Lcom/termux/app/ux/UxUpdateCard$1;)V
    .locals 0

    .line 380
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;-><init>(Lcom/termux/app/ux/UxUpdateCard;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 380
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 383
    const-string v0, "GET"

    const/4 v1, 0x0

    aget-object p1, p1, v1

    .line 384
    nop

    .line 386
    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-virtual {v3}, Lcom/termux/app/ux/UxUpdateCard;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    .line 387
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "update-v"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v6}, Lcom/termux/app/ux/UxUpdateCard;->access$1000(Lcom/termux/app/ux/UxUpdateCard;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".apk"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 388
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 389
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 390
    :try_start_1
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 391
    const/16 v3, 0x3a98

    invoke-virtual {p1, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 392
    const/16 v5, 0x7530

    invoke-virtual {p1, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 393
    const-string v6, "User-Agent"

    const-string v7, "termux-to-go-updater"

    invoke-virtual {p1, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    .line 396
    const/16 v7, 0x12c

    if-lt v6, v7, :cond_1

    const/16 v8, 0x190

    if-ge v6, v8, :cond_1

    .line 397
    const-string v6, "Location"

    invoke-virtual {p1, v6}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 398
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 399
    nop

    .line 400
    if-eqz v6, :cond_0

    .line 403
    :try_start_2
    new-instance p1, Ljava/net/URL;

    invoke-direct {p1, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 404
    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 405
    :try_start_3
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 406
    invoke-virtual {p1, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 407
    invoke-virtual {p1, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 408
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v2, p1

    goto :goto_0

    .line 401
    :cond_0
    :try_start_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "\u91cd\u5b9a\u5411\u65e0\u5730\u5740"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 410
    :cond_1
    move-object v2, p1

    :goto_0
    const/16 p1, 0xc8

    if-lt v6, p1, :cond_5

    if-ge v6, v7, :cond_5

    .line 413
    new-instance p1, Ljava/io/BufferedInputStream;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 414
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 415
    const/16 v3, 0x4000

    new-array v3, v3, [B

    .line 417
    :goto_1
    invoke-virtual {p1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_2

    .line 418
    invoke-virtual {v0, v3, v1, v5}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    .line 420
    :cond_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 421
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 422
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 423
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v5, 0x100000

    cmp-long p1, v0, v5

    if-ltz p1, :cond_4

    .line 426
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OK:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 430
    if-eqz v2, :cond_3

    .line 431
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 426
    :cond_3
    return-object p1

    .line 424
    :cond_4
    :try_start_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "\u4e0b\u8f7d\u6587\u4ef6\u8fc7\u5c0f\uff0c\u53ef\u80fd\u4e0d\u662f APK"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 411
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4e0b\u8f7d HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 427
    :catchall_0
    move-exception v0

    move-object v2, p1

    goto :goto_2

    :catchall_1
    move-exception v0

    .line 428
    :goto_2
    :try_start_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ERR:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v0}, Lcom/termux/app/ux/UxUpdateCard;->access$500(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 430
    if-eqz v2, :cond_6

    .line 431
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 428
    :cond_6
    return-object p1

    .line 430
    :catchall_2
    move-exception p1

    if-eqz v2, :cond_7

    .line 431
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 433
    :cond_7
    throw p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 380
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 3

    .line 438
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxUpdateCard;->access$602(Lcom/termux/app/ux/UxUpdateCard;Z)Z

    .line 439
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v0}, Lcom/termux/app/ux/UxUpdateCard;->access$700(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 440
    if-eqz p1, :cond_1

    const-string v0, "ERR:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 446
    :cond_0
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 447
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 448
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$800(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    const-string v1, "\u4e0b\u8f7d\u5b8c\u6210\uff0c\u51c6\u5907\u5b89\u88c5\u2026"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 449
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$700(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    const-string v1, "\u5b89\u88c5"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxUpdateCard;->access$1500(Lcom/termux/app/ux/UxUpdateCard;Ljava/io/File;)V

    .line 451
    return-void

    .line 441
    :cond_1
    :goto_0
    if-nez p1, :cond_2

    const-string p1, "\u672a\u77e5\u9519\u8bef"

    goto :goto_1

    :cond_2
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 442
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v0}, Lcom/termux/app/ux/UxUpdateCard;->access$800(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4e0b\u8f7d\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 443
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$DownloadTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$700(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "\u91cd\u8bd5\u4e0b\u8f7d"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 444
    return-void
.end method
