.class Lcom/termux/app/ux/HttpFileServer$Handler;
.super Ljava/lang/Object;
.source "HttpFileServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/HttpFileServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Handler"
.end annotation


# instance fields
.field private final sock:Ljava/net/Socket;

.field final synthetic this$0:Lcom/termux/app/ux/HttpFileServer;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/HttpFileServer;Ljava/net/Socket;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/termux/app/ux/HttpFileServer$Handler;->this$0:Lcom/termux/app/ux/HttpFileServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    iput-object p2, p0, Lcom/termux/app/ux/HttpFileServer$Handler;->sock:Ljava/net/Socket;

    .line 125
    return-void
.end method

.method private chmod(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 665
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const-string v1, "/system/bin/chmod"

    .line 666
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v1, p2, p1}, [Ljava/lang/String;

    move-result-object p1

    .line 665
    invoke-virtual {v0, p1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    .line 666
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 668
    goto :goto_0

    .line 667
    :catchall_0
    move-exception p1

    .line 669
    :goto_0
    return-void
.end method

.method private copyUntilBoundary(Ljava/io/InputStream;Ljava/io/OutputStream;[B)J
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 857
    array-length v0, p3

    .line 858
    new-array v1, v0, [B

    .line 859
    nop

    .line 860
    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move v5, v2

    .line 862
    :goto_0
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v6

    if-ltz v6, :cond_3

    .line 863
    if-ne v5, v0, :cond_1

    .line 864
    if-eqz p2, :cond_0

    .line 865
    aget-byte v7, v1, v2

    invoke-virtual {p2, v7}, Ljava/io/OutputStream;->write(I)V

    .line 867
    :cond_0
    add-int/lit8 v7, v0, -0x1

    const/4 v8, 0x1

    invoke-static {v1, v8, v1, v2, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 868
    int-to-byte v6, v6

    aput-byte v6, v1, v7

    goto :goto_1

    .line 870
    :cond_1
    add-int/lit8 v7, v5, 0x1

    int-to-byte v6, v6

    aput-byte v6, v1, v5

    move v5, v7

    .line 872
    :goto_1
    if-ne v5, v0, :cond_2

    invoke-static {v1, p3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 873
    goto :goto_2

    .line 875
    :cond_2
    const-wide/16 v6, 0x1

    add-long/2addr v3, v6

    goto :goto_0

    .line 877
    :cond_3
    :goto_2
    if-eqz p2, :cond_4

    .line 878
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 879
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 881
    :cond_4
    return-wide v3
.end method

.method private directoryJson(Ljava/io/File;)Ljava/lang/String;
    .locals 9

    .line 371
    const-string v0, "/"

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    .line 372
    iget-object v2, p0, Lcom/termux/app/ux/HttpFileServer$Handler;->this$0:Lcom/termux/app/ux/HttpFileServer;

    invoke-static {v2}, Lcom/termux/app/ux/HttpFileServer;->access$300(Lcom/termux/app/ux/HttpFileServer;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    .line 373
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 374
    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 375
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 374
    :cond_1
    move-object v0, v1

    .line 379
    :goto_1
    goto :goto_2

    .line 377
    :catchall_0
    move-exception v1

    .line 378
    nop

    .line 380
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x1000

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 381
    const-string v2, "{\"ok\":true,\"path\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/termux/app/ux/HttpFileServer;->access$900(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 382
    const-string v2, ",\"root\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/termux/app/ux/HttpFileServer$Handler;->this$0:Lcom/termux/app/ux/HttpFileServer;

    invoke-static {v2}, Lcom/termux/app/ux/HttpFileServer;->access$300(Lcom/termux/app/ux/HttpFileServer;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/HttpFileServer;->access$800(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/HttpFileServer;->access$900(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    nop

    .line 384
    nop

    .line 386
    const-wide/16 v2, -0x1

    :try_start_1
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 387
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 388
    :try_start_2
    invoke-virtual {v0}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 390
    goto :goto_3

    .line 389
    :catchall_1
    move-exception v0

    goto :goto_3

    :catchall_2
    move-exception v0

    move-wide v4, v2

    .line 391
    :goto_3
    const-string v0, ",\"free\":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ",\"total\":"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 392
    const-string v0, ",\"items\":["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 394
    nop

    .line 395
    if-eqz p1, :cond_6

    .line 396
    array-length v0, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_4
    if-ge v2, v0, :cond_6

    aget-object v4, p1, v2

    .line 399
    :try_start_3
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 402
    nop

    .line 403
    add-int/lit8 v6, v3, 0x1

    if-lez v3, :cond_2

    .line 404
    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 406
    :cond_2
    const-string v3, "{\"n\":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/termux/app/ux/HttpFileServer;->access$900(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 407
    const-string v7, ",\"d\":"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 408
    const-string v7, ",\"s\":"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v5, :cond_3

    const-wide/16 v7, 0x0

    goto :goto_5

    :cond_3
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    :goto_5
    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 409
    const-string v7, ",\"m\":"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 410
    if-eqz v5, :cond_5

    .line 411
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 412
    const-string v4, ",\"c\":"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez v3, :cond_4

    const/4 v3, -0x1

    goto :goto_6

    :cond_4
    array-length v3, v3

    :goto_6
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 413
    goto :goto_7

    .line 414
    :cond_5
    const-string v3, ",\"t\":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/termux/app/ux/HttpFileServer;->access$1000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/termux/app/ux/HttpFileServer;->access$900(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 416
    :goto_7
    const/16 v3, 0x7d

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v3, v6

    goto :goto_8

    .line 400
    :catchall_3
    move-exception v4

    .line 401
    nop

    .line 396
    :goto_8
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_4

    .line 419
    :cond_6
    const-string p1, "]}"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 420
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private doUpload(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/lang/String;JLjava/io/File;Ljava/lang/String;Z)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 712
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v0, p3

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    const-string v5, "/"

    const-string v6, "ISO-8859-1"

    const-string v7, "\""

    const-string v8, "--"

    .line 713
    const/4 v10, 0x1

    if-eqz v0, :cond_0

    .line 714
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    .line 715
    const-string v12, "multipart/form-data"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 716
    const-string v12, "boundary="

    invoke-virtual {v11, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    .line 717
    if-ltz v11, :cond_0

    .line 718
    add-int/lit8 v11, v11, 0x9

    invoke-virtual {v0, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 719
    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-virtual {v0, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v11, 0x2

    if-lt v7, v11, :cond_1

    .line 720
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v10

    invoke-virtual {v0, v10, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 792
    :catchall_0
    move-exception v0

    goto/16 :goto_8

    .line 725
    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    const-string v7, "Bad Request"

    const/16 v11, 0x190

    if-eqz v0, :cond_f

    :try_start_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v12

    if-eqz v12, :cond_f

    const-wide/16 v12, 0x0

    cmp-long v12, p4, v12

    if-gtz v12, :cond_2

    goto/16 :goto_7

    .line 730
    :cond_2
    new-instance v12, Ljava/io/BufferedInputStream;

    const/high16 v13, 0x10000

    move-object/from16 v14, p1

    invoke-direct {v12, v14, v13}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 731
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v14

    .line 732
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\r\n--"

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 733
    invoke-direct {v1, v12, v14}, Lcom/termux/app/ux/HttpFileServer$Handler;->scanFor(Ljava/io/InputStream;[B)Z

    move-result v6

    if-nez v6, :cond_3

    .line 734
    invoke-static {v2, v11, v7}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 735
    invoke-static {v2}, Lcom/termux/app/ux/HttpFileServer;->access$200(Ljava/io/OutputStream;)V

    .line 736
    return-void

    .line 738
    :cond_3
    invoke-static {v12}, Lcom/termux/app/ux/HttpFileServer;->access$000(Ljava/io/InputStream;)Ljava/lang/String;

    .line 739
    nop

    .line 740
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v14, 0x0

    .line 743
    :goto_1
    nop

    .line 745
    const/4 v15, 0x0

    const/16 v16, 0x0

    .line 746
    :goto_2
    invoke-static {v12}, Lcom/termux/app/ux/HttpFileServer;->access$000(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_5

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v17

    if-lez v17, :cond_5

    .line 747
    nop

    .line 748
    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v15

    const-string v11, "content-disposition:"

    invoke-virtual {v15, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 749
    invoke-direct {v1, v10}, Lcom/termux/app/ux/HttpFileServer$Handler;->parseFilename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const/16 v11, 0x190

    const/4 v15, 0x1

    goto :goto_2

    .line 748
    :cond_4
    const/16 v11, 0x190

    const/4 v15, 0x1

    goto :goto_2

    .line 752
    :cond_5
    if-nez v15, :cond_6

    .line 753
    goto/16 :goto_5

    .line 755
    :cond_6
    if-eqz v16, :cond_9

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_7

    move/from16 p5, v14

    goto :goto_3

    .line 759
    :cond_7
    invoke-static/range {v16 .. v16}, Lcom/termux/app/ux/HttpFileServer;->access$1200(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v10}, Lcom/termux/app/ux/HttpFileServer;->access$1300(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    .line 760
    new-instance v11, Ljava/io/BufferedOutputStream;

    new-instance v15, Ljava/io/FileOutputStream;

    invoke-direct {v15, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v11, v15, v13}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    .line 762
    move/from16 p5, v14

    invoke-direct {v1, v12, v11, v0}, Lcom/termux/app/ux/HttpFileServer$Handler;->copyUntilBoundary(Ljava/io/InputStream;Ljava/io/OutputStream;[B)J

    move-result-wide v13

    .line 763
    move-object v15, v10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v15, v9, v10}, Ljava/io/File;->setLastModified(J)Z

    .line 764
    add-int/lit8 v9, p5, 0x1

    .line 765
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-lez v10, :cond_8

    .line 766
    const/16 v10, 0x2c

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 768
    :cond_8
    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/termux/app/ux/HttpFileServer;->access$900(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 769
    const-string v10, "HttpFileServer"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 p5, v9

    const-string v9, "uploaded "

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 770
    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " bytes -> "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 769
    invoke-static {v10, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v11, 0x0

    move/from16 v14, p5

    goto :goto_4

    .line 755
    :cond_9
    move/from16 p5, v14

    .line 757
    :goto_3
    const/4 v11, 0x0

    invoke-direct {v1, v12, v11, v0}, Lcom/termux/app/ux/HttpFileServer$Handler;->copyUntilBoundary(Ljava/io/InputStream;Ljava/io/OutputStream;[B)J

    move/from16 v14, p5

    .line 772
    :goto_4
    invoke-static {v12}, Lcom/termux/app/ux/HttpFileServer;->access$000(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v9

    .line 773
    if-eqz v9, :cond_b

    invoke-virtual {v9, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 774
    goto :goto_5

    .line 776
    :cond_a
    const/16 v11, 0x190

    const/high16 v13, 0x10000

    goto/16 :goto_1

    .line 777
    :cond_b
    :goto_5
    if-nez v14, :cond_c

    .line 778
    const/16 v0, 0x190

    invoke-static {v2, v0, v7}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 779
    invoke-static {v2}, Lcom/termux/app/ux/HttpFileServer;->access$200(Ljava/io/OutputStream;)V

    .line 780
    return-void

    .line 782
    :cond_c
    if-eqz p8, :cond_d

    .line 783
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"ok\":true,\"saved\":["

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "]}"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0xc8

    invoke-static {v2, v3, v0}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 784
    return-void

    .line 788
    :cond_d
    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    move-object v0, v4

    goto :goto_6

    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-static {v0}, Lcom/termux/app/ux/HttpFileServer;->access$1400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 789
    const-string v3, "Found"

    const/16 v4, 0x12e

    invoke-static {v2, v4, v3}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 790
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Location: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 791
    const-string v0, "Content-Length: 0\r\nConnection: close\r\n\r\n"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 798
    goto :goto_9

    .line 726
    :cond_f
    :goto_7
    const/16 v0, 0x190

    invoke-static {v2, v0, v7}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 727
    invoke-static {v2}, Lcom/termux/app/ux/HttpFileServer;->access$200(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 728
    return-void

    .line 794
    :goto_8
    :try_start_2
    const-string v0, "Upload Failed"

    const/16 v3, 0x1f4

    invoke-static {v2, v3, v0}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 795
    invoke-static {v2}, Lcom/termux/app/ux/HttpFileServer;->access$200(Ljava/io/OutputStream;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 797
    goto :goto_9

    .line 796
    :catch_0
    move-exception v0

    .line 799
    :goto_9
    return-void
.end method

.method private handle()V
    .locals 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/termux/app/ux/HttpFileServer$Handler;->sock:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 142
    iget-object v0, v1, Lcom/termux/app/ux/HttpFileServer$Handler;->sock:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    .line 143
    invoke-static {v2}, Lcom/termux/app/ux/HttpFileServer;->access$000(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 144
    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_c

    .line 147
    :cond_0
    const-string v4, " "

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 148
    array-length v4, v0

    const/4 v5, 0x2

    if-ge v4, v5, :cond_1

    .line 149
    return-void

    .line 151
    :cond_1
    const/4 v4, 0x0

    aget-object v5, v0, v4

    .line 152
    const/4 v6, 0x1

    aget-object v7, v0, v6

    .line 153
    nop

    .line 154
    nop

    .line 155
    nop

    .line 156
    nop

    .line 157
    nop

    .line 158
    const-wide/16 v8, -0x1

    const/4 v0, 0x0

    move/from16 v16, v4

    move-wide v10, v8

    move-wide v12, v10

    move-wide v14, v12

    move-object v9, v0

    move/from16 v8, v16

    .line 161
    :goto_0
    invoke-static {v2}, Lcom/termux/app/ux/HttpFileServer;->access$000(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    move/from16 v17, v4

    const-string v4, "-"

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v18

    if-lez v18, :cond_8

    .line 162
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 163
    const-string v1, "x-ux-upload:"

    invoke-virtual {v6, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 164
    const/4 v8, 0x1

    goto/16 :goto_2

    .line 165
    :cond_2
    const-string v1, "range:"

    invoke-virtual {v6, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 166
    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 167
    const/16 v1, 0x3d

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 168
    if-ltz v1, :cond_4

    .line 169
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 171
    :try_start_0
    aget-object v1, v0, v17

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    .line 172
    array-length v1, v0

    const/4 v4, 0x1

    if-le v1, v4, :cond_3

    aget-object v1, v0, v4

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 173
    aget-object v0, v0, v4

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 175
    :cond_3
    nop

    .line 177
    const/16 v16, 0x1

    goto :goto_1

    .line 176
    :catch_0
    move-exception v0

    .line 179
    :cond_4
    :goto_1
    goto :goto_2

    :cond_5
    const-string v1, "content-length:"

    invoke-virtual {v6, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 181
    const/16 v1, 0xf

    :try_start_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 183
    move-wide v10, v0

    goto :goto_2

    .line 182
    :catch_1
    move-exception v0

    .line 183
    goto :goto_2

    .line 184
    :cond_6
    const-string v1, "content-type:"

    invoke-virtual {v6, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 185
    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 187
    :cond_7
    :goto_2
    const/4 v6, 0x1

    move-object/from16 v1, p0

    move/from16 v4, v17

    goto/16 :goto_0

    .line 188
    :cond_8
    const-string v1, "GET"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v6, "Method Not Allowed"

    move-object/from16 v19, v2

    const-string v2, "POST"

    if-nez v0, :cond_9

    const-string v0, "HEAD"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 189
    const/16 v1, 0x195

    invoke-static {v3, v1, v6}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 190
    invoke-static {v3}, Lcom/termux/app/ux/HttpFileServer;->access$200(Ljava/io/OutputStream;)V

    .line 191
    return-void

    .line 193
    :cond_9
    nop

    .line 194
    const/16 v0, 0x3f

    invoke-virtual {v7, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 195
    if-ltz v0, :cond_a

    .line 196
    move-object/from16 v21, v3

    move/from16 v3, v17

    invoke-virtual {v7, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto :goto_3

    .line 195
    :cond_a
    move-object/from16 v21, v3

    move/from16 v3, v17

    move-object v3, v7

    .line 199
    :goto_3
    :try_start_2
    const-string v0, "UTF-8"

    invoke-static {v3, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 201
    goto :goto_4

    .line 200
    :catch_2
    move-exception v0

    .line 202
    :goto_4
    move-object/from16 v22, v5

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 203
    move-object/from16 v23, v7

    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    .line 202
    :cond_b
    move-object/from16 v23, v7

    const/4 v7, 0x1

    .line 206
    :goto_5
    const-string v0, "__ux/"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 207
    move-object/from16 v1, p0

    move-object v5, v3

    move-wide v7, v10

    move-object/from16 v2, v19

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move-object/from16 v6, v23

    invoke-direct/range {v1 .. v9}, Lcom/termux/app/ux/HttpFileServer$Handler;->handleApi(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 208
    move-object v3, v1

    return-void

    .line 212
    :cond_c
    move-object v7, v4

    move-object v4, v9

    move-object/from16 v9, v21

    move-object/from16 v29, v3

    move-object/from16 v3, p0

    move-wide/from16 v30, v10

    move-object/from16 v11, v29

    move-object/from16 v10, v22

    move-wide/from16 v21, v30

    :try_start_3
    new-instance v0, Ljava/io/File;

    move-object/from16 v23, v4

    iget-object v4, v3, Lcom/termux/app/ux/HttpFileServer$Handler;->this$0:Lcom/termux/app/ux/HttpFileServer;

    invoke-static {v4}, Lcom/termux/app/ux/HttpFileServer;->access$300(Lcom/termux/app/ux/HttpFileServer;)Ljava/io/File;

    move-result-object v4

    invoke-direct {v0, v4, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v4
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4

    .line 217
    nop

    .line 220
    :try_start_4
    iget-object v0, v3, Lcom/termux/app/ux/HttpFileServer$Handler;->this$0:Lcom/termux/app/ux/HttpFileServer;

    invoke-static {v0}, Lcom/termux/app/ux/HttpFileServer;->access$300(Lcom/termux/app/ux/HttpFileServer;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 223
    goto :goto_6

    .line 221
    :catch_3
    move-exception v0

    .line 222
    iget-object v0, v3, Lcom/termux/app/ux/HttpFileServer$Handler;->this$0:Lcom/termux/app/ux/HttpFileServer;

    invoke-static {v0}, Lcom/termux/app/ux/HttpFileServer;->access$300(Lcom/termux/app/ux/HttpFileServer;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 224
    :goto_6
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v24, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 225
    const/16 v0, 0x193

    const-string v1, "Forbidden"

    invoke-static {v9, v0, v1}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 226
    invoke-static {v9}, Lcom/termux/app/ux/HttpFileServer;->access$200(Ljava/io/OutputStream;)V

    .line 227
    return-void

    .line 224
    :cond_d
    move-object/from16 v24, v4

    .line 229
    :cond_e
    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const-string v3, "Connection: close\r\n\r\n"

    const-string v4, "Content-Length: "

    move/from16 v25, v0

    const-string v0, "OK"

    move-object/from16 v26, v3

    const-string v3, "\r\n"

    if-eqz v25, :cond_12

    .line 230
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 231
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p0

    move-object v3, v9

    move-object/from16 v2, v19

    move-wide/from16 v5, v21

    move-object/from16 v4, v23

    move-object/from16 v7, v24

    move v9, v8

    move-object v8, v0

    invoke-direct/range {v1 .. v9}, Lcom/termux/app/ux/HttpFileServer$Handler;->doUpload(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/lang/String;JLjava/io/File;Ljava/lang/String;Z)V

    .line 232
    return-void

    .line 234
    :cond_f
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->access$400()[B

    move-result-object v2

    .line 235
    if-nez v2, :cond_10

    .line 236
    const/16 v0, 0x1f4

    const-string v1, "Web UI Missing"

    invoke-static {v9, v0, v1}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 237
    invoke-static {v9}, Lcom/termux/app/ux/HttpFileServer;->access$200(Ljava/io/OutputStream;)V

    .line 238
    return-void

    .line 240
    :cond_10
    const/16 v5, 0xc8

    invoke-static {v9, v5, v0}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 241
    const-string v0, "Content-Type: text/html; charset=utf-8\r\n"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v4, v2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 243
    const-string v0, "Cache-Control: no-cache\r\n"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 244
    invoke-virtual/range {v26 .. v26}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 245
    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 246
    invoke-virtual {v9, v2}, Ljava/io/OutputStream;->write([B)V

    .line 248
    :cond_11
    return-void

    .line 250
    :cond_12
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 251
    const/16 v1, 0x195

    invoke-static {v9, v1, v6}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 252
    invoke-static {v9}, Lcom/termux/app/ux/HttpFileServer;->access$200(Ljava/io/OutputStream;)V

    .line 253
    return-void

    .line 255
    :cond_13
    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_14

    move-object v3, v9

    goto/16 :goto_b

    .line 260
    :cond_14
    move-object v6, v1

    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 261
    move-object/from16 v22, v10

    const-wide/16 v10, 0x0

    cmp-long v8, v1, v10

    move-wide/from16 v19, v10

    const-string v10, "Content-Type: "

    if-nez v8, :cond_15

    .line 264
    const/16 v5, 0xc8

    invoke-static {v9, v5, v0}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 265
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/HttpFileServer;->access$500(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 266
    const-string v0, "Content-Length: 0\r\nAccept-Ranges: bytes\r\nConnection: close\r\n\r\n"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 267
    return-void

    .line 269
    :cond_15
    nop

    .line 270
    const-wide/16 v27, 0x1

    move-object v8, v10

    sub-long v10, v1, v27

    .line 271
    nop

    .line 272
    if-eqz v16, :cond_19

    .line 273
    cmp-long v16, v12, v19

    if-ltz v16, :cond_17

    .line 276
    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    .line 277
    nop

    .line 278
    cmp-long v16, v14, v12

    if-ltz v16, :cond_16

    .line 279
    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    .line 281
    :cond_16
    move-wide/from16 v29, v12

    move-wide v12, v10

    move-wide/from16 v10, v29

    const/16 v18, 0x1

    goto :goto_8

    .line 282
    :cond_17
    cmp-long v12, v14, v19

    if-ltz v12, :cond_18

    .line 284
    sub-long v12, v1, v14

    move-wide/from16 v14, v19

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    .line 285
    nop

    .line 286
    move-wide/from16 v29, v12

    move-wide v12, v10

    move-wide/from16 v10, v29

    const/16 v18, 0x1

    goto :goto_8

    .line 282
    :cond_18
    move-wide/from16 v14, v19

    goto :goto_7

    .line 272
    :cond_19
    move-wide/from16 v14, v19

    .line 289
    :goto_7
    move-wide v12, v10

    move-wide v10, v14

    const/16 v18, 0x0

    :goto_8
    cmp-long v14, v10, v1

    if-gez v14, :cond_1d

    cmp-long v14, v12, v10

    if-gez v14, :cond_1a

    move-object v3, v9

    goto/16 :goto_a

    .line 294
    :cond_1a
    sub-long v14, v12, v10

    add-long v14, v14, v27

    .line 295
    if-eqz v18, :cond_1b

    .line 296
    const-string v0, "HTTP/1.1 206 Partial Content\r\n"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v6

    const-string v6, "Content-Range: bytes "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    goto :goto_9

    .line 299
    :cond_1b
    move-object/from16 v16, v6

    const/16 v5, 0xc8

    invoke-static {v9, v5, v0}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 301
    :goto_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/HttpFileServer;->access$500(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 303
    const-string v0, "Accept-Ranges: bytes\r\n"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 304
    invoke-virtual/range {v26 .. v26}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/io/OutputStream;->write([B)V

    .line 305
    move-object/from16 v6, v16

    move-object/from16 v4, v22

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 306
    move-object/from16 v1, p0

    move-object v3, v9

    move-wide v4, v10

    move-wide v6, v14

    move-object/from16 v2, v24

    invoke-direct/range {v1 .. v7}, Lcom/termux/app/ux/HttpFileServer$Handler;->streamFile(Ljava/io/File;Ljava/io/OutputStream;JJ)V

    .line 308
    :cond_1c
    return-void

    .line 289
    :cond_1d
    move-object v3, v9

    .line 290
    :goto_a
    const/16 v0, 0x1a0

    const-string v1, "Requested Range Not Satisfiable"

    invoke-static {v3, v0, v1}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 291
    invoke-static {v3}, Lcom/termux/app/ux/HttpFileServer;->access$200(Ljava/io/OutputStream;)V

    .line 292
    return-void

    .line 255
    :cond_1e
    move-object v3, v9

    .line 256
    :goto_b
    const/16 v0, 0x194

    const-string v1, "Not Found"

    invoke-static {v3, v0, v1}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 257
    invoke-static {v3}, Lcom/termux/app/ux/HttpFileServer;->access$200(Ljava/io/OutputStream;)V

    .line 258
    return-void

    .line 213
    :catch_4
    move-exception v0

    move-object v3, v9

    .line 214
    const/16 v0, 0x190

    const-string v1, "Bad Request"

    invoke-static {v3, v0, v1}, Lcom/termux/app/ux/HttpFileServer;->access$100(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 215
    invoke-static {v3}, Lcom/termux/app/ux/HttpFileServer;->access$200(Ljava/io/OutputStream;)V

    .line 216
    return-void

    .line 145
    :cond_1f
    :goto_c
    return-void
.end method

.method private handleApi(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 313
    const-string v2, "POST"

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "{\"ok\":false,\"error\":\"method not allowed\"}"

    const/16 v4, 0x195

    if-eqz v2, :cond_1

    .line 314
    const-string v0, "__ux/save"

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 315
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p5

    move-wide v4, p6

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/HttpFileServer$Handler;->handleSave(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/lang/String;JLjava/lang/String;)V

    .line 316
    return-void

    .line 318
    :cond_0
    invoke-static {p2, v4, v3}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 319
    return-void

    .line 321
    :cond_1
    const-string v7, "GET"

    invoke-virtual {v7, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    const-string v7, "HEAD"

    invoke-virtual {v7, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 322
    invoke-static {p2, v4, v3}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 323
    return-void

    .line 325
    :cond_2
    const-string v0, "__ux/text"

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 326
    invoke-direct {p0, p2, p5}, Lcom/termux/app/ux/HttpFileServer$Handler;->handleText(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 327
    return-void

    .line 329
    :cond_3
    const-string v0, "__ux/list"

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x194

    if-nez v0, :cond_4

    .line 330
    const-string v0, "{\"ok\":false,\"error\":\"unknown endpoint\"}"

    invoke-static {p2, v1, v0}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 331
    return-void

    .line 333
    :cond_4
    const-string v0, "path"

    invoke-static {p5, v0}, Lcom/termux/app/ux/HttpFileServer;->access$700(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 334
    invoke-direct {p0, v0}, Lcom/termux/app/ux/HttpFileServer$Handler;->resolveInRoot(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 335
    if-nez v0, :cond_5

    .line 336
    const-string v0, "{\"ok\":false,\"error\":\"not found\"}"

    invoke-static {p2, v1, v0}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 337
    return-void

    .line 339
    :cond_5
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_6

    .line 340
    const-string v0, "{\"ok\":false,\"error\":\"not a directory\"}"

    invoke-static {p2, v1, v0}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 341
    return-void

    .line 343
    :cond_6
    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-nez v1, :cond_7

    .line 344
    const/16 v0, 0x193

    const-string v1, "{\"ok\":false,\"error\":\"permission denied\"}"

    invoke-static {p2, v0, v1}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 345
    return-void

    .line 347
    :cond_7
    const/16 v1, 0xc8

    invoke-direct {p0, v0}, Lcom/termux/app/ux/HttpFileServer$Handler;->directoryJson(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v1, v0}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 348
    return-void
.end method

.method private handleSave(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/lang/String;JLjava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 524
    const-wide/16 v0, 0x0

    cmp-long p6, p4, v0

    if-gez p6, :cond_0

    .line 525
    const/16 p1, 0x19b

    const-string p3, "{\"ok\":false,\"error\":\"length required\"}"

    invoke-static {p2, p1, p3}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 526
    return-void

    .line 528
    :cond_0
    const-wide/32 v0, 0x1000000

    cmp-long p6, p4, v0

    if-lez p6, :cond_1

    .line 529
    const/16 p1, 0x19d

    const-string p3, "{\"ok\":false,\"error\":\"file too large to edit\"}"

    invoke-static {p2, p1, p3}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 530
    return-void

    .line 534
    :cond_1
    long-to-int p4, p4

    invoke-direct {p0, p1, p4}, Lcom/termux/app/ux/HttpFileServer$Handler;->readBody(Ljava/io/InputStream;I)[B

    move-result-object p1

    .line 535
    const/16 p4, 0x190

    if-nez p1, :cond_2

    .line 536
    const-string p1, "{\"ok\":false,\"error\":\"truncated body\"}"

    invoke-static {p2, p4, p1}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 537
    return-void

    .line 539
    :cond_2
    const-string p5, "path"

    invoke-static {p3, p5}, Lcom/termux/app/ux/HttpFileServer;->access$700(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-direct {p0, p5}, Lcom/termux/app/ux/HttpFileServer$Handler;->resolveInRoot(Ljava/lang/String;)Ljava/io/File;

    move-result-object p5

    .line 540
    const/16 p6, 0x194

    if-nez p5, :cond_3

    .line 541
    const-string p1, "{\"ok\":false,\"error\":\"not found\"}"

    invoke-static {p2, p6, p1}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 542
    return-void

    .line 544
    :cond_3
    invoke-virtual {p5}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 545
    const-string p1, "{\"ok\":false,\"error\":\"is a directory\"}"

    invoke-static {p2, p4, p1}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 546
    return-void

    .line 548
    :cond_4
    invoke-virtual {p5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 549
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_5

    goto/16 :goto_8

    .line 553
    :cond_5
    invoke-virtual {p5}, Ljava/io/File;->exists()Z

    move-result p6

    const/16 v1, 0x193

    if-eqz p6, :cond_7

    invoke-virtual {p5}, Ljava/io/File;->isFile()Z

    move-result p6

    if-eqz p6, :cond_6

    invoke-virtual {p5}, Ljava/io/File;->canWrite()Z

    move-result p6

    if-nez p6, :cond_7

    .line 554
    :cond_6
    const-string p1, "{\"ok\":false,\"error\":\"permission denied\"}"

    invoke-static {p2, v1, p1}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 555
    return-void

    .line 557
    :cond_7
    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result p6

    if-nez p6, :cond_8

    .line 558
    const-string p1, "{\"ok\":false,\"error\":\"directory not writable\"}"

    invoke-static {p2, v1, p1}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 559
    return-void

    .line 561
    :cond_8
    const-string p6, "enc"

    invoke-static {p3, p6}, Lcom/termux/app/ux/HttpFileServer;->access$700(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p6

    .line 562
    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "utf-8"

    if-nez v1, :cond_9

    .line 563
    move-object p6, v2

    .line 567
    :cond_9
    :try_start_0
    invoke-static {p6}, Lcom/termux/app/ux/HttpFileServer;->access$1100(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 571
    nop

    .line 572
    const-string v1, "bom"

    invoke-static {p3, v1}, Lcom/termux/app/ux/HttpFileServer;->access$700(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "1"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 573
    const-string v4, "crlf"

    invoke-static {p3, v4}, Lcom/termux/app/ux/HttpFileServer;->access$700(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v3, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    .line 574
    new-instance v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v3, p1, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 575
    if-eqz p3, :cond_a

    .line 576
    const-string p1, "\r\n"

    const-string p3, "\n"

    invoke-virtual {v3, p1, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p3, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 578
    :cond_a
    invoke-virtual {v3, p4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 579
    const/4 p3, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_b

    invoke-virtual {p4}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_b

    .line 580
    array-length p4, p1

    const/4 v1, 0x3

    add-int/2addr p4, v1

    new-array p4, p4, [B

    .line 581
    const/16 v2, -0x11

    aput-byte v2, p4, v3

    .line 582
    const/16 v2, -0x45

    aput-byte v2, p4, p3

    .line 583
    const/4 v2, 0x2

    const/16 v4, -0x41

    aput-byte v4, p4, v2

    .line 584
    array-length v2, p1

    invoke-static {p1, v3, p4, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 585
    move-object p1, p4

    .line 587
    :cond_b
    invoke-virtual {p5}, Ljava/io/File;->canExecute()Z

    move-result p4

    .line 590
    invoke-virtual {p5}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-direct {p0, p5}, Lcom/termux/app/ux/HttpFileServer$Handler;->modeOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_c
    const/4 v1, 0x0

    .line 591
    :goto_0
    new-instance v2, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".uxsavetmp"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 592
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 594
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 595
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 597
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 599
    goto :goto_1

    .line 598
    :catchall_0
    move-exception v4

    .line 602
    :goto_1
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 604
    goto :goto_2

    .line 603
    :catch_0
    move-exception v0

    .line 605
    nop

    .line 606
    :goto_2
    invoke-virtual {v2, p5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    .line 607
    if-nez v0, :cond_d

    .line 609
    new-instance p3, Ljava/io/FileOutputStream;

    invoke-direct {p3, p5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 611
    :try_start_4
    invoke-virtual {p3, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 612
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 615
    :try_start_5
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .line 617
    goto :goto_3

    .line 616
    :catch_1
    move-exception p3

    .line 618
    nop

    .line 620
    :goto_3
    :try_start_6
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 622
    goto :goto_4

    .line 621
    :catchall_1
    move-exception p3

    .line 623
    :goto_4
    goto :goto_6

    .line 614
    :catchall_2
    move-exception p1

    .line 615
    :try_start_7
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    .line 617
    goto :goto_5

    .line 616
    :catch_2
    move-exception p2

    .line 618
    :goto_5
    throw p1

    .line 624
    :cond_d
    if-eqz v1, :cond_e

    .line 625
    invoke-direct {p0, p5, v1}, Lcom/termux/app/ux/HttpFileServer$Handler;->chmod(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_6

    .line 627
    :cond_e
    invoke-virtual {p5, p3, v3}, Ljava/io/File;->setReadable(ZZ)Z

    .line 628
    invoke-virtual {p5, p3, v3}, Ljava/io/File;->setWritable(ZZ)Z

    .line 629
    if-eqz p4, :cond_f

    .line 630
    invoke-virtual {p5, p3, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 634
    :cond_f
    :goto_6
    new-instance p3, Ljava/lang/StringBuilder;

    const/16 p4, 0x60

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 635
    const-string p4, "{\"ok\":true,\"size\":"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p5}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p4

    .line 636
    const-string p5, ",\"enc\":"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-static {p6}, Lcom/termux/app/ux/HttpFileServer;->access$900(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    .line 637
    const-string p5, ",\"saved\":"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    array-length p1, p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 638
    const/16 p4, 0x7d

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 639
    const/16 p1, 0xc8

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p1, p3}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 640
    return-void

    .line 601
    :catchall_3
    move-exception p1

    .line 602
    :try_start_8
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3

    .line 604
    goto :goto_7

    .line 603
    :catch_3
    move-exception p2

    .line 605
    :goto_7
    throw p1

    .line 568
    :catchall_4
    move-exception p1

    .line 569
    const-string p1, "{\"ok\":false,\"error\":\"unsupported encoding\"}"

    invoke-static {p2, p4, p1}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 570
    return-void

    .line 550
    :cond_10
    :goto_8
    const-string p1, "{\"ok\":false,\"error\":\"directory missing\"}"

    invoke-static {p2, p6, p1}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 551
    return-void
.end method

.method private handleText(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 437
    const-string v0, "UTF-8"

    const-string v1, "path"

    invoke-static {p2, v1}, Lcom/termux/app/ux/HttpFileServer;->access$700(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/HttpFileServer$Handler;->resolveInRoot(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 438
    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_b

    .line 442
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 443
    nop

    .line 445
    const/high16 v4, 0x100000

    :try_start_0
    const-string v5, "max"

    invoke-static {p2, v5}, Lcom/termux/app/ux/HttpFileServer;->access$700(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 446
    if-lez p2, :cond_1

    .line 447
    const/16 v5, 0x1000

    invoke-static {p2, v5}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/high16 v5, 0x400000

    invoke-static {p2, v5}, Ljava/lang/Math;->min(II)I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v4, p2

    .line 450
    :cond_1
    goto :goto_0

    .line 449
    :catchall_0
    move-exception p2

    .line 451
    :goto_0
    int-to-long v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int p2, v4

    .line 452
    new-array v4, p2, [B

    .line 453
    nop

    .line 454
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 v1, 0x0

    move v6, v1

    .line 456
    :goto_1
    if-ge v6, p2, :cond_3

    .line 457
    sub-int v7, p2, v6

    :try_start_1
    invoke-virtual {v5, v4, v6, v7}, Ljava/io/FileInputStream;->read([BII)I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 458
    if-gez v7, :cond_2

    .line 459
    goto :goto_3

    .line 461
    :cond_2
    add-int/2addr v6, v7

    .line 462
    goto :goto_1

    .line 464
    :catchall_1
    move-exception p1

    .line 465
    :try_start_2
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 467
    goto :goto_2

    .line 466
    :catch_0
    move-exception p2

    .line 468
    :goto_2
    throw p1

    .line 465
    :cond_3
    :goto_3
    :try_start_3
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 467
    goto :goto_4

    .line 466
    :catch_1
    move-exception p2

    .line 468
    nop

    .line 469
    :goto_4
    const/16 p2, 0x2000

    invoke-static {v6, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 470
    move v5, v1

    :goto_5
    const/16 v7, 0xc8

    if-ge v5, p2, :cond_5

    .line 471
    aget-byte v8, v4, v5

    if-nez v8, :cond_4

    .line 472
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "{\"ok\":false,\"binary\":true,\"error\":\"binary file\",\"size\":"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "}"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v7, p2}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 474
    return-void

    .line 470
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 477
    :cond_5
    const/4 p2, 0x3

    const/4 v5, 0x1

    if-lt v6, p2, :cond_6

    aget-byte v8, v4, v1

    and-int/lit16 v8, v8, 0xff

    const/16 v9, 0xef

    if-ne v8, v9, :cond_6

    aget-byte v8, v4, v5

    and-int/lit16 v8, v8, 0xff

    const/16 v9, 0xbb

    if-ne v8, v9, :cond_6

    const/4 v8, 0x2

    aget-byte v8, v4, v8

    and-int/lit16 v8, v8, 0xff

    const/16 v9, 0xbf

    if-ne v8, v9, :cond_6

    move v8, v5

    goto :goto_6

    :cond_6
    move v8, v1

    .line 479
    :goto_6
    if-eqz v8, :cond_7

    goto :goto_7

    :cond_7
    move p2, v1

    .line 480
    :goto_7
    nop

    .line 481
    nop

    .line 483
    :try_start_4
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v9

    .line 484
    invoke-virtual {v9}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v9

    sget-object v10, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    .line 485
    invoke-virtual {v9, v10}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v9

    sget-object v10, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    .line 486
    invoke-virtual {v9, v10}, Ljava/nio/charset/CharsetDecoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v9

    .line 487
    sub-int v10, v6, p2

    invoke-static {v4, p2, v10}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 490
    goto :goto_8

    .line 488
    :catchall_2
    move-exception v9

    .line 489
    const/4 v9, 0x0

    .line 491
    :goto_8
    const-string v10, "utf-8"

    if-nez v9, :cond_8

    .line 495
    :try_start_5
    new-instance v9, Ljava/lang/String;

    sub-int v11, v6, p2

    const-string v12, "GB18030"

    invoke-direct {v9, v4, p2, v11, v12}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 496
    const-string v10, "gb18030"
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 499
    goto :goto_9

    .line 497
    :catchall_3
    move-exception v9

    .line 498
    new-instance v9, Ljava/lang/String;

    sub-int v11, v6, p2

    invoke-direct {v9, v4, p2, v11, v0}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 501
    :cond_8
    :goto_9
    const-string p2, "\r\n"

    invoke-virtual {v9, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    if-ltz p2, :cond_9

    move p2, v5

    goto :goto_a

    :cond_9
    move p2, v1

    .line 502
    :goto_a
    new-instance v0, Ljava/lang/StringBuilder;

    add-int/lit16 v4, v6, 0xc8

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 503
    const-string v4, "{\"ok\":true,\"size\":"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 504
    const-string v11, ",\"shown\":"

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 505
    const-string v11, ",\"truncated\":"

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    int-to-long v11, v6

    cmp-long v2, v11, v2

    if-gez v2, :cond_a

    move v1, v5

    :cond_a
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 506
    const-string v2, ",\"enc\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v10}, Lcom/termux/app/ux/HttpFileServer;->access$900(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 507
    const-string v2, ",\"bom\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 508
    const-string v2, ",\"crlf\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 509
    const-string v1, ",\"text\":"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {v9}, Lcom/termux/app/ux/HttpFileServer;->access$900(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 510
    const/16 v1, 0x7d

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 511
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v7, p2}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 512
    return-void

    .line 439
    :cond_b
    :goto_b
    const/16 p2, 0x194

    const-string v0, "{\"ok\":false,\"error\":\"not found\"}"

    invoke-static {p1, p2, v0}, Lcom/termux/app/ux/HttpFileServer;->access$600(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 440
    return-void
.end method

.method private modeOf(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 645
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const-string v1, "/system/bin/stat"

    const-string v2, "-c"

    const-string v3, "%a"

    .line 646
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v1, v2, v3, p1}, [Ljava/lang/String;

    move-result-object p1

    .line 645
    invoke-virtual {v0, p1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    .line 647
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    .line 648
    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 649
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 650
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 651
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    .line 652
    if-eqz v1, :cond_0

    .line 653
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 654
    const-string v0, "[0-7]{3,4}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 655
    return-object p1

    .line 659
    :cond_0
    goto :goto_0

    .line 658
    :catchall_0
    move-exception p1

    .line 660
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private parseFilename(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 807
    nop

    .line 808
    const-string v0, "filename*="

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 809
    if-ltz v0, :cond_3

    .line 810
    add-int/lit8 v0, v0, 0xa

    .line 811
    const/16 v1, 0x3b

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 812
    if-le v1, v0, :cond_0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 813
    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v1, v3, :cond_1

    .line 814
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 816
    :cond_1
    const-string v1, "\'\'"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 817
    if-lez v1, :cond_2

    .line 818
    add-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 820
    :cond_2
    invoke-static {v0}, Lcom/termux/app/ux/HttpFileServer;->access$1500(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 809
    :cond_3
    const/4 v0, 0x0

    .line 822
    :goto_1
    if-nez v0, :cond_4

    .line 823
    const-string v1, "filename=\""

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 824
    if-ltz v1, :cond_4

    .line 825
    add-int/lit8 v2, v1, 0xa

    const/16 v3, 0x22

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 826
    add-int/lit8 v1, v1, 0x9

    if-le v3, v1, :cond_4

    .line 827
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/HttpFileServer;->access$1600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 831
    :cond_4
    return-object v0
.end method

.method private readBody(Ljava/io/InputStream;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 673
    new-array v0, p2, [B

    .line 674
    const/4 v1, 0x0

    .line 675
    :goto_0
    if-ge v1, p2, :cond_1

    .line 676
    sub-int v2, p2, v1

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 677
    if-gez v2, :cond_0

    .line 678
    const/4 p1, 0x0

    return-object p1

    .line 680
    :cond_0
    add-int/2addr v1, v2

    .line 681
    goto :goto_0

    .line 682
    :cond_1
    return-object v0
.end method

.method private resolveInRoot(Ljava/lang/String;)Ljava/io/File;
    .locals 4

    .line 353
    const/4 v0, 0x0

    if-nez p1, :cond_0

    :try_start_0
    const-string p1, ""

    goto :goto_0

    .line 363
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 354
    :cond_0
    :goto_0
    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 355
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 357
    :cond_1
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/termux/app/ux/HttpFileServer$Handler;->this$0:Lcom/termux/app/ux/HttpFileServer;

    invoke-static {v2}, Lcom/termux/app/ux/HttpFileServer;->access$300(Lcom/termux/app/ux/HttpFileServer;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    .line 358
    iget-object v1, p0, Lcom/termux/app/ux/HttpFileServer$Handler;->this$0:Lcom/termux/app/ux/HttpFileServer;

    invoke-static {v1}, Lcom/termux/app/ux/HttpFileServer;->access$300(Lcom/termux/app/ux/HttpFileServer;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    .line 359
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_2

    .line 360
    return-object v0

    .line 362
    :cond_2
    return-object p1

    .line 364
    :goto_1
    return-object v0
.end method

.method private scanFor(Ljava/io/InputStream;[B)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 836
    array-length v0, p2

    .line 837
    new-array v1, v0, [B

    .line 838
    const/4 v2, 0x0

    move v3, v2

    .line 840
    :cond_0
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v4

    if-ltz v4, :cond_2

    .line 841
    const/4 v5, 0x1

    if-ne v3, v0, :cond_1

    .line 842
    add-int/lit8 v6, v0, -0x1

    invoke-static {v1, v5, v1, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 843
    int-to-byte v4, v4

    aput-byte v4, v1, v6

    goto :goto_0

    .line 845
    :cond_1
    add-int/lit8 v6, v3, 0x1

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    move v3, v6

    .line 847
    :goto_0
    if-ne v3, v0, :cond_0

    invoke-static {v1, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 848
    return v5

    .line 851
    :cond_2
    return v2
.end method

.method private streamFile(Ljava/io/File;Ljava/io/OutputStream;JJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 686
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 688
    const/high16 p1, 0x10000

    :try_start_0
    new-array v1, p1, [B

    .line 689
    invoke-virtual {v0, p3, p4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 690
    nop

    .line 691
    :goto_0
    const-wide/16 p3, 0x0

    cmp-long p3, p5, p3

    if-lez p3, :cond_1

    .line 692
    int-to-long p3, p1

    invoke-static {p3, p4, p5, p6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p3

    long-to-int p3, p3

    const/4 p4, 0x0

    invoke-virtual {v0, v1, p4, p3}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result p3

    .line 693
    if-gez p3, :cond_0

    .line 694
    goto :goto_1

    .line 696
    :cond_0
    invoke-virtual {p2, v1, p4, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 697
    int-to-long p3, p3

    sub-long/2addr p5, p3

    .line 698
    goto :goto_0

    .line 699
    :cond_1
    :goto_1
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 702
    :try_start_1
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 704
    goto :goto_2

    .line 703
    :catch_0
    move-exception p1

    .line 705
    nop

    .line 706
    :goto_2
    return-void

    .line 701
    :catchall_0
    move-exception p1

    .line 702
    :try_start_2
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 704
    goto :goto_3

    .line 703
    :catch_1
    move-exception p2

    .line 705
    :goto_3
    throw p1
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 130
    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/HttpFileServer$Handler;->handle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 134
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/HttpFileServer$Handler;->sock:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    .line 136
    :goto_0
    goto :goto_1

    .line 135
    :catch_0
    move-exception v0

    .line 137
    goto :goto_1

    .line 131
    :catchall_0
    move-exception v0

    .line 134
    iget-object v0, p0, Lcom/termux/app/ux/HttpFileServer$Handler;->sock:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 138
    :goto_1
    return-void
.end method
