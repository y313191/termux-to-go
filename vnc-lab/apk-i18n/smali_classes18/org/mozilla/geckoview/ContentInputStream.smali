.class Lorg/mozilla/geckoview/ContentInputStream;
.super Lorg/mozilla/geckoview/GeckoViewInputStream;
.source "ContentInputStream.java"


# static fields
.field private static final HEADERS:[[B

.field private static final LOGTAG:Ljava/lang/String; = "ContentInputStream"


# instance fields
.field private mFd:Landroid/content/res/AssetFileDescriptor;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    const/4 v0, 0x5

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    filled-new-array {v0}, [[B

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/ContentInputStream;->HEADERS:[[B

    return-void

    nop

    :array_0
    .array-data 1
        0x25t
        0x50t
        0x44t
        0x46t
        0x2dt
    .end array-data
.end method

.method constructor <init>(Ljava/lang/String;Z)V
    .locals 5

    .line 33
    const-string v0, "Cannot open the uri: "

    const-string v1, "ContentInputStream"

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoViewInputStream;-><init>()V

    .line 34
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 35
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 36
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 39
    :try_start_0
    const-string v4, "r"

    invoke-virtual {v3, v2, v4}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/geckoview/ContentInputStream;->mFd:Landroid/content/res/AssetFileDescriptor;

    .line 40
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentInputStream;->mFd:Landroid/content/res/AssetFileDescriptor;

    if-nez v2, :cond_0

    .line 41
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " (no file descriptor)"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentInputStream;->close()V

    .line 43
    return-void

    .line 45
    :cond_0
    iget-object v2, p0, Lorg/mozilla/geckoview/ContentInputStream;->mFd:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->createInputStream()Ljava/io/FileInputStream;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/ContentInputStream;->setInputStream(Ljava/io/InputStream;)V

    .line 47
    if-eqz p2, :cond_1

    sget-object p2, Lorg/mozilla/geckoview/ContentInputStream;->HEADERS:[[B

    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/ContentInputStream;->checkHeaders([[B)Z

    move-result p2

    if-nez p2, :cond_1

    .line 48
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " (invalid header)"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    :cond_1
    goto :goto_0

    .line 51
    :catch_0
    move-exception p2

    .line 52
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentInputStream;->close()V

    .line 55
    :goto_0
    return-void
.end method

.method private static belongsToCurrentApplication(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 2

    .line 114
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentInputStream;->getAuthorityWithoutUserId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 115
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 116
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    if-nez v0, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object p1

    .line 120
    if-nez p1, :cond_1

    .line 121
    return v1

    .line 125
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 126
    if-eqz p0, :cond_2

    iget-object p1, p1, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    .line 117
    :cond_3
    :goto_0
    return v1
.end method

.method private static getAuthorityWithoutUserId(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    .line 73
    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p0

    .line 74
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 78
    :cond_0
    const/16 v0, 0x40

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 79
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 75
    :cond_1
    :goto_0
    return-object p0
.end method

.method private static getInstance(Ljava/lang/String;Z)Lorg/mozilla/geckoview/GeckoViewInputStream;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 174
    new-instance v0, Lorg/mozilla/geckoview/ContentInputStream;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/ContentInputStream;-><init>(Ljava/lang/String;Z)V

    return-object v0
.end method

.method private static isExported(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 1

    .line 85
    invoke-static {p1}, Lorg/mozilla/geckoview/ContentInputStream;->getAuthorityWithoutUserId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 86
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 87
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    .line 90
    :cond_0
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object p0

    .line 91
    if-nez p0, :cond_1

    .line 92
    return v0

    .line 97
    :cond_1
    iget-boolean p0, p0, Landroid/content/pm/ProviderInfo;->exported:Z

    return p0

    .line 88
    :cond_2
    :goto_0
    return v0
.end method

.method private static isReadable(Ljava/lang/String;)Z
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 132
    const-string v0, "ContentInputStream"

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 133
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 142
    const/4 v2, 0x0

    :try_start_0
    invoke-static {v1, p0}, Lorg/mozilla/geckoview/ContentInputStream;->belongsToCurrentApplication(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 143
    invoke-static {v1, p0}, Lorg/mozilla/geckoview/ContentInputStream;->isExported(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 144
    invoke-static {v1, p0}, Lorg/mozilla/geckoview/ContentInputStream;->wasGrantedPermission(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 164
    :cond_0
    goto :goto_1

    .line 145
    :cond_1
    :goto_0
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 146
    if-nez v1, :cond_2

    .line 147
    const-string v1, "No content resolver"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    return v2

    .line 150
    :cond_2
    const-string v3, "r"

    invoke-virtual {v1, p0, v3}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v1

    .line 151
    if-nez v1, :cond_3

    .line 153
    const-string v1, "No asset file descriptor"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    return v2

    .line 156
    :cond_3
    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The uri is readable: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    const/4 p0, 0x1

    return p0

    .line 160
    :catch_0
    move-exception v1

    .line 163
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot read the uri: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 166
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The uri isn\'t readable: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    return v2
.end method

.method private static wasGrantedPermission(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 3

    .line 104
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 105
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    .line 106
    const/4 v2, 0x1

    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/content/Context;->checkUriPermission(Landroid/net/Uri;III)I

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method


# virtual methods
.method public close()V
    .locals 4

    .line 59
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentInputStream;->mFd:Landroid/content/res/AssetFileDescriptor;

    if-eqz v0, :cond_0

    .line 61
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/ContentInputStream;->mFd:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    :goto_0
    iput-object v0, p0, Lorg/mozilla/geckoview/ContentInputStream;->mFd:Landroid/content/res/AssetFileDescriptor;

    .line 66
    goto :goto_2

    .line 65
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 62
    :catch_0
    move-exception v1

    .line 63
    :try_start_1
    const-string v2, "ContentInputStream"

    const-string v3, "Cannot close the file descriptor"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 65
    :goto_1
    iput-object v0, p0, Lorg/mozilla/geckoview/ContentInputStream;->mFd:Landroid/content/res/AssetFileDescriptor;

    .line 66
    throw v1

    .line 68
    :cond_0
    :goto_2
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoViewInputStream;->close()V

    .line 69
    return-void
.end method
