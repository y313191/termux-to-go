.class public final Lcom/termux/app/ux/ServerRoot;
.super Ljava/lang/Object;
.source "ServerRoot.java"


# static fields
.field private static final KEY_FTP:Ljava/lang/String; = "root_mode_ftp"

.field private static final KEY_OLD:Ljava/lang/String; = "root_mode"

.field private static final KEY_WEB:Ljava/lang/String; = "root_mode_web"

.field public static final MODE_STORAGE:I = 0x0

.field public static final MODE_TERMUX:I = 0x1

.field private static final PREFS:Ljava/lang/String; = "filesvc"

.field public static final SVC_FTP:I = 0x1

.field public static final SVC_WEB:I

.field private static sCtx:Landroid/content/Context;

.field private static volatile sFtp:I

.field private static volatile sLoaded:Z

.field private static volatile sWeb:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const/4 v0, 0x0

    sput v0, Lcom/termux/app/ux/ServerRoot;->sWeb:I

    .line 33
    sput v0, Lcom/termux/app/ux/ServerRoot;->sFtp:I

    .line 34
    sput-boolean v0, Lcom/termux/app/ux/ServerRoot;->sLoaded:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    return-void
.end method

.method private static clamp(I)I
    .locals 1

    .line 63
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static context()Landroid/content/Context;
    .locals 1

    .line 68
    sget-object v0, Lcom/termux/app/ux/ServerRoot;->sCtx:Landroid/content/Context;

    return-object v0
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .locals 3

    const-class v0, Lcom/termux/app/ux/ServerRoot;

    monitor-enter v0

    .line 45
    if-nez p0, :cond_0

    .line 46
    monitor-exit v0

    return-void

    .line 48
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :cond_1
    sput-object p0, Lcom/termux/app/ux/ServerRoot;->sCtx:Landroid/content/Context;

    .line 49
    sget-boolean p0, Lcom/termux/app/ux/ServerRoot;->sLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p0, :cond_2

    .line 50
    monitor-exit v0

    return-void

    .line 53
    :cond_2
    :try_start_1
    sget-object p0, Lcom/termux/app/ux/ServerRoot;->sCtx:Landroid/content/Context;

    const-string v1, "filesvc"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 54
    const-string v1, "root_mode"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 55
    const-string v2, "root_mode_web"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sput v2, Lcom/termux/app/ux/ServerRoot;->sWeb:I

    .line 56
    const-string v2, "root_mode_ftp"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    sput p0, Lcom/termux/app/ux/ServerRoot;->sFtp:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 58
    goto :goto_0

    .line 57
    :catchall_0
    move-exception p0

    .line 59
    :goto_0
    const/4 p0, 0x1

    :try_start_2
    sput-boolean p0, Lcom/termux/app/ux/ServerRoot;->sLoaded:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 60
    monitor-exit v0

    return-void

    .line 44
    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method private static key(I)Ljava/lang/String;
    .locals 1

    .line 40
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "root_mode_ftp"

    goto :goto_0

    :cond_0
    const-string p0, "root_mode_web"

    :goto_0
    return-object p0
.end method

.method public static label(I)Ljava/lang/String;
    .locals 1

    .line 158
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "Termux \u4e3b\u76ee\u5f55"

    goto :goto_0

    :cond_0
    const-string p0, "\u5185\u90e8\u5b58\u50a8"

    :goto_0
    return-object p0
.end method

.method public static labelFor(I)Ljava/lang/String;
    .locals 0

    .line 154
    invoke-static {p0}, Lcom/termux/app/ux/ServerRoot;->mode(I)I

    move-result p0

    invoke-static {p0}, Lcom/termux/app/ux/ServerRoot;->label(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static mode(I)I
    .locals 1

    .line 73
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    sget p0, Lcom/termux/app/ux/ServerRoot;->sFtp:I

    goto :goto_0

    :cond_0
    sget p0, Lcom/termux/app/ux/ServerRoot;->sWeb:I

    :goto_0
    return p0
.end method

.method public static resolve(I)Ljava/io/File;
    .locals 1

    .line 101
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 102
    invoke-static {}, Lcom/termux/app/ux/ServerRoot;->termuxHome()Ljava/io/File;

    move-result-object p0

    .line 103
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    return-object p0

    .line 107
    :cond_0
    new-instance p0, Ljava/io/File;

    const-string v0, "/storage/emulated/0"

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 108
    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-nez v0, :cond_1

    .line 109
    new-instance p0, Ljava/io/File;

    const-string v0, "/sdcard"

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 111
    :cond_1
    return-object p0
.end method

.method public static resolveFor(I)Ljava/io/File;
    .locals 0

    .line 97
    invoke-static {p0}, Lcom/termux/app/ux/ServerRoot;->mode(I)I

    move-result p0

    invoke-static {p0}, Lcom/termux/app/ux/ServerRoot;->resolve(I)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static setMode(Landroid/content/Context;II)V
    .locals 2

    .line 78
    if-eqz p0, :cond_0

    .line 79
    invoke-static {p0}, Lcom/termux/app/ux/ServerRoot;->init(Landroid/content/Context;)V

    .line 81
    :cond_0
    invoke-static {p2}, Lcom/termux/app/ux/ServerRoot;->clamp(I)I

    move-result p0

    .line 82
    const/4 p2, 0x1

    if-ne p1, p2, :cond_1

    .line 83
    sput p0, Lcom/termux/app/ux/ServerRoot;->sFtp:I

    goto :goto_0

    .line 85
    :cond_1
    sput p0, Lcom/termux/app/ux/ServerRoot;->sWeb:I

    .line 87
    :goto_0
    sget-object p2, Lcom/termux/app/ux/ServerRoot;->sCtx:Landroid/content/Context;

    if-eqz p2, :cond_2

    .line 89
    :try_start_0
    sget-object p2, Lcom/termux/app/ux/ServerRoot;->sCtx:Landroid/content/Context;

    const-string v0, "filesvc"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-static {p1}, Lcom/termux/app/ux/ServerRoot;->key(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    goto :goto_1

    .line 90
    :catchall_0
    move-exception p0

    .line 93
    :cond_2
    :goto_1
    return-void
.end method

.method public static termuxAvailable()Z
    .locals 1

    .line 116
    invoke-static {}, Lcom/termux/app/ux/ServerRoot;->termuxHome()Ljava/io/File;

    move-result-object v0

    .line 117
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static termuxHome()Ljava/io/File;
    .locals 4

    .line 125
    sget-object v0, Lcom/termux/app/ux/ServerRoot;->sCtx:Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 127
    :try_start_0
    sget-object v0, Lcom/termux/app/ux/ServerRoot;->sCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 128
    if-eqz v0, :cond_0

    .line 130
    new-instance v1, Ljava/io/File;

    const-string v2, "home"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 131
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 132
    return-object v1

    .line 136
    :cond_0
    goto :goto_0

    .line 135
    :catchall_0
    move-exception v0

    .line 138
    :cond_1
    :goto_0
    const-string v0, "/data/user/0/com.termux/files/home"

    const-string v1, "/data/data/com.termux/files"

    const-string v2, "/data/data/com.termux/files/home"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 143
    const/4 v1, 0x0

    :goto_1
    const/4 v2, 0x3

    if-ge v1, v2, :cond_3

    aget-object v2, v0, v1

    .line 144
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 145
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 146
    return-object v3

    .line 143
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 149
    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method
