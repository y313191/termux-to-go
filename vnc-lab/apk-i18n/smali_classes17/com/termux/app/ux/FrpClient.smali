.class public final Lcom/termux/app/ux/FrpClient;
.super Ljava/lang/Object;
.source "FrpClient.java"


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

.field private static final PREFS:Ljava/lang/String; = "frp"

.field public static final PRESET_AFRP:I = 0x1

.field public static final PRESET_CUSTOM:I = 0x0

.field public static final PRESET_FREE:I = 0x2

.field public static final PRESET_HOST:[Ljava/lang/String;

.field public static final PRESET_NAMES:[Ljava/lang/String;

.field public static final PRESET_PORTS:[Ljava/lang/String;

.field public static final PRESET_TOKEN:[Ljava/lang/String;

.field private static volatile app:Landroid/content/Context;

.field private static volatile connected:Z

.field private static volatile detail:Ljava/lang/String;

.field private static volatile proc:Ljava/lang/Process;

.field private static volatile status:Ljava/lang/String;

.field private static volatile wanted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 28
    const-string v0, "AFrp"

    const-string v1, "FreeFrp"

    const-string v2, "\u81ea\u5b9a\u4e49"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/FrpClient;->PRESET_NAMES:[Ljava/lang/String;

    .line 29
    const-string v0, "hk3.afrp.net"

    const-string v1, "frp.freefrp.net"

    const-string v2, ""

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/FrpClient;->PRESET_HOST:[Ljava/lang/String;

    .line 30
    const-string v0, "afrp.net"

    const-string v1, "freefrp.net"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/FrpClient;->PRESET_TOKEN:[Ljava/lang/String;

    .line 31
    const-string v0, "\u9700\u6ce8\u518c\u53d6\u7528\u6237\u540d"

    const-string v1, "\u65f6\u5e38\u4e0d\u53ef\u7528"

    const-string v3, "\u4ee5\u670d\u52a1\u7aef\u4e3a\u51c6"

    filled-new-array {v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/FrpClient;->PRESET_PORTS:[Ljava/lang/String;

    .line 35
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/termux/app/ux/FrpClient;->LOG:Ljava/util/LinkedList;

    .line 41
    const-string v0, "\u672a\u8fd0\u884c"

    sput-object v0, Lcom/termux/app/ux/FrpClient;->status:Ljava/lang/String;

    .line 42
    sput-object v2, Lcom/termux/app/ux/FrpClient;->detail:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)V
    .locals 0

    .line 22
    invoke-static {p0}, Lcom/termux/app/ux/FrpClient;->addLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$102(Z)Z
    .locals 0

    .line 22
    sput-boolean p0, Lcom/termux/app/ux/FrpClient;->connected:Z

    return p0
.end method

.method static synthetic access$202(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 22
    sput-object p0, Lcom/termux/app/ux/FrpClient;->status:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$302(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 22
    sput-object p0, Lcom/termux/app/ux/FrpClient;->detail:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 22
    invoke-static {p0}, Lcom/termux/app/ux/FrpClient;->brief(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500()Ljava/lang/Process;
    .locals 1

    .line 22
    sget-object v0, Lcom/termux/app/ux/FrpClient;->proc:Ljava/lang/Process;

    return-object v0
.end method

.method static synthetic access$502(Ljava/lang/Process;)Ljava/lang/Process;
    .locals 0

    .line 22
    sput-object p0, Lcom/termux/app/ux/FrpClient;->proc:Ljava/lang/Process;

    return-object p0
.end method

.method static synthetic access$600()Z
    .locals 1

    .line 22
    sget-boolean v0, Lcom/termux/app/ux/FrpClient;->wanted:Z

    return v0
.end method

.method private static addLog(Ljava/lang/String;)V
    .locals 2

    .line 288
    sget-object v0, Lcom/termux/app/ux/FrpClient;->LOG:Ljava/util/LinkedList;

    monitor-enter v0

    .line 289
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/FrpClient;->LOG:Ljava/util/LinkedList;

    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 290
    :goto_0
    sget-object p0, Lcom/termux/app/ux/FrpClient;->LOG:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->size()I

    move-result p0

    const/16 v1, 0x50

    if-le p0, v1, :cond_0

    .line 291
    sget-object p0, Lcom/termux/app/ux/FrpClient;->LOG:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    .line 293
    :cond_0
    monitor-exit v0

    .line 294
    return-void

    .line 293
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static autoStart()Z
    .locals 3

    .line 94
    sget-object v0, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "autostart"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static binFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 160
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "frpc"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static brief(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 359
    nop

    .line 360
    const-string v0, "] "

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 361
    if-lez v1, :cond_0

    add-int/lit8 v1, v1, 0x2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 362
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 364
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    .line 365
    if-lez v0, :cond_1

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 366
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 368
    :cond_1
    const-string v0, "\n"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 369
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x5a

    if-le v0, v1, :cond_2

    .line 370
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

    .line 372
    :cond_2
    return-object p0
.end method

.method public static detailText()Ljava/lang/String;
    .locals 1

    .line 138
    sget-object v0, Lcom/termux/app/ux/FrpClient;->detail:Ljava/lang/String;

    return-object v0
.end method

.method private static declared-synchronized ensureBinary(Landroid/content/Context;)Ljava/io/File;
    .locals 8

    const-class v0, Lcom/termux/app/ux/FrpClient;

    monitor-enter v0

    .line 164
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/FrpClient;->binFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 166
    :try_start_1
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    cmp-long v2, v4, v6

    if-lez v2, :cond_0

    .line 167
    invoke-virtual {v1, v3, v3}, Ljava/io/File;->setExecutable(ZZ)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 168
    monitor-exit v0

    return-object v1

    .line 170
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v2, "frpc"

    invoke-virtual {p0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 171
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 172
    const/high16 v4, 0x10000

    new-array v4, v4, [B

    .line 174
    :goto_0
    invoke-virtual {p0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_1

    .line 175
    const/4 v6, 0x0

    invoke-virtual {v2, v4, v6, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 177
    :cond_1
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 178
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 179
    invoke-virtual {v1, v3, v3}, Ljava/io/File;->setReadable(ZZ)Z

    .line 180
    invoke-virtual {v1, v3, v3}, Ljava/io/File;->setExecutable(ZZ)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 182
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

    .line 184
    goto :goto_1

    .line 183
    :catchall_0
    move-exception p0

    .line 185
    :goto_1
    monitor-exit v0

    return-object v1

    .line 186
    :catchall_1
    move-exception p0

    .line 187
    :try_start_4
    const-string v1, "\u89e3\u5305 frpc \u5931\u8d25"

    sput-object v1, Lcom/termux/app/ux/FrpClient;->status:Ljava/lang/String;

    .line 188
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/termux/app/ux/FrpClient;->detail:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 189
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 163
    :catchall_2
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0
.end method

.method public static host()Ljava/lang/String;
    .locals 3

    .line 65
    sget-object v0, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sget-object v1, Lcom/termux/app/ux/FrpClient;->PRESET_HOST:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    const-string v2, "host"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    .line 50
    sget-object v0, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    if-nez v0, :cond_0

    if-eqz p0, :cond_0

    .line 51
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    .line 53
    :cond_0
    return-void
.end method

.method public static isConnected()Z
    .locals 1

    .line 130
    sget-boolean v0, Lcom/termux/app/ux/FrpClient;->connected:Z

    return v0
.end method

.method public static isRunning()Z
    .locals 1

    .line 121
    sget-object v0, Lcom/termux/app/ux/FrpClient;->proc:Ljava/lang/Process;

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

    .line 126
    sget-boolean v0, Lcom/termux/app/ux/FrpClient;->wanted:Z

    return v0
.end method

.method public static localPort()I
    .locals 3

    .line 81
    sget-object v0, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "local"

    const/16 v2, 0x1f9a

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static logText()Ljava/lang/String;
    .locals 5

    .line 142
    sget-object v0, Lcom/termux/app/ux/FrpClient;->LOG:Ljava/util/LinkedList;

    monitor-enter v0

    .line 143
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 144
    sget-object v2, Lcom/termux/app/ux/FrpClient;->LOG:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 145
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 146
    goto :goto_0

    .line 147
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 148
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static p(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 56
    invoke-static {p0}, Lcom/termux/app/ux/FrpClient;->init(Landroid/content/Context;)V

    .line 57
    sget-object p0, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    const-string v0, "frp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static port()I
    .locals 3

    .line 69
    sget-object v0, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "port"

    const/16 v2, 0x1b58

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static preset()I
    .locals 3

    .line 61
    sget-object v0, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "preset"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static publicUrl()Ljava/lang/String;
    .locals 2

    .line 153
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->localPort()I

    move-result v0

    const/16 v1, 0x849

    if-ne v0, v1, :cond_0

    const-string v0, "ftp://"

    goto :goto_0

    :cond_0
    const-string v0, "http://"

    .line 154
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->remotePort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static readLoop(Ljava/lang/Process;)V
    .locals 2

    .line 297
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/FrpClient$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/FrpClient$1;-><init>(Ljava/lang/Process;)V

    const-string p0, "frpc-out"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 322
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 323
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 324
    return-void
.end method

.method public static remotePort()I
    .locals 5

    .line 85
    sget-object v0, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "remote"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 86
    if-gtz v0, :cond_0

    .line 87
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v3, 0x40d3880000000000L    # 20000.0

    mul-double/2addr v0, v3

    double-to-int v0, v0

    add-int/lit16 v0, v0, 0x4e20

    .line 88
    sget-object v1, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    invoke-static {v1}, Lcom/termux/app/ux/FrpClient;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 90
    :cond_0
    return v0
.end method

.method public static save(Landroid/content/Context;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;II)V
    .locals 4

    .line 100
    if-gtz p7, :cond_0

    .line 101
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x40d3880000000000L    # 20000.0

    mul-double/2addr v0, v2

    double-to-int p7, v0

    add-int/lit16 p7, p7, 0x4e20

    .line 103
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/FrpClient;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 104
    const-string v0, "preset"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 105
    const-string p1, ""

    if-nez p2, :cond_1

    move-object p2, p1

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_0
    const-string v0, "host"

    invoke-interface {p0, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 106
    const-string p2, "port"

    invoke-interface {p0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 107
    if-nez p4, :cond_2

    move-object p2, p1

    goto :goto_1

    :cond_2
    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_1
    const-string p3, "token"

    invoke-interface {p0, p3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 108
    if-nez p5, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_2
    const-string p2, "user"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 109
    const-string p1, "local"

    invoke-interface {p0, p1, p6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 110
    const-string p1, "remote"

    invoke-interface {p0, p1, p7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 111
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 112
    return-void
.end method

.method public static setAutoStart(Landroid/content/Context;Z)V
    .locals 1

    .line 115
    invoke-static {p0}, Lcom/termux/app/ux/FrpClient;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "autostart"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 116
    return-void
.end method

.method public static declared-synchronized start(Landroid/content/Context;)Z
    .locals 8

    const-class v0, Lcom/termux/app/ux/FrpClient;

    monitor-enter v0

    .line 222
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/FrpClient;->init(Landroid/content/Context;)V

    .line 223
    const/4 v1, 0x1

    sput-boolean v1, Lcom/termux/app/ux/FrpClient;->wanted:Z

    .line 224
    sget-object v2, Lcom/termux/app/ux/FrpClient;->proc:Ljava/lang/Process;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v2, :cond_0

    .line 225
    monitor-exit v0

    return v1

    .line 227
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v2

    .line 228
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 229
    const-string p0, "\u8bf7\u5148\u586b\u5199\u670d\u52a1\u5668\u5730\u5740"

    sput-object p0, Lcom/termux/app/ux/FrpClient;->status:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 230
    monitor-exit v0

    return v4

    .line 232
    :cond_1
    :try_start_2
    invoke-static {p0}, Lcom/termux/app/ux/FrpClient;->ensureBinary(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    .line 233
    if-nez v3, :cond_2

    .line 234
    sput-boolean v4, Lcom/termux/app/ux/FrpClient;->wanted:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 235
    monitor-exit v0

    return v4

    .line 237
    :cond_2
    :try_start_3
    new-instance v5, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const-string v7, "frpc.toml"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 239
    :try_start_4
    invoke-static {p0, v5}, Lcom/termux/app/ux/FrpClient;->writeConfig(Landroid/content/Context;Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 245
    nop

    .line 247
    :try_start_5
    new-instance v6, Ljava/lang/ProcessBuilder;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v7, "-c"

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v3, v7, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 248
    invoke-virtual {v6, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 249
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 250
    invoke-virtual {v6}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v3

    const-string v5, "HOME"

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    invoke-virtual {v6}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 252
    sput-object v3, Lcom/termux/app/ux/FrpClient;->proc:Ljava/lang/Process;

    .line 253
    sput-boolean v4, Lcom/termux/app/ux/FrpClient;->connected:Z

    .line 254
    const-string v5, "\u8fde\u63a5\u4e2d\u2026"

    sput-object v5, Lcom/termux/app/ux/FrpClient;->status:Ljava/lang/String;

    .line 255
    const-string v5, ""

    sput-object v5, Lcom/termux/app/ux/FrpClient;->detail:Ljava/lang/String;

    .line 256
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->localPort()I

    move-result v5

    const/16 v6, 0x849

    if-ne v5, v6, :cond_3

    .line 257
    invoke-static {v2}, Lcom/termux/app/ux/FtpServer;->setPasvHost(Ljava/lang/String;)V

    .line 259
    :cond_3
    invoke-static {v3}, Lcom/termux/app/ux/FrpClient;->readLoop(Ljava/lang/Process;)V

    .line 260
    invoke-static {v3, p0}, Lcom/termux/app/ux/FrpClient;->watch(Ljava/lang/Process;Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 261
    monitor-exit v0

    return v1

    .line 262
    :catchall_0
    move-exception p0

    .line 263
    const/4 v1, 0x0

    :try_start_6
    sput-object v1, Lcom/termux/app/ux/FrpClient;->proc:Ljava/lang/Process;

    .line 264
    sput-boolean v4, Lcom/termux/app/ux/FrpClient;->wanted:Z

    .line 265
    const-string v1, "\u542f\u52a8\u5931\u8d25"

    sput-object v1, Lcom/termux/app/ux/FrpClient;->status:Ljava/lang/String;

    .line 266
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/termux/app/ux/FrpClient;->detail:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 267
    monitor-exit v0

    return v4

    .line 240
    :catchall_1
    move-exception p0

    .line 241
    :try_start_7
    const-string v1, "\u5199\u5165\u914d\u7f6e\u5931\u8d25"

    sput-object v1, Lcom/termux/app/ux/FrpClient;->status:Ljava/lang/String;

    .line 242
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/termux/app/ux/FrpClient;->detail:Ljava/lang/String;

    .line 243
    sput-boolean v4, Lcom/termux/app/ux/FrpClient;->wanted:Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 244
    monitor-exit v0

    return v4

    .line 221
    :catchall_2
    move-exception p0

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw p0
.end method

.method public static statusText()Ljava/lang/String;
    .locals 1

    .line 134
    sget-object v0, Lcom/termux/app/ux/FrpClient;->status:Ljava/lang/String;

    return-object v0
.end method

.method public static declared-synchronized stop()V
    .locals 3

    const-class v0, Lcom/termux/app/ux/FrpClient;

    monitor-enter v0

    .line 272
    const/4 v1, 0x0

    :try_start_0
    sput-boolean v1, Lcom/termux/app/ux/FrpClient;->wanted:Z

    .line 273
    sput-boolean v1, Lcom/termux/app/ux/FrpClient;->connected:Z

    .line 274
    sget-object v1, Lcom/termux/app/ux/FrpClient;->proc:Ljava/lang/Process;

    .line 275
    const/4 v2, 0x0

    sput-object v2, Lcom/termux/app/ux/FrpClient;->proc:Ljava/lang/Process;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 276
    if-eqz v1, :cond_0

    .line 278
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 280
    goto :goto_0

    .line 279
    :catchall_0
    move-exception v1

    .line 282
    :cond_0
    :goto_0
    :try_start_2
    const-string v1, "\u672a\u8fd0\u884c"

    sput-object v1, Lcom/termux/app/ux/FrpClient;->status:Ljava/lang/String;

    .line 283
    const-string v1, ""

    sput-object v1, Lcom/termux/app/ux/FrpClient;->detail:Ljava/lang/String;

    .line 284
    invoke-static {v2}, Lcom/termux/app/ux/FtpServer;->setPasvHost(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 285
    monitor-exit v0

    return-void

    .line 271
    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method

.method public static token()Ljava/lang/String;
    .locals 3

    .line 73
    sget-object v0, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sget-object v1, Lcom/termux/app/ux/FrpClient;->PRESET_TOKEN:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static user()Ljava/lang/String;
    .locals 3

    .line 77
    sget-object v0, Lcom/termux/app/ux/FrpClient;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "user"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static watch(Ljava/lang/Process;Landroid/content/Context;)V
    .locals 2

    .line 328
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/FrpClient$2;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/FrpClient$2;-><init>(Ljava/lang/Process;Landroid/content/Context;)V

    const-string p0, "frpc-watch"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 354
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 355
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 356
    return-void
.end method

.method private static writeConfig(Landroid/content/Context;Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 196
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 197
    const-string v0, "serverAddr = \""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    const-string v0, "serverPort = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->port()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 199
    const-string v0, "auth.method = \"token\"\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->token()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 201
    const-string v0, "auth.token = \""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->token()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->user()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 204
    const-string v0, "user = \""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->user()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    :cond_1
    const-string v0, "loginFailExit = false\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    const-string v0, "log.level = \"info\"\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    const-string v0, "transport.tls.enable = false\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    const-string v0, "[[proxies]]\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    const-string v0, "name = \"tg-"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    const-string v0, "type = \"tcp\"\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    const-string v0, "localIP = \"127.0.0.1\"\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    const-string v0, "localPort = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->localPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 214
    const-string v0, "remotePort = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->remotePort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 215
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 216
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write([B)V

    .line 217
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 218
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 219
    return-void
.end method
