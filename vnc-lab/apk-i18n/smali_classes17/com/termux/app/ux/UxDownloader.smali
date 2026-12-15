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

.field private static final DL_CHANNEL:Ljava/lang/String; = "ux_downloads"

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

.field private static notifSeq:I

.field private static seq:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 93
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxDownloader;->TASKS:Ljava/util/List;

    .line 94
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxDownloader;->LISTENERS:Ljava/util/List;

    .line 95
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/termux/app/ux/UxDownloader;->MAIN:Landroid/os/Handler;

    .line 96
    const/4 v0, 0x0

    sput v0, Lcom/termux/app/ux/UxDownloader;->seq:I

    .line 424
    const/16 v0, 0x3e8

    sput v0, Lcom/termux/app/ux/UxDownloader;->notifSeq:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 0

    .line 45
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxDownloader;->run(Landroid/content/Context;Lcom/termux/app/ux/UxDownloader$Task;)V

    return-void
.end method

.method static synthetic access$100()Ljava/util/List;
    .locals 1

    .line 45
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->LISTENERS:Ljava/util/List;

    return-object v0
.end method

.method public static addListener(Lcom/termux/app/ux/UxDownloader$Listener;)V
    .locals 1

    .line 106
    if-eqz p0, :cond_0

    sget-object v0, Lcom/termux/app/ux/UxDownloader;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 107
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    :cond_0
    return-void
.end method

