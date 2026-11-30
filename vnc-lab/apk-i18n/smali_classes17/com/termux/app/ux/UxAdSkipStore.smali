.class public Lcom/termux/app/ux/UxAdSkipStore;
.super Ljava/lang/Object;
.source "UxAdSkipStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxAdSkipStore$Config;
    }
.end annotation


# static fields
.field private static final KEY:Ljava/lang/String; = "config"

.field private static final PREFS:Ljava/lang/String; = "ux_adskip"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clamp(III)I
    .locals 0

    .line 99
    if-ge p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    if-le p0, p2, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method public static load(Landroid/content/Context;)Lcom/termux/app/ux/UxAdSkipStore$Config;
    .locals 6

    .line 58
    const-string v0, ""

    new-instance v1, Lcom/termux/app/ux/UxAdSkipStore$Config;

    invoke-direct {v1}, Lcom/termux/app/ux/UxAdSkipStore$Config;-><init>()V

    .line 59
    if-nez p0, :cond_0

    .line 60
    return-object v1

    .line 63
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxAdSkipStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "config"

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 64
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 67
    :cond_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 68
    const-string p0, "enabled"

    const/4 v3, 0x0

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->enabled:Z

    .line 69
    const-string p0, "scanWindowMs"

    const/16 v4, 0x1f40

    invoke-virtual {v2, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v4, 0x3e8

    const/16 v5, 0x7530

    invoke-static {p0, v4, v5}, Lcom/termux/app/ux/UxAdSkipStore;->clamp(III)I

    move-result p0

    iput p0, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanWindowMs:I

    .line 70
    const-string p0, "scanIntervalMs"

    const/16 v4, 0x190

    invoke-virtual {v2, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v4, 0x96

    const/16 v5, 0xbb8

    invoke-static {p0, v4, v5}, Lcom/termux/app/ux/UxAdSkipStore;->clamp(III)I

    move-result p0

    iput p0, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanIntervalMs:I

    .line 71
    const-string p0, "blacklist"

    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->blacklist:Ljava/lang/String;

    .line 72
    const-string p0, "skippedCount"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->skippedCount:I

    .line 73
    const-string p0, "lastSkipPkg"

    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipPkg:Ljava/lang/String;

    .line 74
    const-string p0, "lastSkipAt"

    const-wide/16 v3, 0x0

    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    goto :goto_1

    .line 65
    :cond_2
    :goto_0
    return-object v1

    .line 75
    :catchall_0
    move-exception p0

    .line 77
    :goto_1
    return-object v1
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 54
    const-string v0, "ux_adskip"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static save(Landroid/content/Context;Lcom/termux/app/ux/UxAdSkipStore$Config;)V
    .locals 4

    .line 81
    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    .line 85
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 86
    const-string v1, "enabled"

    iget-boolean v2, p1, Lcom/termux/app/ux/UxAdSkipStore$Config;->enabled:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 87
    const-string v1, "scanWindowMs"

    iget v2, p1, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanWindowMs:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 88
    const-string v1, "scanIntervalMs"

    iget v2, p1, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanIntervalMs:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 89
    const-string v1, "blacklist"

    iget-object v2, p1, Lcom/termux/app/ux/UxAdSkipStore$Config;->blacklist:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 90
    const-string v1, "skippedCount"

    iget v2, p1, Lcom/termux/app/ux/UxAdSkipStore$Config;->skippedCount:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 91
    const-string v1, "lastSkipPkg"

    iget-object v2, p1, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipPkg:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 92
    const-string v1, "lastSkipAt"

    iget-wide v2, p1, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipAt:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 93
    invoke-static {p0}, Lcom/termux/app/ux/UxAdSkipStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "config"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    goto :goto_0

    .line 94
    :catchall_0
    move-exception p0

    .line 96
    :goto_0
    return-void

    .line 82
    :cond_1
    :goto_1
    return-void
.end method
