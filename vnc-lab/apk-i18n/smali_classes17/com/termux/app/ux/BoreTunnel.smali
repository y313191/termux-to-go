.class public final Lcom/termux/app/ux/BoreTunnel;
.super Ljava/lang/Object;
.source "BoreTunnel.java"


# static fields
.field private static final LOG:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOG_MAX:I = 0x50

.field private static final PREFS:Ljava/lang/String; = "bore"

.field public static final RELAY:Ljava/lang/String; = "bore.pub"

.field public static final RELAY_PORT:I = 0x1e9b

.field private static volatile app:Landroid/content/Context;

.field private static volatile detail:Ljava/lang/String;

.field private static volatile failCount:I

.field private static volatile failed:Z

.field private static volatile proc:Ljava/lang/Process;

.field private static volatile publicPort:I

.field private static volatile relayIp:Ljava/lang/String;

.field private static volatile status:Ljava/lang/String;

.field private static volatile wanted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/termux/app/ux/BoreTunnel;->LOG:Ljava/util/LinkedList;

    .line 39
    const-string v0, "\u672a\u8fd0\u884c"

    sput-object v0, Lcom/termux/app/ux/BoreTunnel;->status:Ljava/lang/String;

    .line 40
    const-string v0, ""

    sput-object v0, Lcom/termux/app/ux/BoreTunnel;->detail:Ljava/lang/String;

    .line 42
    sput-object v0, Lcom/termux/app/ux/BoreTunnel;->relayIp:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->addLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100()I
    .locals 1

    .line 26
    sget v0, Lcom/termux/app/ux/BoreTunnel;->publicPort:I

    return v0
.end method

