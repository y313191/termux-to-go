.class public final Lcom/termux/app/ux/UxPrefs;
.super Ljava/lang/Object;
.source "UxPrefs.java"


# static fields
.field private static final FILE_NAME:Ljava/lang/String; = "termux_shell_prefs"

.field public static final KEY_EXTRA_KEYS_ENABLED:Ljava/lang/String; = "extra_keys_enabled"

.field public static final KEY_FOLLOW_SYSTEM_DARK:Ljava/lang/String; = "follow_system_dark"

.field public static final KEY_KEEP_SCREEN_ON:Ljava/lang/String; = "keep_screen_on"

.field public static final KEY_SHOW_MOTD:Ljava/lang/String; = "show_motd"

.field public static final KEY_TERM_BACKGROUND:Ljava/lang/String; = "term_background"

.field public static final KEY_TERM_FONT_SIZE:Ljava/lang/String; = "term_font_size"

.field public static final KEY_TERM_FOREGROUND:Ljava/lang/String; = "term_foreground"

.field public static final TERMINAL_THEMES:[[Ljava/lang/String;


# instance fields
.field private final mPrefs:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 22
    const/4 v0, 0x6

    new-array v0, v0, [[Ljava/lang/String;

    const-string v1, "\u7ecf\u5178\u9ed1"

    const-string v2, "#000000"

    const-string v3, "#FFFFFF"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "#0F1B2D"

    const-string v2, "#DCE6F5"

    const-string v4, "\u6df1\u84dd"

    filled-new-array {v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "#0B1F17"

    const-string v2, "#C8E6C9"

    const-string v4, "\u58a8\u7eff"

    filled-new-array {v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "#1E1E1E"

    const-string v2, "#E8E8E8"

    const-string v4, "\u70ad\u7070"

    filled-new-array {v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "#F5F0E1"

    const-string v2, "#2B2B2B"

    const-string v4, "\u7f8a\u76ae\u7eb8"

    filled-new-array {v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const-string v1, "\u65e5\u5149\u767d"

    const-string v2, "#1A1A1A"

    filled-new-array {v1, v3, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sput-object v0, Lcom/termux/app/ux/UxPrefs;->TERMINAL_THEMES:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "termux_shell_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxPrefs;->mPrefs:Landroid/content/SharedPreferences;

    .line 35
    return-void
.end method

.method public static get(Landroid/content/Context;)Lcom/termux/app/ux/UxPrefs;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .line 38
    new-instance v0, Lcom/termux/app/ux/UxPrefs;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxPrefs;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public getTerminalBackground()Ljava/lang/String;
    .locals 3

    .line 42
    iget-object v0, p0, Lcom/termux/app/ux/UxPrefs;->mPrefs:Landroid/content/SharedPreferences;

    const-string v1, "term_background"

    const-string v2, "#000000"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTerminalFontSize()I
    .locals 3

    .line 50
    iget-object v0, p0, Lcom/termux/app/ux/UxPrefs;->mPrefs:Landroid/content/SharedPreferences;

    const-string v1, "term_font_size"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getTerminalForeground()Ljava/lang/String;
    .locals 3

    .line 46
    iget-object v0, p0, Lcom/termux/app/ux/UxPrefs;->mPrefs:Landroid/content/SharedPreferences;

    const-string v1, "term_foreground"

    const-string v2, "#FFFFFF"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isExtraKeysEnabled()Z
    .locals 3

    .line 54
    iget-object v0, p0, Lcom/termux/app/ux/UxPrefs;->mPrefs:Landroid/content/SharedPreferences;

    const-string v1, "extra_keys_enabled"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isFollowSystemDarkMode()Z
    .locals 3

    .line 58
    iget-object v0, p0, Lcom/termux/app/ux/UxPrefs;->mPrefs:Landroid/content/SharedPreferences;

    const-string v1, "follow_system_dark"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isKeepScreenOn()Z
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/termux/app/ux/UxPrefs;->mPrefs:Landroid/content/SharedPreferences;

    const-string v1, "keep_screen_on"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public putBoolean(Ljava/lang/String;Z)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Z

    .line 74
    iget-object v0, p0, Lcom/termux/app/ux/UxPrefs;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 75
    return-void
.end method

.method public putInt(Ljava/lang/String;I)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # I

    .line 70
    iget-object v0, p0, Lcom/termux/app/ux/UxPrefs;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    return-void
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 66
    iget-object v0, p0, Lcom/termux/app/ux/UxPrefs;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 67
    return-void
.end method
