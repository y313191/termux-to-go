.class public final Lcom/termux/app/ux/UxDownloader;
.super Ljava/lang/Object;
.source "UxDownloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxDownloader$Task;,
        Lcom/termux/app/ux/UxDownloader$Listener;
    }
.end annotation


# static fields
.field public static final CANCELLED:I = 0x4

.field public static final DONE:I = 0x2

.field public static final FAILED:I = 0x3

.field private static final LISTENERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxDownloader$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_REDIRECTS:I = 0x8

.field public static final QUEUED:I = 0x0

.field public static final RUNNING:I = 0x1

.field private static final TAG:Ljava/lang/String; = "UxDownloader"

.field private static final TASKS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxDownloader$Task;",
            ">;"
        }
    .end annotation
.end field

.field private static seq:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 85
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxDownloader;->TASKS:Ljava/util/List;

    .line 86
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxDownloader;->LISTENERS:Ljava/util/List;

    .line 87
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/termux/app/ux/UxDownloader;->MAIN:Landroid/os/Handler;

    .line 88
    const/4 v0, 0x0

    sput v0, Lcom/termux/app/ux/UxDownloader;->seq:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 0

    .line 39
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxDownloader;->run(Landroid/content/Context;Lcom/termux/app/ux/UxDownloader$Task;)V

    return-void
.end method

.method static synthetic access$100()Ljava/util/List;
    .locals 1

    .line 39
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->LISTENERS:Ljava/util/List;

    return-object v0
.end method

.method public static addListener(Lcom/termux/app/ux/UxDownloader$Listener;)V
    .locals 1

    .line 98
    if-eqz p0, :cond_0

    sget-object v0, Lcom/termux/app/ux/UxDownloader;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 99
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    :cond_0
    return-void
.end method