.method public static cancel(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 2

    .line 173
    if-nez p0, :cond_0

    .line 174
    return-void

    .line 176
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-nez v0, :cond_3

    .line 177
    :cond_1
    const/4 v0, 0x4

    iput v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    .line 178
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->speedBps:J

    .line 179
    iget-object v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->worker:Ljava/lang/Thread;

    .line 180
    if-eqz v0, :cond_2

    .line 181
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 183
    :cond_2
    invoke-static {p0}, Lcom/termux/app/ux/UxDownloader;->fireState(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 185
    :cond_3
    return-void
.end method

.method public static clearFinished()V
    .locals 5

    .line 188
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 189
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

    .line 190
    iget v3, v2, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_0

    iget v3, v2, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v4, 0x3

    if-eq v3, v4, :cond_0

    iget v3, v2, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_1

    .line 191
    :cond_0
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 193
    :cond_1
    goto :goto_0

    .line 194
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

    .line 195
    sget-object v2, Lcom/termux/app/ux/UxDownloader;->TASKS:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 196
    goto :goto_1

    .line 197
    :cond_3
    return-void
.end method

.method public static downloadDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 119
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "downloads"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 120
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    .line 121
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 123
    :cond_0
    return-object v0
.end method

.method public static enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;
    .locals 2

    .line 150
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxLocalProxy;->start(Landroid/content/Context;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    goto :goto_0

    .line 151
    :catchall_0
    move-exception v0

    .line 153
    :goto_0
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 154
    :cond_0
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 156
    :cond_1
    invoke-static {p0}, Lcom/termux/app/ux/UxDownloader;->downloadDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/termux/app/ux/UxDownloader;->uniqueFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 157
    new-instance v1, Lcom/termux/app/ux/UxDownloader$Task;

    invoke-direct {v1, p1, p2, v0, p3}, Lcom/termux/app/ux/UxDownloader$Task;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Z)V

    .line 158
    sget-object p1, Lcom/termux/app/ux/UxDownloader;->TASKS:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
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

    .line 165
    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 166
    iput-object p1, v1, Lcom/termux/app/ux/UxDownloader$Task;->worker:Ljava/lang/Thread;

    .line 167
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 168
    return-object v1
.end method

.method private static fireProgress(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 2

    .line 400
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxDownloader$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxDownloader$2;-><init>(Lcom/termux/app/ux/UxDownloader$Task;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 408
    return-void
.end method

.method private static fireState(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 2

    .line 411
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxDownloader$3;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxDownloader$3;-><init>(Lcom/termux/app/ux/UxDownloader$Task;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 419
    return-void
.end method

.method public static installApk(Landroid/content/Context;Ljava/io/File;)V
    .locals 5

    .line 479
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxFileProvider;->uriFor(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 480
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 481
    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v1, p1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 482
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 483
    const/high16 p1, 0x10000000

    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 484
    nop

    .line 485
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v2

    if-nez v2, :cond_0

    .line 486
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 487
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 488
    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 489
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 490
    const-string p1, "\u8bf7\u5148\u5141\u8bb8\u5b89\u88c5\u672a\u77e5\u5e94\u7528\uff0c\u518d\u70b9\u5b89\u88c5"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 491
    return-void

    .line 493
    :cond_0
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 496
    goto :goto_0

    .line 494
    :catchall_0
    move-exception p1

    .line 495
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

    .line 497
    :goto_0
    return-void
.end method

.method public static mimeOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 234
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 235
    :goto_0
    const-string v0, ".apk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "application/vnd.android.package-archive"

    return-object p0

    .line 236
    :cond_1
    const-string v0, ".pdf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "application/pdf"

    return-object p0

    .line 237
    :cond_2
    const-string v0, ".zip"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "application/zip"

    return-object p0

    .line 238
    :cond_3
    const-string v0, ".png"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "image/png"

    return-object p0

    .line 239
    :cond_4
    const-string v0, ".jpg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, ".jpeg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto/16 :goto_1

    .line 240
    :cond_5
    const-string v0, ".gif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "image/gif"

    return-object p0

    .line 241
    :cond_6
    const-string v0, ".webp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "image/webp"

    return-object p0

    .line 242
    :cond_7
    const-string v0, ".mp4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "video/mp4"

    return-object p0

    .line 243
    :cond_8
    const-string v0, ".mp3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "audio/mpeg"

    return-object p0

    .line 244
    :cond_9
    const-string v0, ".txt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string p0, "text/plain"

    return-object p0

    .line 245
    :cond_a
    const-string v0, ".json"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "application/json"

    return-object p0

    .line 246
    :cond_b
    const-string v0, ".doc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string p0, "application/msword"

    return-object p0

    .line 247
    :cond_c
    const-string v0, ".docx"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string p0, "application/vnd.openxmlformats-officedocument.wordprocessingml.document"

    return-object p0

    .line 248
    :cond_d
    const-string v0, ".xls"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p0, "application/vnd.ms-excel"

    return-object p0

    .line 249
    :cond_e
    const-string v0, ".xlsx"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p0, "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"

    return-object p0

    .line 250
    :cond_f
    const-string v0, ".ppt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p0, "application/vnd.ms-powerpoint"

    return-object p0

    .line 251
    :cond_10
    const-string v0, ".pptx"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p0, "application/vnd.openxmlformats-officedocument.presentationml.presentation"

    return-object p0

    .line 252
    :cond_11
    const-string v0, ".rar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string p0, "application/x-rar-compressed"

    return-object p0

    .line 253
    :cond_12
    const-string v0, ".7z"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_13

    const-string p0, "application/x-7z-compressed"

    return-object p0

    .line 254
    :cond_13
    const-string p0, "*/*"

    return-object p0

    .line 239
    :cond_14
    :goto_1
    const-string p0, "image/jpeg"

    return-object p0
.end method

.method public static nameFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 129
    const-string v0, "download.bin"

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object p0

    .line 130
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 131
    if-ltz v1, :cond_0

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 132
    :cond_0
    invoke-static {p0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 133
    const-string v1, "[\\\\/:*?\"<>|]"

    const-string v2, "_"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 134
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 135
    goto :goto_0

    .line 134
    :cond_1
    move-object v0, p0

    .line 137
    :goto_0
    return-object v0

    .line 138
    :catchall_0
    move-exception p0

    .line 139
    return-object v0
.end method

.method private static notifyDone(Landroid/content/Context;Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 6

    .line 429
    const-string v0, "ux_downloads"

    const-string v1, "UxDownloader"

    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_0

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_0

    .line 432
    return-void

    .line 434
    :cond_0
    const-string v2, "notification"

    .line 435
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    .line 436
    if-nez v2, :cond_1

    .line 437
    return-void

    .line 439
    :cond_1
    nop

    .line 440
    new-instance v3, Landroid/app/NotificationChannel;

    const-string v4, "\u4e0b\u8f7d"

    const/4 v5, 0x3

    invoke-direct {v3, v0, v4, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 442
    const-string v4, "\u6587\u4ef6\u4e0b\u8f7d\u5b8c\u6210\u901a\u77e5"

    invoke-virtual {v3, v4}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 443
    invoke-virtual {v2, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 445
    iget-object v3, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxFileProvider;->uriFor(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    .line 446
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.VIEW"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 447
    iget-object v5, p1, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    invoke-static {v5}, Lcom/termux/app/ux/UxDownloader;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 448
    const v3, 0x10000001

    invoke-virtual {v4, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 450
    nop

    .line 451
    nop

    .line 452
    nop

    .line 454
    iget-object v3, p1, Lcom/termux/app/ux/UxDownloader$Task;->url:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/high16 v5, 0xc000000

    invoke-static {p0, v3, v4, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 457
    nop

    .line 458
    new-instance v4, Landroid/app/Notification$Builder;

    invoke-direct {v4, p0, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 462
    const p0, 0x1080082

    invoke-virtual {v4, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    const-string v0, "\u4e0b\u8f7d\u5b8c\u6210"

    .line 463
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    iget-object v0, p1, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    .line 464
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 465
    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 466
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 467
    sget p0, Lcom/termux/app/ux/UxDownloader;->notifSeq:I

    add-int/lit8 v0, p0, 0x1

    sput v0, Lcom/termux/app/ux/UxDownloader;->notifSeq:I

    invoke-virtual {v4}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {v2, p0, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 468
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "notified done: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 471
    goto :goto_0

    .line 469
    :catchall_0
    move-exception p0

    .line 470
    const-string p1, "notifyDone failed"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 472
    :goto_0
    return-void
.end method

.method public static openFile(Landroid/content/Context;Ljava/io/File;)V
    .locals 4

    .line 502
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxFileProvider;->uriFor(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    .line 503
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 504
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 505
    invoke-virtual {v2, v1, p1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 506
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 507
    const/high16 p1, 0x10000000

    invoke-virtual {v2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 508
    const-string p1, "\u6253\u5f00\u6587\u4ef6"

    invoke-static {v2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 511
    goto :goto_0

    .line 509
    :catchall_0
    move-exception p1

    .line 510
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

    .line 512
    :goto_0
    return-void
.end method

.method public static openProxied(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 341
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 342
    new-instance p0, Ljava/net/Proxy;

    sget-object v1, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    new-instance v2, Ljava/net/InetSocketAddress;

    const-string v3, "127.0.0.1"

    const/16 v4, 0x46a0

    invoke-direct {v2, v3, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-direct {p0, v1, v2}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V

    .line 344
    invoke-virtual {v0, p0}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 345
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 346
    const/16 v0, 0x3a98

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 347
    const/16 v0, 0x7530

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 348
    const-string v0, "User-Agent"

    const-string v1, "termux-to-go-downloader"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    return-object p0
.end method

.method public static remove(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 2

    .line 201
    if-nez p0, :cond_0

    .line 202
    return-void

    .line 204
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-nez v0, :cond_2

    .line 205
    :cond_1
    invoke-static {p0}, Lcom/termux/app/ux/UxDownloader;->cancel(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 208
    :cond_2
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 209
    iget-object v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 212
    :cond_3
    goto :goto_0

    .line 211
    :catchall_0
    move-exception v0

    .line 213
    :goto_0
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->TASKS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 214
    return-void
.end method

.method public static removeListener(Lcom/termux/app/ux/UxDownloader$Listener;)V
    .locals 1

    .line 112
    if-eqz p0, :cond_0

    .line 113
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 115
    :cond_0
    return-void
.end method

.method private static run(Landroid/content/Context;Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 11

    .line 277
    const-string v0, "UxDownloader"

    .line 278
    iget-object v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->url:Ljava/lang/String;

    .line 280
    const/4 v2, 0x1

    const/4 v3, 0x4

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    :try_start_0
    iput v2, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    .line 281
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->fireState(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 282
    const/4 v2, 0x0

    :goto_0
    const/16 v7, 0x8

    if-gt v2, v7, :cond_5

    .line 283
    iget v7, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-ne v7, v3, :cond_0

    .line 333
    nop

    .line 284
    return-void

    .line 286
    :cond_0
    invoke-static {v1}, Lcom/termux/app/ux/UxDownloader;->openProxied(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 287
    :try_start_1
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    .line 288
    const/16 v9, 0x12c

    if-lt v8, v9, :cond_2

    const/16 v10, 0x190

    if-ge v8, v10, :cond_2

    .line 289
    const-string v8, "Location"

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 290
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 291
    nop

    .line 292
    if-eqz v8, :cond_1

    .line 295
    :try_start_2
    new-instance v7, Ljava/net/URL;

    new-instance v9, Ljava/net/URL;

    invoke-direct {v9, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v7, v9, v8}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 296
    invoke-virtual {v7}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    .line 297
    nop

    .line 282
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 293
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v1, "\u91cd\u5b9a\u5411\u7f3a\u5c11\u5730\u5740"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 299
    :cond_2
    const/16 v1, 0xc8

    if-lt v8, v1, :cond_4

    if-ge v8, v9, :cond_4

    .line 302
    :try_start_3
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v1

    .line 303
    cmp-long v6, v1, v4

    if-lez v6, :cond_3

    .line 304
    iput-wide v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->total:J

    .line 306
    :cond_3
    invoke-static {v7, p1}, Lcom/termux/app/ux/UxDownloader;->streamTo(Ljava/net/HttpURLConnection;Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 307
    move-object v6, v7

    goto :goto_1

    .line 300
    :cond_4
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 324
    :catchall_0
    move-exception p0

    move-object v6, v7

    goto/16 :goto_3

    .line 309
    :cond_5
    :goto_1
    :try_start_4
    iput-wide v4, p1, Lcom/termux/app/ux/UxDownloader$Task;->speedBps:J

    .line 310
    iget v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-eq v1, v3, :cond_8

    .line 311
    iget-object v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v7, 0x200

    cmp-long v1, v1, v7

    if-ltz v1, :cond_7

    .line 314
    const/4 v1, 0x2

    iput v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    .line 315
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->fireState(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 316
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

    iget-wide v7, p1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bytes)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    iget-boolean v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->installWhenDone:Z

    if-eqz v1, :cond_6

    .line 319
    iget-object v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDownloader;->installApk(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_2

    .line 321
    :cond_6
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxDownloader;->notifyDone(Landroid/content/Context;Lcom/termux/app/ux/UxDownloader$Task;)V

    goto :goto_2

    .line 312
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string v1, "\u4e0b\u8f7d\u6587\u4ef6\u8fc7\u5c0f"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 333
    :cond_8
    :goto_2
    if-eqz v6, :cond_a

    .line 334
    goto :goto_4

    .line 324
    :catchall_1
    move-exception p0

    .line 325
    :goto_3
    :try_start_5
    iput-wide v4, p1, Lcom/termux/app/ux/UxDownloader$Task;->speedBps:J

    .line 326
    iget v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-eq v1, v3, :cond_9

    .line 327
    invoke-static {p0}, Lcom/termux/app/ux/UxDownloader;->shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lcom/termux/app/ux/UxDownloader$Task;->error:Ljava/lang/String;

    .line 328
    const/4 p0, 0x3

    iput p0, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    .line 329
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->fireState(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 330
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

    .line 333
    :cond_9
    if-eqz v6, :cond_a

    .line 334
    :goto_4
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 337
    :cond_a
    return-void

    .line 333
    :catchall_2
    move-exception p0

    if-eqz v6, :cond_b

    .line 334
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 336
    :cond_b
    throw p0
.end method

.method public static shareFile(Landroid/content/Context;Ljava/io/File;)V
    .locals 4

    .line 219
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxFileProvider;->uriFor(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    .line 220
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 221
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 222
    const-string p1, "android.intent.extra.STREAM"

    invoke-virtual {v2, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 223
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 224
    const-string p1, "\u5206\u4eab\u6587\u4ef6"

    invoke-static {v2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 225
    const/high16 v1, 0x10000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 226
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    goto :goto_0

    .line 227
    :catchall_0
    move-exception p1

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5206\u4eab\u5931\u8d25\uff1a"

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

    .line 230
    :goto_0
    return-void
.end method

.method private static shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    .line 515
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 516
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 517
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 519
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
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 353
    move-object/from16 v1, p1

    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p0 .. p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 354
    new-instance v3, Ljava/io/FileOutputStream;

    iget-object v0, v1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 356
    const/16 v0, 0x4000

    :try_start_0
    new-array v0, v0, [B

    .line 358
    nop

    .line 359
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 360
    iget-wide v6, v1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    .line 361
    const-wide/16 v8, 0x0

    iput-wide v8, v1, Lcom/termux/app/ux/UxDownloader$Task;->speedBps:J

    move-wide v10, v8

    .line 362
    :goto_0
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v12

    const/4 v13, -0x1

    const/4 v14, 0x4

    if-eq v12, v13, :cond_6

    .line 363
    iget v13, v1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-eq v13, v14, :cond_5

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v13

    if-eqz v13, :cond_0

    move-wide v15, v8

    goto :goto_3

    .line 367
    :cond_0
    const/4 v13, 0x0

    invoke-virtual {v3, v0, v13, v12}, Ljava/io/FileOutputStream;->write([BII)V

    .line 368
    iget-wide v13, v1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    move-wide v15, v8

    int-to-long v8, v12

    add-long/2addr v13, v8

    iput-wide v13, v1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    .line 369
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 370
    sub-long v12, v8, v10

    const-wide/16 v17, 0x78

    cmp-long v12, v12, v17

    if-lez v12, :cond_4

    .line 371
    sub-long v10, v8, v4

    const-wide/16 v12, 0xfa

    cmp-long v12, v10, v12

    if-ltz v12, :cond_3

    .line 372
    nop

    .line 373
    iget-wide v4, v1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    sub-long/2addr v4, v6

    .line 374
    cmp-long v6, v10, v15

    if-lez v6, :cond_1

    cmp-long v6, v4, v15

    if-lez v6, :cond_1

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    div-long/2addr v4, v10

    goto :goto_1

    :cond_1
    move-wide v4, v15

    .line 375
    :goto_1
    iget-wide v6, v1, Lcom/termux/app/ux/UxDownloader$Task;->speedBps:J

    .line 377
    cmp-long v10, v6, v15

    if-gtz v10, :cond_2

    goto :goto_2

    :cond_2
    const-wide/16 v10, 0x2

    mul-long/2addr v6, v10

    add-long/2addr v6, v4

    const-wide/16 v4, 0x3

    div-long v4, v6, v4

    :goto_2
    iput-wide v4, v1, Lcom/termux/app/ux/UxDownloader$Task;->speedBps:J

    .line 378
    nop

    .line 379
    iget-wide v6, v1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    move-wide v4, v8

    .line 381
    :cond_3
    nop

    .line 382
    invoke-static {v1}, Lcom/termux/app/ux/UxDownloader;->fireProgress(Lcom/termux/app/ux/UxDownloader$Task;)V

    move-wide v10, v8

    .line 384
    :cond_4
    move-wide v8, v15

    goto :goto_0

    .line 363
    :cond_5
    move-wide v15, v8

    .line 364
    :goto_3
    iput v14, v1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    .line 365
    goto :goto_4

    .line 362
    :cond_6
    move-wide v15, v8

    .line 385
    :goto_4
    move-wide v4, v15

    iput-wide v4, v1, Lcom/termux/app/ux/UxDownloader$Task;->speedBps:J

    .line 386
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 388
    :try_start_1
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    .line 389
    :goto_5
    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    .line 390
    nop

    .line 391
    :goto_6
    invoke-static {v1}, Lcom/termux/app/ux/UxDownloader;->fireProgress(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 392
    iget v0, v1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-ne v0, v14, :cond_7

    .line 393
    iget-object v0, v1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 395
    :cond_7
    return-void

    .line 388
    :catchall_2
    move-exception v0

    move-object v1, v0

    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v0

    .line 389
    :goto_7
    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception v0

    .line 390
    :goto_8
    throw v1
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

    .line 102
    sget-object v0, Lcom/termux/app/ux/UxDownloader;->TASKS:Ljava/util/List;

    return-object v0
.end method

.method private static uniqueFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 6

    .line 258
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 259
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 260
    return-object v0

    .line 262
    :cond_0
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 263
    if-lez v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, p1

    .line 264
    :goto_0
    if-lez v0, :cond_2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, ""

    .line 265
    :goto_1
    const/4 v2, 0x2

    :goto_2
    const/16 v3, 0x3e8

    if-ge v2, v3, :cond_4

    .line 266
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

    .line 267
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_3

    .line 268
    return-object v3

    .line 265
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 271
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
