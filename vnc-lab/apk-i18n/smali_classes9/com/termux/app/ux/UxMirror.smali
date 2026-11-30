.class public final Lcom/termux/app/ux/UxMirror;
.super Ljava/lang/Object;
.source "UxMirror.java"


# static fields
.field private static final BASH_BASHRC_PATH:Ljava/lang/String; = "/data/data/com.termux/files/usr/etc/bash.bashrc"

.field private static final CHOSEN_MIRRORS_PATH:Ljava/lang/String; = "/data/data/com.termux/files/usr/etc/termux/chosen_mirrors"

.field private static final CHOSEN_MIRRORS_TARGET:Ljava/lang/String; = "../mirrors/chinese_mainland/mirrors.tuna.tsinghua.edu.cn"

.field private static final LOG_TAG:Ljava/lang/String; = "UxMirror"

.field private static final MOTD_PATH:Ljava/lang/String; = "/data/data/com.termux/files/usr/etc/motd"

.field private static final MOTD_PLAIN:Ljava/lang/String; = "Termux To Go\n\nDocs:       https://termux.dev/docs\nDonate:     https://termux.dev/donate\nCommunity:  https://termux.dev/community\n\nWorking with packages:\n\n - Search:  pkg search <query>\n - Install: pkg install <package>\n - Upgrade: pkg upgrade\n\nSubscribing to additional repositories:\n\n - Root:    pkg install root-repo\n - X11:     pkg install x11-repo\n\nFor fixing any repository issues,\ntry \'termux-change-repo\' command.\n\nReport issues at https://termux.dev/issues\n"

.field private static final MOTD_SH_PATH:Ljava/lang/String; = "/data/data/com.termux/files/usr/etc/motd.sh"

.field private static final OFFICIAL_HOST:Ljava/lang/String; = "packages-cf.termux.dev"

.field private static final OFFICIAL_HOST_ALT:Ljava/lang/String; = "packages.termux.dev"

.field private static final PIN_MARKER:Ljava/lang/String; = "# Termux To Go: pin the TUNA mirror"

.field private static final PIN_SNIPPET:Ljava/lang/String; = "\n# Termux To Go: pin the TUNA mirror\n# Stop `pkg` from re-testing mirrors and overwriting sources.list.\nexport TERMUX_PKG_NO_MIRROR_SELECT=1\n"

.field private static final SOURCES_PATH:Ljava/lang/String; = "/data/data/com.termux/files/usr/etc/apt/sources.list"

.field private static final TUNA_SOURCES:Ljava/lang/String; = "# Termux To Go: \u6e05\u534e TUNA \u955c\u50cf\u6e90\uff08\u81ea\u52a8\u914d\u7f6e\uff09\n# \u5b98\u65b9\u6e90\uff08\u5907\u7528\uff0c\u5982\u9700\u6062\u590d\u8bf7\u628a\u4e0b\u9762\u4e00\u884c\u7684\u6ce8\u91ca\u53bb\u6389\uff0c\u5e76\u6ce8\u91ca\u6389\u6e05\u534e\u6e90\u90a3\u4e00\u884c\uff09\n# deb https://packages-cf.termux.dev/apt/termux-main/ stable main\n\ndeb https://mirrors.tuna.tsinghua.edu.cn/termux/apt/termux-main stable main\n"

.field static final TUNA_URL:Ljava/lang/String; = "https://mirrors.tuna.tsinghua.edu.cn/termux/apt/termux-main"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    return-void
.end method