.method public static cancel(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 2

    .line 165
    if-nez p0, :cond_0

    .line 166
    return-void

    .line 168
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-nez v0, :cond_3

    .line 169
    :cond_1
    const/4 v0, 0x4

    iput v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    .line 170
    iget-object v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->worker:Ljava/lang/Thread;

    .line 171
    if-eqz v0, :cond_2

    .line 172
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 174
    :cond_2
    invoke-static {p0}, Lcom/termux/app/ux/UxDownloader;->fireState(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 176
    :cond_3
    return-void
.end method

.method public static clearFinished()V
    .locals 5

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 180
    sget-object v1, Lcom/termux/app/ux/UxDownloader;->TASKS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxDownloader$Task;

    .line 181
    iget v3, v2, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_0

    iget v3, v2, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v4, 0x3

    if-eq v3, v4, :cond_0

    iget v3, v2, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_1

    .line 182
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    :cond_1
    goto :goto_0

    .line 185
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxDownloader$Task;

    .line 186
    sget-object v2, Lcom/termux/app/ux/UxDownloader;->TASKS:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 187
    goto :goto_1

    .line 188
    :cond_3
    return-void
.end method

.method public static downloadDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 111
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "downloads"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 112
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    .line 113
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 115
    :cond_0
    return-object v0
.end method

.method public static enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;
    .locals 2

    .line 142
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxLocalProxy;->start(Landroid/content/Context;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    goto :goto_0

    .line 143
    :catchall_0
    move-exception v0

    .line 145
    :goto_0
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 146
    :cond_0
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 148
    :cond_1
    invoke-static {p0}, Lcom/termux/app/ux/UxDownloader;->downloadDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/termux/app/ux/UxDownloader;->uniqueFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 149
    new-instance v1, Lcom/termux/app/ux/UxDownloader$Task;

    invoke-direct {v1, p1, p2, v0, p3}, Lcom/termux/app/ux/UxDownloader$Task;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Z)V

    .line 150
    sget-object p1, Lcom/termux/app/ux/UxDownloader;->TASKS:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 151
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/termux/app/ux/UxDownloader$1;

    invoke-direct {p2, p0, v1}, Lcom/termux/app/ux/UxDownloader$1;-><init>(Landroid/content/Context;Lcom/termux/app/ux/UxDownloader$Task;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "ux-download-"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p3, Lcom/termux/app/ux/UxDownloader;->seq:I

    const/4 v0, 0x1

    add-int/2addr p3, v0

    sput p3, Lcom/termux/app/ux/UxDownloader;->seq:I

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 157
    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 158
    iput-object p1, v1, Lcom/termux/app/ux/UxDownloader$Task;->worker:Ljava/lang/Thread;

    .line 159
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 160
    return-object v1
.end method

.method private static fireProgress(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 2

    .line 315
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxDownloader$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxDownloader$2;-><init>(Lcom/termux/app/ux/UxDownloader$Task;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 323
    return-void
.end method

.method private static fireState(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 2

    .line 326
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxDownloader$3;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxDownloader$3;-><init>(Lcom/termux/app/ux/UxDownloader$Task;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 334
    return-void
.end method

.method public static installApk(Landroid/content/Context;Ljava/io/File;)V
    .locals 5

    .line 341
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxFileProvider;->uriFor(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 342
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 343
    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v1, p1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 344
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 345
    const/high16 p1, 0x10000000

    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 346
    nop

    .line 347
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v2

    if-nez v2, :cond_0

    .line 348
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 349
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 350
    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 351
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 352
    const-string p1, "\u8bf7\u5148\u5141\u8bb8\u5b89\u88c5\u672a\u77e5\u5e94\u7528\uff0c\u518d\u70b9\u5b89\u88c5"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 353
    return-void

    .line 355
    :cond_0
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 358
    goto :goto_0

    .line 356
    :catchall_0
    move-exception p1

    .line 357
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5b89\u88c5\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 359
    :goto_0
    return-void
.end method

.method public static nameFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 121
    const-string v0, "download.bin"

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object p0

    .line 122
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 123
    if-ltz v1, :cond_0

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 124
    :cond_0
    invoke-static {p0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 125
    const-string v1, "[\\\\/:*?\"<>|]"

    const-string v2, "_"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 126
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 127
    goto :goto_0

    .line 126
    :cond_1
    move-object v0, p0

    .line 129
    :goto_0
    return-object v0

    .line 130
    :catchall_0
    move-exception p0

    .line 131
    return-object v0
.end method

.method public static openFile(Landroid/content/Context;Ljava/io/File;)V
    .locals 4

    .line 364
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxFileProvider;->uriFor(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    .line 365
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v2, ".pdf"

    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 366
    const-string p1, "application/pdf"

    goto :goto_0

    :cond_0
    const-string p1, "*/*"

    .line 367
    :goto_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 368
    invoke-virtual {v2, v1, p1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 369
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 370
    const/high16 p1, 0x10000000

    invoke-virtual {v2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 371
    const-string p1, "\u6253\u5f00\u6587\u4ef6"

    invoke-static {v2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 374
    goto :goto_1

    .line 372
    :catchall_0
    move-exception p1

    .line 373
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6253\u5f00\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 375
    :goto_1
    return-void
.end method

.method public static openProxied(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 270
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 271
    new-instance p0, Ljava/net/Proxy;

    sget-object v1, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    new-instance v2, Ljava/net/InetSocketAddress;

    const-string v3, "127.0.0.1"

    const/16 v4, 0x46a0

    invoke-direct {v2, v3, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-direct {p0, v1, v2}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V

    .line 273
    invoke-virtual {v0, p0}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 274
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 275
    const/16 v0, 0x3a98

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 276
    const/16 v0, 0x7530

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 277
    const-string v0, "User-Agent"

    const-string v1, "termux-to-go-downloader"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    return-object p0
.end method

.method public static removeListener(Lcom/termux/app/ux/UxDownloader$Listener;)V
    .locals 1

    .line 104
    if-eqz p0, :cond_0

    .line 105
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 107
    :cond_0
    return-void
.end method

.method private static run(Landroid/content/Context;Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 9

    .line 210
    const-string v0, "UxDownloader"

    .line 211
    iget-object v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->url:Ljava/lang/String;

    .line 213
    const/4 v2, 0x1

    const/4 v3, 0x4

    const/4 v4, 0x0

    :try_start_0
    iput v2, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    .line 214
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->fireState(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 215
    const/4 v2, 0x0

    :goto_0
    const/16 v5, 0x8

    if-gt v2, v5, :cond_5

    .line 216
    iget v5, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-ne v5, v3, :cond_0

    .line 262
    nop

    .line 217
    return-void

    .line 219
    :cond_0
    invoke-static {v1}, Lcom/termux/app/ux/UxDownloader;->openProxied(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 220
    :try_start_1
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    .line 221
    const/16 v7, 0x12c

    if-lt v6, v7, :cond_2

    const/16 v8, 0x190

    if-ge v6, v8, :cond_2

    .line 222
    const-string v6, "Location"

    invoke-virtual {v5, v6}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 223
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 224
    nop

    .line 225
    if-eqz v6, :cond_1

    .line 228
    :try_start_2
    new-instance v5, Ljava/net/URL;

    new-instance v7, Ljava/net/URL;

    invoke-direct {v7, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v7, v6}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 229
    invoke-virtual {v5}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    .line 230
    nop

    .line 215
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 226
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v1, "\u91cd\u5b9a\u5411\u7f3a\u5c11\u5730\u5740"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 232
    :cond_2
    const/16 v1, 0xc8

    if-lt v6, v1, :cond_4

    if-ge v6, v7, :cond_4

    .line 235
    :try_start_3
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v1

    .line 236
    const-wide/16 v6, 0x0

    cmp-long v4, v1, v6

    if-lez v4, :cond_3

    .line 237
    iput-wide v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->total:J

    .line 239
    :cond_3
    invoke-static {v5, p1}, Lcom/termux/app/ux/UxDownloader;->streamTo(Ljava/net/HttpURLConnection;Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 240
    move-object v4, v5

    goto :goto_1

    .line 233
    :cond_4
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 254
    :catchall_0
    move-exception p0

    move-object v4, v5

    goto :goto_3

    .line 242
    :cond_5
    :goto_1
    :try_start_4
    iget v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-eq v1, v3, :cond_7

    .line 243
    iget-object v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v5, 0x200

    cmp-long v1, v1, v5

    if-ltz v1, :cond_6

    .line 246
    const/4 v1, 0x2

    iput v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    .line 247
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->fireState(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 248
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "done "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v5, p1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bytes)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iget-boolean v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->installWhenDone:Z

    if-eqz v1, :cond_7

    .line 251
    iget-object v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDownloader;->installApk(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_2

    .line 244
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string v1, "\u4e0b\u8f7d\u6587\u4ef6\u8fc7\u5c0f"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 262
    :cond_7
    :goto_2
    if-eqz v4, :cond_9

    .line 263
    goto :goto_4

    .line 254
    :catchall_1
    move-exception p0

    .line 255
    :goto_3
    :try_start_5
    iget v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-eq v1, v3, :cond_8

    .line 256
    invoke-static {p0}, Lcom/termux/app/ux/UxDownloader;->shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lcom/termux/app/ux/UxDownloader$Task;->error:Ljava/lang/String;

    .line 257
    const/4 p0, 0x3

    iput p0, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    .line 258
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->fireState(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 259
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "failed "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->url:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " : "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Lcom/termux/app/ux/UxDownloader$Task;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 262
    :cond_8
    if-eqz v4, :cond_9

    .line 263
    :goto_4
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 266
    :cond_9
    return-void

    .line 262
    :catchall_2
    move-exception p0

    if-eqz v4, :cond_a

    .line 263
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 265
    :cond_a
    throw p0
.end method

.method private static shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    .line 378
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 379
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 380
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 382
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x50

    if-le p0, v1, :cond_2

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method private static streamTo(Ljava/net/HttpURLConnection;Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 282
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 283
    new-instance p0, Ljava/io/FileOutputStream;

    iget-object v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-direct {p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 285
    const/16 v1, 0x4000

    :try_start_0
    new-array v1, v1, [B

    .line 287
    const-wide/16 v2, 0x0

    .line 288
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    const/4 v6, 0x4

    if-eq v4, v5, :cond_3

    .line 289
    iget v5, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-eq v5, v6, :cond_2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    .line 293
    :cond_0
    const/4 v5, 0x0

    invoke-virtual {p0, v1, v5, v4}, Ljava/io/FileOutputStream;->write([BII)V

    .line 294
    iget-wide v5, p1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    int-to-long v7, v4

    add-long/2addr v5, v7

    iput-wide v5, p1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    .line 295
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 296
    sub-long v6, v4, v2

    const-wide/16 v8, 0x78

    cmp-long v6, v6, v8

    if-lez v6, :cond_1

    .line 297
    nop

    .line 298
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->fireProgress(Lcom/termux/app/ux/UxDownloader$Task;)V

    move-wide v2, v4

    .line 300
    :cond_1
    goto :goto_0

    .line 290
    :cond_2
    :goto_1
    iput v6, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    .line 291
    nop

    .line 301
    :cond_3
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 303
    :try_start_1
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 304
    :goto_2
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p0

    .line 305
    nop

    .line 306
    :goto_3
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->fireProgress(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 307
    iget p0, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-ne p0, v6, :cond_4

    .line 308
    iget-object p0, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 310
    :cond_4
    return-void

    .line 303
    :catchall_2
    move-exception p1

    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    .line 304
    :goto_4
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception p0

    .line 305
    :goto_5
    throw p1
.end method

.method public static tasks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxDownloader$Task;",
            ">;"
        }
    .end annotation

    .line 94
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->TASKS:Ljava/util/List;

    return-object v0
.end method

.method private static uniqueFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 6

    .line 191
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 192
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 193
    return-object v0

    .line 195
    :cond_0
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 196
    if-lez v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, p1

    .line 197
    :goto_0
    if-lez v0, :cond_2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, ""

    .line 198
    :goto_1
    const/4 v2, 0x2

    :goto_2
    const/16 v3, 0x3e8

    if-ge v2, v3, :cond_4

    .line 199
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 200
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_3

    .line 201
    return-object v3

    .line 198
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 204
    :cond_4
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method
