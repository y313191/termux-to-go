.class public Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;
.super Landroid/print/PrintDocumentAdapter;
.source "GeckoViewPrintDocumentAdapter.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GVPrintDocumentAdapter"

.field private static final PRINT_NAME_DEFAULT:Ljava/lang/String; = "Document"


# instance fields
.field private mDoDeleteTmpPdf:Ljava/lang/Boolean;

.field private mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private mPdfFile:Ljava/io/File;

.field private mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mPrintName:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$W3axu-EIOh5w-clfCPHySNP_5Po(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->lambda$onWrite$0(Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e-WrbmzkoOQYZ9mY25feYHwwzm0(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->lambda$onWrite$1(Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1

    .line 77
    invoke-direct {p0}, Landroid/print/PrintDocumentAdapter;-><init>()V

    .line 31
    const-string v0, "Document"

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    .line 35
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;

    .line 78
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPdfFile:Ljava/io/File;

    .line 79
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mDoDeleteTmpPdf:Ljava/lang/Boolean;

    .line 80
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPdfFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    .line 81
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Landroid/content/Context;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Landroid/print/PrintDocumentAdapter;-><init>()V

    .line 31
    const-string v0, "Document"

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    .line 35
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;

    .line 46
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mDoDeleteTmpPdf:Ljava/lang/Boolean;

    .line 47
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->pdfInputStreamToFile(Ljava/io/InputStream;Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;

    .line 48
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Landroid/content/Context;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Landroid/content/Context;",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 61
    invoke-direct {p0}, Landroid/print/PrintDocumentAdapter;-><init>()V

    .line 31
    const-string v0, "Document"

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    .line 35
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;

    .line 62
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mDoDeleteTmpPdf:Ljava/lang/Boolean;

    .line 63
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->pdfInputStreamToFile(Ljava/io/InputStream;Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;

    .line 64
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;

    .line 65
    return-void
.end method

.method private deleteTempPdf()V
    .locals 2

    .line 225
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mDoDeleteTmpPdf:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 226
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPdfFile:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 227
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPdfFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 229
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz v0, :cond_1

    .line 230
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v1, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 240
    :cond_1
    goto :goto_0

    .line 237
    :catch_0
    move-exception v0

    .line 241
    :goto_0
    return-void
.end method

.method static synthetic lambda$deleteTempPdf$0(Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 232
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 233
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$onWrite$0(Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 2

    .line 194
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v1, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    goto :goto_0

    .line 204
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPdfFile:Ljava/io/File;

    invoke-direct {p0, v0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->onWritePdf(Ljava/io/File;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    .line 206
    :goto_0
    return-void
.end method

.method private synthetic lambda$onWrite$1(Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 197
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    const-string v1, "Document"

    if-ne v0, v1, :cond_0

    .line 198
    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    .line 200
    :cond_0
    invoke-direct {p0, p3, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->onWritePdf(Ljava/io/File;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    .line 201
    const/4 p1, 0x0

    return-object p1
.end method

.method static synthetic lambda$pdfInputStreamToFile$0(Lorg/mozilla/geckoview/GeckoResult;Ljava/io/InputStream;Landroid/content/Context;)V
    .locals 0

    .line 124
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->makeTempPdfFile(Ljava/io/InputStream;Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 125
    return-void
.end method

.method public static makeTempPdfFile(Ljava/io/InputStream;Landroid/content/Context;)Ljava/io/File;
    .locals 5

    .line 93
    const-string v0, "GVPrintDocumentAdapter"

    .line 95
    :try_start_0
    const-string v1, "temp"

    const-string v2, ".pdf"

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-static {v1, v2, p1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    goto :goto_0

    .line 96
    :catch_0
    move-exception p1

    .line 97
    const-string v1, "Could not make a file in the cache dir: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 100
    :goto_0
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 101
    :try_start_1
    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 103
    :goto_1
    :try_start_2
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 104
    const/4 v4, 0x0

    invoke-virtual {v2, v1, v4, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 106
    :cond_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 108
    goto :goto_3

    .line 101
    :catchall_0
    move-exception p0

    :try_start_4
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .line 106
    :catch_1
    move-exception p0

    .line 107
    const-string v1, "Writing temporary PDF file failed: "

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 109
    :goto_3
    return-object p1
.end method

.method private onWritePdf(Ljava/io/File;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 6

    .line 160
    const-string v0, "Could not close i/o stream: "

    const-string v1, "GVPrintDocumentAdapter"

    .line 161
    nop

    .line 163
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 164
    :try_start_1
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 166
    const/16 p2, 0x2000

    :try_start_2
    new-array p2, p2, [B

    .line 168
    :goto_0
    invoke-virtual {v3, p2}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    .line 169
    const/4 v5, 0x0

    invoke-virtual {p1, p2, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 171
    :cond_0
    sget-object p2, Landroid/print/PageRange;->ALL_PAGES:Landroid/print/PageRange;

    filled-new-array {p2}, [Landroid/print/PageRange;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/print/PrintDocumentAdapter$WriteResultCallback;->onWriteFinished([Landroid/print/PageRange;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 177
    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 178
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    .line 172
    :catch_0
    move-exception p2

    goto :goto_2

    .line 176
    :catchall_0
    move-exception p2

    move-object p1, v2

    :goto_1
    move-object v2, v3

    goto :goto_5

    .line 172
    :catch_1
    move-exception p2

    move-object p1, v2

    goto :goto_2

    .line 176
    :catchall_1
    move-exception p2

    move-object p1, v2

    goto :goto_5

    .line 172
    :catch_2
    move-exception p2

    move-object p1, v2

    move-object v3, p1

    .line 173
    :goto_2
    :try_start_4
    const-string v4, "Could not complete onWrite for printing: "

    invoke-static {v1, v4, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 174
    invoke-virtual {p3, v2}, Landroid/print/PrintDocumentAdapter$WriteResultCallback;->onWriteFailed(Ljava/lang/CharSequence;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 177
    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 178
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 181
    :goto_3
    goto :goto_4

    .line 179
    :catch_3
    move-exception p1

    .line 180
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 182
    nop

    .line 183
    :goto_4
    return-void

    .line 176
    :catchall_2
    move-exception p2

    goto :goto_1

    .line 177
    :goto_5
    :try_start_6
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 178
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    .line 181
    goto :goto_6

    .line 179
    :catch_4
    move-exception p1

    .line 180
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 182
    :goto_6
    throw p2
.end method

.method private pdfInputStreamToFile(Ljava/io/InputStream;Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Landroid/content/Context;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 121
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 122
    new-instance v1, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoResult;Ljava/io/InputStream;Landroid/content/Context;)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->postToBackgroundThread(Ljava/lang/Runnable;)V

    .line 126
    return-object v0
.end method


# virtual methods
.method public onFinish()V
    .locals 2

    .line 211
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->deleteTempPdf()V

    .line 212
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz v0, :cond_0

    .line 213
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 215
    :cond_0
    return-void
.end method

.method public onLayout(Landroid/print/PrintAttributes;Landroid/print/PrintAttributes;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$LayoutResultCallback;Landroid/os/Bundle;)V
    .locals 0

    .line 136
    invoke-virtual {p3}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 137
    invoke-virtual {p4}, Landroid/print/PrintDocumentAdapter$LayoutResultCallback;->onLayoutCancelled()V

    .line 138
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->deleteTempPdf()V

    .line 139
    return-void

    .line 141
    :cond_0
    new-instance p1, Landroid/print/PrintDocumentInfo$Builder;

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    invoke-direct {p1, p2}, Landroid/print/PrintDocumentInfo$Builder;-><init>(Ljava/lang/String;)V

    .line 143
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/print/PrintDocumentInfo$Builder;->setContentType(I)Landroid/print/PrintDocumentInfo$Builder;

    move-result-object p1

    .line 144
    invoke-virtual {p1}, Landroid/print/PrintDocumentInfo$Builder;->build()Landroid/print/PrintDocumentInfo;

    move-result-object p1

    .line 145
    const/4 p2, 0x1

    invoke-virtual {p4, p1, p2}, Landroid/print/PrintDocumentAdapter$LayoutResultCallback;->onLayoutFinished(Landroid/print/PrintDocumentInfo;Z)V

    .line 146
    return-void
.end method

.method public onWrite([Landroid/print/PageRange;Landroid/os/ParcelFileDescriptor;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 0

    .line 192
    new-instance p1, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2, p4}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    invoke-static {p1}, Lorg/mozilla/gecko/util/ThreadUtils;->postToBackgroundThread(Ljava/lang/Runnable;)V

    .line 207
    return-void
.end method