.method static synthetic access$1000(Landroid/content/Context;)Z
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->startInternal(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$102(I)I
    .locals 0

    .line 26
    sput p0, Lcom/termux/app/ux/BoreTunnel;->publicPort:I

    return p0
.end method

.method static synthetic access$202(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 26
    sput-object p0, Lcom/termux/app/ux/BoreTunnel;->status:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$302(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 26
    sput-object p0, Lcom/termux/app/ux/BoreTunnel;->detail:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400()Z
    .locals 1

    .line 26
    sget-boolean v0, Lcom/termux/app/ux/BoreTunnel;->failed:Z

    return v0
.end method

.method static synthetic access$402(Z)Z
    .locals 0

    .line 26
    sput-boolean p0, Lcom/termux/app/ux/BoreTunnel;->failed:Z

    return p0
.end method

.method static synthetic access$502(I)I
    .locals 0

    .line 26
    sput p0, Lcom/termux/app/ux/BoreTunnel;->failCount:I

    return p0
.end method

.method static synthetic access$600(I)V
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->saveWantedPort(I)V

    return-void
.end method

.method static synthetic access$700(Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->handleFailure(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800()Ljava/lang/Process;
    .locals 1

    .line 26
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->proc:Ljava/lang/Process;

    return-object v0
.end method

.method static synthetic access$802(Ljava/lang/Process;)Ljava/lang/Process;
    .locals 0

    .line 26
    sput-object p0, Lcom/termux/app/ux/BoreTunnel;->proc:Ljava/lang/Process;

    return-object p0
.end method

.method static synthetic access$900()Z
    .locals 1

    .line 26
    sget-boolean v0, Lcom/termux/app/ux/BoreTunnel;->wanted:Z

    return v0
.end method

.method private static addLog(Ljava/lang/String;)V
    .locals 2

    .line 281
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->LOG:Ljava/util/LinkedList;

    monitor-enter v0

    .line 282
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/BoreTunnel;->LOG:Ljava/util/LinkedList;

    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 283
    :goto_0
    sget-object p0, Lcom/termux/app/ux/BoreTunnel;->LOG:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->size()I

    move-result p0

    const/16 v1, 0x50

    if-le p0, v1, :cond_0

    .line 284
    sget-object p0, Lcom/termux/app/ux/BoreTunnel;->LOG:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    .line 286
    :cond_0
    monitor-exit v0

    .line 287
    return-void

    .line 286
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static autoStart()Z
    .locals 3

    .line 89
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "autostart"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static binFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 149
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "bore"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static brief(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 408
    const-string v0, "\n"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 409
    const-string v0, "Caused by:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 410
    if-ltz v0, :cond_0

    .line 411
    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 413
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x5a

    if-le v0, v1, :cond_1

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 416
    :cond_1
    return-object p0
.end method

.method public static detailText()Ljava/lang/String;
    .locals 1

    .line 129
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->detail:Ljava/lang/String;

    return-object v0
.end method

.method private static declared-synchronized ensureBinary(Landroid/content/Context;)Ljava/io/File;
    .locals 8

    const-class v0, Lcom/termux/app/ux/BoreTunnel;

    monitor-enter v0

    .line 153
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->binFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 155
    :try_start_1
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0x7a120

    cmp-long v2, v4, v6

    if-lez v2, :cond_0

    .line 156
    invoke-virtual {v1, v3, v3}, Ljava/io/File;->setExecutable(ZZ)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 157
    monitor-exit v0

    return-object v1

    .line 159
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v2, "bore"

    invoke-virtual {p0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 160
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 161
    const/high16 v4, 0x10000

    new-array v4, v4, [B

    .line 163
    :goto_0
    invoke-virtual {p0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_1

    .line 164
    const/4 v6, 0x0

    invoke-virtual {v2, v4, v6, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 166
    :cond_1
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 167
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 168
    invoke-virtual {v1, v3, v3}, Ljava/io/File;->setReadable(ZZ)Z

    .line 169
    invoke-virtual {v1, v3, v3}, Ljava/io/File;->setExecutable(ZZ)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 171
    :try_start_3
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p0

    const-string v2, "chmod"

    const-string v3, "700"

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 173
    goto :goto_1

    .line 172
    :catchall_0
    move-exception p0

    .line 174
    :goto_1
    monitor-exit v0

    return-object v1

    .line 175
    :catchall_1
    move-exception p0

    .line 176
    :try_start_4
    const-string v1, "\u89e3\u5305 bore \u5931\u8d25"

    sput-object v1, Lcom/termux/app/ux/BoreTunnel;->status:Ljava/lang/String;

    .line 177
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/termux/app/ux/BoreTunnel;->detail:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 178
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 152
    :catchall_2
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0
.end method

.method public static failCount()I
    .locals 1

    .line 125
    sget v0, Lcom/termux/app/ux/BoreTunnel;->failCount:I

    return v0
.end method

.method private static failHint(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 391
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 392
    const-string v0, "could not connect"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 393
    const-string v0, "Connection refused"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 394
    const-string v0, "connection refused"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 395
    const-string v0, "timed out"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 396
    const-string v0, "unreachable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 397
    const-string v0, "os error 110"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 398
    const-string v0, "os error 111"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 399
    const-string v0, "os error 101"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 400
    :goto_1
    if-eqz v0, :cond_3

    .line 401
    sget-object p0, Lcom/termux/app/ux/BoreTunnel;->relayIp:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "bore.pub"

    goto :goto_2

    :cond_2
    sget-object p0, Lcom/termux/app/ux/BoreTunnel;->relayIp:Ljava/lang/String;

    .line 402
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8fde\u4e0d\u4e0a bore.pub\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x1e9b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09\uff0c\u514d\u8d39\u8282\u70b9\u53ef\u80fd\u5df2\u5931\u6548"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 404
    :cond_3
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->brief(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getPublicPort()I
    .locals 1

    .line 112
    sget v0, Lcom/termux/app/ux/BoreTunnel;->publicPort:I

    return v0
.end method

.method private static handleFailure(Ljava/lang/String;)V
    .locals 2

    .line 381
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->failHint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 382
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->detail:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 383
    sget v0, Lcom/termux/app/ux/BoreTunnel;->failCount:I

    add-int/2addr v0, v1

    sput v0, Lcom/termux/app/ux/BoreTunnel;->failCount:I

    .line 385
    :cond_0
    sput-boolean v1, Lcom/termux/app/ux/BoreTunnel;->failed:Z

    .line 386
    const-string v0, "\u8fde\u63a5\u5931\u8d25"

    sput-object v0, Lcom/termux/app/ux/BoreTunnel;->status:Ljava/lang/String;

    .line 387
    sput-object p0, Lcom/termux/app/ux/BoreTunnel;->detail:Ljava/lang/String;

    .line 388
    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    .line 53
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->app:Landroid/content/Context;

    if-nez v0, :cond_0

    if-eqz p0, :cond_0

    .line 54
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/termux/app/ux/BoreTunnel;->app:Landroid/content/Context;

    .line 56
    :cond_0
    return-void
.end method

.method public static isConnected()Z
    .locals 1

    .line 108
    sget v0, Lcom/termux/app/ux/BoreTunnel;->publicPort:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isFailed()Z
    .locals 1

    .line 121
    sget-boolean v0, Lcom/termux/app/ux/BoreTunnel;->failed:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/termux/app/ux/BoreTunnel;->publicPort:I

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isRunning()Z
    .locals 1

    .line 99
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->proc:Ljava/lang/Process;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isWanted()Z
    .locals 1

    .line 104
    sget-boolean v0, Lcom/termux/app/ux/BoreTunnel;->wanted:Z

    return v0
.end method

.method public static localPort()I
    .locals 3

    .line 64
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "local"

    const/16 v2, 0x1f9a

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static logText()Ljava/lang/String;
    .locals 5

    .line 137
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->LOG:Ljava/util/LinkedList;

    monitor-enter v0

    .line 138
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 139
    sget-object v2, Lcom/termux/app/ux/BoreTunnel;->LOG:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 140
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 141
    goto :goto_0

    .line 142
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 143
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static p(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 59
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->init(Landroid/content/Context;)V

    .line 60
    sget-object p0, Lcom/termux/app/ux/BoreTunnel;->app:Landroid/content/Context;

    const-string v0, "bore"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static publicUrl()Ljava/lang/String;
    .locals 2

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://bore.pub:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/termux/app/ux/BoreTunnel;->publicPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static readLoop(Ljava/lang/Process;)V
    .locals 2

    .line 290
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/BoreTunnel$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/BoreTunnel$1;-><init>(Ljava/lang/Process;)V

    const-string p0, "bore-out"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 336
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 337
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 338
    return-void
.end method

.method private static relayIpv4()Ljava/lang/String;
    .locals 6

    .line 185
    :try_start_0
    const-string v0, "bore.pub"

    invoke-static {v0}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v0

    .line 186
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 187
    instance-of v5, v4, Ljava/net/Inet4Address;

    if-eqz v5, :cond_0

    .line 188
    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 186
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 191
    :cond_1
    array-length v1, v0

    if-lez v1, :cond_2

    .line 192
    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 195
    :cond_2
    goto :goto_1

    .line 194
    :catchall_0
    move-exception v0

    .line 196
    :goto_1
    const-string v0, ""

    return-object v0
.end method

.method private static saveWantedPort(I)V
    .locals 2

    .line 79
    :try_start_0
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "port"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    goto :goto_0

    .line 80
    :catchall_0
    move-exception p0

    .line 82
    :goto_0
    return-void
.end method

.method public static setAutoStart(Landroid/content/Context;Z)V
    .locals 1

    .line 93
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "autostart"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 94
    return-void
.end method

.method public static setLocalPort(Landroid/content/Context;I)V
    .locals 1

    .line 85
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "local"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 86
    return-void
.end method

.method public static setWantedPort(Landroid/content/Context;I)V
    .locals 1

    .line 74
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string v0, "port"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 75
    return-void
.end method

.method public static declared-synchronized start(Landroid/content/Context;)Z
    .locals 2

    const-class v0, Lcom/termux/app/ux/BoreTunnel;

    monitor-enter v0

    .line 203
    const/4 v1, 0x1

    :try_start_0
    sput-boolean v1, Lcom/termux/app/ux/BoreTunnel;->wanted:Z

    .line 204
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->startInternal(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    .line 202
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static declared-synchronized startInternal(Landroid/content/Context;)Z
    .locals 7

    const-class v0, Lcom/termux/app/ux/BoreTunnel;

    monitor-enter v0

    .line 212
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->init(Landroid/content/Context;)V

    .line 213
    sget-object v1, Lcom/termux/app/ux/BoreTunnel;->proc:Ljava/lang/Process;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 214
    monitor-exit v0

    return v2

    .line 216
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/termux/app/ux/BoreTunnel;->ensureBinary(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 217
    const/4 v3, 0x0

    if-nez v1, :cond_1

    .line 218
    sput-boolean v3, Lcom/termux/app/ux/BoreTunnel;->wanted:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 219
    monitor-exit v0

    return v3

    .line 221
    :cond_1
    :try_start_2
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->relayIpv4()Ljava/lang/String;

    move-result-object v4

    .line 222
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 223
    const-string p0, "\u89e3\u6790 bore.pub \u5931\u8d25"

    sput-object p0, Lcom/termux/app/ux/BoreTunnel;->status:Ljava/lang/String;

    .line 224
    sput-boolean v2, Lcom/termux/app/ux/BoreTunnel;->failed:Z

    .line 225
    sget p0, Lcom/termux/app/ux/BoreTunnel;->failCount:I

    add-int/2addr p0, v2

    sput p0, Lcom/termux/app/ux/BoreTunnel;->failCount:I

    .line 226
    const-string p0, "\u57df\u540d bore.pub \u89e3\u6790\u4e0d\u5230 IPv4\uff0c\u53ef\u80fd\u662f DNS \u6216\u7f51\u7edc\u95ee\u9898"

    sput-object p0, Lcom/termux/app/ux/BoreTunnel;->detail:Ljava/lang/String;

    .line 227
    sput-boolean v3, Lcom/termux/app/ux/BoreTunnel;->wanted:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 228
    monitor-exit v0

    return v3

    .line 230
    :cond_2
    :try_start_3
    sput-object v4, Lcom/termux/app/ux/BoreTunnel;->relayIp:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 232
    :try_start_4
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 233
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 234
    const-string v1, "local"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 235
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->localPort()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 236
    const-string v1, "--to"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 238
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->wantedPort()I

    move-result v1

    .line 239
    if-lez v1, :cond_3

    .line 240
    const-string v4, "-p"

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 243
    :cond_3
    new-instance v1, Ljava/lang/ProcessBuilder;

    invoke-direct {v1, v5}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    .line 244
    invoke-virtual {v1, v2}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 245
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 246
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v4

    const-string v5, "HOME"

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 248
    sput-object v1, Lcom/termux/app/ux/BoreTunnel;->proc:Ljava/lang/Process;

    .line 249
    sput v3, Lcom/termux/app/ux/BoreTunnel;->publicPort:I

    .line 250
    sget-boolean v4, Lcom/termux/app/ux/BoreTunnel;->failed:Z

    if-eqz v4, :cond_4

    const-string v4, "\u8fde\u63a5\u5931\u8d25\uff0c\u91cd\u8bd5\u4e2d\u2026"

    goto :goto_0

    :cond_4
    const-string v4, "\u8fde\u63a5\u4e2d\u2026"

    :goto_0
    sput-object v4, Lcom/termux/app/ux/BoreTunnel;->status:Ljava/lang/String;

    .line 251
    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->readLoop(Ljava/lang/Process;)V

    .line 252
    invoke-static {v1, p0}, Lcom/termux/app/ux/BoreTunnel;->watch(Ljava/lang/Process;Landroid/content/Context;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 253
    monitor-exit v0

    return v2

    .line 254
    :catchall_0
    move-exception p0

    .line 255
    const/4 v1, 0x0

    :try_start_5
    sput-object v1, Lcom/termux/app/ux/BoreTunnel;->proc:Ljava/lang/Process;

    .line 256
    sput-boolean v3, Lcom/termux/app/ux/BoreTunnel;->wanted:Z

    .line 257
    const-string v1, "\u542f\u52a8\u5931\u8d25"

    sput-object v1, Lcom/termux/app/ux/BoreTunnel;->status:Ljava/lang/String;

    .line 258
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/termux/app/ux/BoreTunnel;->detail:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 259
    monitor-exit v0

    return v3

    .line 211
    :catchall_1
    move-exception p0

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p0
.end method

.method public static statusText()Ljava/lang/String;
    .locals 1

    .line 116
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->status:Ljava/lang/String;

    return-object v0
.end method

.method public static declared-synchronized stop()V
    .locals 3

    const-class v0, Lcom/termux/app/ux/BoreTunnel;

    monitor-enter v0

    .line 264
    const/4 v1, 0x0

    :try_start_0
    sput-boolean v1, Lcom/termux/app/ux/BoreTunnel;->wanted:Z

    .line 265
    sput v1, Lcom/termux/app/ux/BoreTunnel;->publicPort:I

    .line 266
    sput-boolean v1, Lcom/termux/app/ux/BoreTunnel;->failed:Z

    .line 267
    sput v1, Lcom/termux/app/ux/BoreTunnel;->failCount:I

    .line 268
    sget-object v1, Lcom/termux/app/ux/BoreTunnel;->proc:Ljava/lang/Process;

    .line 269
    const/4 v2, 0x0

    sput-object v2, Lcom/termux/app/ux/BoreTunnel;->proc:Ljava/lang/Process;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 270
    if-eqz v1, :cond_0

    .line 272
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 274
    goto :goto_0

    .line 273
    :catchall_0
    move-exception v1

    .line 276
    :cond_0
    :goto_0
    :try_start_2
    const-string v1, "\u672a\u8fd0\u884c"

    sput-object v1, Lcom/termux/app/ux/BoreTunnel;->status:Ljava/lang/String;

    .line 277
    const-string v1, ""

    sput-object v1, Lcom/termux/app/ux/BoreTunnel;->detail:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 278
    monitor-exit v0

    return-void

    .line 263
    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method

.method public static wantedPort()I
    .locals 3

    .line 69
    sget-object v0, Lcom/termux/app/ux/BoreTunnel;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "port"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private static watch(Ljava/lang/Process;Landroid/content/Context;)V
    .locals 2

    .line 341
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/BoreTunnel$2;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/BoreTunnel$2;-><init>(Ljava/lang/Process;Landroid/content/Context;)V

    const-string p0, "bore-watch"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 371
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 372
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 373
    return-void
.end method