.method public static declared-synchronized applyBrandingIfNeeded()Z
    .locals 7

    const-class v0, Lcom/termux/app/ux/UxMirror;

    monitor-enter v0

    .line 266
    const/4 v1, 0x0

    .line 268
    .local v1, "changed":Z
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/data/com.termux/files/usr/etc/motd"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 269
    .local v2, "motd":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    .line 271
    :try_start_1
    invoke-static {v2}, Lcom/termux/app/ux/UxMirror;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 272
    .local v3, "current":Ljava/lang/String;
    const-string v4, "Welcome to Termux"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 273
    const-string v4, "Termux To Go\n\nDocs:       https://termux.dev/docs\nDonate:     https://termux.dev/donate\nCommunity:  https://termux.dev/community\n\nWorking with packages:\n\n - Search:  pkg search <query>\n - Install: pkg install <package>\n - Upgrade: pkg upgrade\n\nSubscribing to additional repositories:\n\n - Root:    pkg install root-repo\n - X11:     pkg install x11-repo\n\nFor fixing any repository issues,\ntry \'termux-change-repo\' command.\n\nReport issues at https://termux.dev/issues\n"

    invoke-static {v2, v4}, Lcom/termux/app/ux/UxMirror;->writeFile(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 274
    const/4 v1, 0x1

    .line 278
    .end local v3    # "current":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 276
    :catch_0
    move-exception v3

    .line 277
    .local v3, "e":Ljava/lang/Exception;
    :try_start_2
    const-string v4, "UxMirror"

    const-string v5, "Failed to rebrand motd"

    invoke-static {v4, v5, v3}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 281
    .end local v3    # "e":Ljava/lang/Exception;
    :cond_1
    :goto_0
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/data/com.termux/files/usr/etc/motd.sh"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 282
    .local v3, "motdSh":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v4, :cond_3

    .line 284
    :try_start_3
    invoke-static {v3}, Lcom/termux/app/ux/UxMirror;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 285
    .local v4, "current":Ljava/lang/String;
    const-string v5, "Welcome to Termux"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 288
    const-string v5, "Welcome to Termux!"

    const-string v6, "Termux To Go"

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 289
    .end local v4    # "current":Ljava/lang/String;
    .local v5, "current":Ljava/lang/String;
    const-string v4, "Termux version:"

    const-string v6, "Version:"

    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 290
    .end local v5    # "current":Ljava/lang/String;
    .restart local v4    # "current":Ljava/lang/String;
    invoke-static {v3, v4}, Lcom/termux/app/ux/UxMirror;->writeFile(Ljava/io/File;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 291
    const/4 v1, 0x1

    .line 295
    .end local v4    # "current":Ljava/lang/String;
    :cond_2
    goto :goto_1

    .line 293
    :catch_1
    move-exception v4

    .line 294
    .local v4, "e":Ljava/lang/Exception;
    :try_start_4
    const-string v5, "UxMirror"

    const-string v6, "Failed to rebrand motd.sh"

    invoke-static {v5, v6, v4}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 298
    .end local v4    # "e":Ljava/lang/Exception;
    :cond_3
    :goto_1
    if-eqz v1, :cond_4

    const-string v4, "UxMirror"

    const-string v5, "Rebranded the login banner to Termux To Go"

    invoke-static {v4, v5}, Lcom/termux/shared/logger/Logger;->logInfo(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 299
    :cond_4
    monitor-exit v0

    return v1

    .line 265
    .end local v1    # "changed":Z
    .end local v2    # "motd":Ljava/io/File;
    .end local v3    # "motdSh":Ljava/io/File;
    :catchall_0
    move-exception v1

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v1
.end method

.method public static declared-synchronized applyTunaMirrorIfNeeded()Z
    .locals 8

    const-class v0, Lcom/termux/app/ux/UxMirror;

    monitor-enter v0

    .line 87
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/UxMirror;->ensureChosenMirror()Z

    move-result v1

    .line 88
    .local v1, "changed":Z
    invoke-static {}, Lcom/termux/app/ux/UxMirror;->pinMirrorSelection()Z

    move-result v2

    or-int/2addr v1, v2

    .line 90
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/data/com.termux/files/usr/etc/apt/sources.list"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 91
    .local v2, "sources":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    monitor-exit v0

    return v1

    .line 95
    :cond_0
    :try_start_1
    invoke-static {v2}, Lcom/termux/app/ux/UxMirror;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 99
    .local v3, "current":Ljava/lang/String;
    nop

    .line 102
    :try_start_2
    const-string v4, "mirrors.tuna.tsinghua.edu.cn"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v4, :cond_1

    monitor-exit v0

    return v1

    .line 106
    :cond_1
    :try_start_3
    const-string v4, "packages-cf.termux.dev"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "packages.termux.dev"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v4, :cond_2

    monitor-exit v0

    return v1

    .line 108
    :cond_2
    :try_start_4
    new-instance v4, Ljava/io/File;

    const-string v5, "/data/data/com.termux/files/usr/etc/apt/sources.list.orig"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 110
    .local v4, "backup":Ljava/io/File;
    :try_start_5
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_3

    .line 111
    invoke-static {v4, v3}, Lcom/termux/app/ux/UxMirror;->writeFile(Ljava/io/File;Ljava/lang/String;)V

    .line 113
    :cond_3
    const-string v5, "# Termux To Go: \u6e05\u534e TUNA \u955c\u50cf\u6e90\uff08\u81ea\u52a8\u914d\u7f6e\uff09\n# \u5b98\u65b9\u6e90\uff08\u5907\u7528\uff0c\u5982\u9700\u6062\u590d\u8bf7\u628a\u4e0b\u9762\u4e00\u884c\u7684\u6ce8\u91ca\u53bb\u6389\uff0c\u5e76\u6ce8\u91ca\u6389\u6e05\u534e\u6e90\u90a3\u4e00\u884c\uff09\n# deb https://packages-cf.termux.dev/apt/termux-main/ stable main\n\ndeb https://mirrors.tuna.tsinghua.edu.cn/termux/apt/termux-main stable main\n"

    invoke-static {v2, v5}, Lcom/termux/app/ux/UxMirror;->writeFile(Ljava/io/File;Ljava/lang/String;)V

    .line 114
    const-string v5, "UxMirror"

    const-string v6, "Switched APT source to the Tsinghua mirror"

    invoke-static {v5, v6}, Lcom/termux/shared/logger/Logger;->logInfo(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 115
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 116
    :catch_0
    move-exception v5

    .line 117
    .local v5, "e":Ljava/lang/Exception;
    :try_start_6
    const-string v6, "UxMirror"

    const-string v7, "Failed to switch APT source"

    invoke-static {v6, v7, v5}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 118
    monitor-exit v0

    return v1

    .line 96
    .end local v3    # "current":Ljava/lang/String;
    .end local v4    # "backup":Ljava/io/File;
    .end local v5    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v3

    .line 97
    .local v3, "e":Ljava/lang/Exception;
    :try_start_7
    const-string v4, "UxMirror"

    const-string v5, "Failed to read sources.list"

    invoke-static {v4, v5, v3}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 98
    monitor-exit v0

    return v1

    .line 86
    .end local v1    # "changed":Z
    .end local v2    # "sources":Ljava/io/File;
    .end local v3    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v1

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    throw v1
.end method

.method private static ensureChosenMirror()Z
    .locals 7

    .line 139
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/usr/etc/termux/chosen_mirrors"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 140
    .local v0, "link":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/data/com.termux/files/usr/etc/termux/mirrors/chinese_mainland/mirrors.tuna.tsinghua.edu.cn"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 141
    .local v1, "target":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    .line 143
    :cond_0
    invoke-static {v0}, Lcom/termux/app/ux/UxMirror;->isSymlink(Ljava/io/File;)Z

    move-result v2

    const-string v4, "../mirrors/chinese_mainland/mirrors.tuna.tsinghua.edu.cn"

    const-string v5, "UxMirror"

    if-eqz v2, :cond_3

    .line 146
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/system/Os;->readlink(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 147
    .local v2, "resolved":Ljava/lang/String;
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    const-string v6, "mirrors.tuna.tsinghua.edu.cn"

    invoke-virtual {v2, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v6, :cond_1

    goto :goto_0

    .line 152
    .end local v2    # "resolved":Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 148
    .restart local v2    # "resolved":Ljava/lang/String;
    :cond_2
    :goto_0
    return v3

    .line 150
    .end local v2    # "resolved":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 154
    :goto_1
    :try_start_1
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 158
    goto :goto_2

    .line 155
    :catch_1
    move-exception v2

    .line 156
    .local v2, "e":Ljava/lang/Exception;
    const-string v4, "Failed to remove a stale chosen_mirrors link"

    invoke-static {v5, v4, v2}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 157
    return v3

    .line 159
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 161
    return v3

    .line 164
    :cond_4
    :goto_2
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 165
    .local v2, "parent":Ljava/io/File;
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_5

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 168
    :cond_5
    :try_start_2
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/system/Os;->symlink(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    const-string v4, "Selected the Tsinghua mirror for pkg"

    invoke-static {v5, v4}, Lcom/termux/shared/logger/Logger;->logInfo(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 170
    const/4 v3, 0x1

    return v3

    .line 171
    :catch_2
    move-exception v4

    .line 172
    .local v4, "e":Ljava/lang/Exception;
    const-string v6, "Failed to create chosen_mirrors symlink"

    invoke-static {v5, v6, v4}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 173
    return v3
.end method

.method private static isSymlink(Ljava/io/File;)Z
    .locals 3
    .param p0, "file"    # Ljava/io/File;

    .line 208
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/system/Os;->lstat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object v1

    iget v1, v1, Landroid/system/StructStat;->st_mode:I

    sget v2, Landroid/system/OsConstants;->S_IFLNK:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 210
    :catch_0
    move-exception v1

    .line 211
    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method public static isUsingTunaMirror()Z
    .locals 4

    .line 217
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/usr/etc/apt/sources.list"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 218
    .local v0, "sources":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 220
    :cond_0
    :try_start_0
    invoke-static {v0}, Lcom/termux/app/ux/UxMirror;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "mirrors.tuna.tsinghua.edu.cn"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    .line 221
    :catch_0
    move-exception v1

    .line 222
    .local v1, "e":Ljava/lang/Exception;
    return v2
.end method

.method private static pinMirrorSelection()Z
    .locals 6

    .line 190
    const-string v0, "UxMirror"

    new-instance v1, Ljava/io/File;

    const-string v2, "/data/data/com.termux/files/usr/etc/bash.bashrc"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 191
    .local v1, "bashrc":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    .line 194
    :cond_0
    :try_start_0
    invoke-static {v1}, Lcom/termux/app/ux/UxMirror;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    .line 195
    .local v2, "current":Ljava/lang/String;
    const-string v4, "# Termux To Go: pin the TUNA mirror"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v3

    .line 196
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n# Termux To Go: pin the TUNA mirror\n# Stop `pkg` from re-testing mirrors and overwriting sources.list.\nexport TERMUX_PKG_NO_MIRROR_SELECT=1\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/termux/app/ux/UxMirror;->writeFile(Ljava/io/File;Ljava/lang/String;)V

    .line 197
    const-string v4, "Pinned the mirror selection for pkg"

    invoke-static {v0, v4}, Lcom/termux/shared/logger/Logger;->logInfo(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 198
    const/4 v0, 0x1

    return v0

    .line 199
    .end local v2    # "current":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 200
    .local v2, "e":Ljava/lang/Exception;
    const-string v4, "Failed to pin the mirror selection"

    invoke-static {v0, v4, v2}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 201
    return v3
.end method

.method private static readFile(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    .param p0, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 304
    .local v0, "builder":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/io/InputStreamReader;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 305
    .local v1, "reader":Ljava/io/Reader;
    const/16 v2, 0x1000

    :try_start_0
    new-array v2, v2, [C

    .line 307
    .local v2, "buffer":[C
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/Reader;->read([C)I

    move-result v3

    move v4, v3

    .local v4, "read":I
    if-ltz v3, :cond_0

    .line 308
    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v4}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 310
    .end local v2    # "buffer":[C
    .end local v4    # "read":I
    :cond_0
    invoke-virtual {v1}, Ljava/io/Reader;->close()V

    .line 311
    .end local v1    # "reader":Ljava/io/Reader;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 304
    .restart local v1    # "reader":Ljava/io/Reader;
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/Reader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
.end method

.method private static writeFile(Ljava/io/File;Ljava/lang/String;)V
    .locals 3
    .param p0, "file"    # Ljava/io/File;
    .param p1, "content"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 315
    new-instance v0, Ljava/io/OutputStreamWriter;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    .line 316
    .local v0, "writer":Ljava/io/Writer;
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 317
    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    .line 318
    .end local v0    # "writer":Ljava/io/Writer;
    return-void

    .line 315
    .restart local v0    # "writer":Ljava/io/Writer;
    :catchall_0
    move-exception v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/Writer;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method
