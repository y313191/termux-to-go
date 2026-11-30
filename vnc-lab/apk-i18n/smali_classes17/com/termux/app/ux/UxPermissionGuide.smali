.class public final Lcom/termux/app/ux/UxPermissionGuide;
.super Ljava/lang/Object;
.source "UxPermissionGuide.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxPermissionGuide$Guide;,
        Lcom/termux/app/ux/UxPermissionGuide$IconView;,
        Lcom/termux/app/ux/UxPermissionGuide$Row;
    }
.end annotation


# static fields
.field private static final KEY_DONE:Ljava/lang/String; = "done"

.field private static final PREFS:Ljava/lang/String; = "ux_guide"

.field private static final REQ_NOTIF:I = 0x9a01

.field private static final REQ_STORAGE:I = 0x9a02

.field private static final TAG:Ljava/lang/String; = "ux_guide"

.field private static final T_ACCESS:I = 0x4

.field private static final T_BATTERY:I = 0x2

.field private static final T_FILES:I = 0x0

.field private static final T_NOTIF:I = 0x1

.field private static final T_OVERLAY:I = 0x3


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;)V
    .locals 0

    .line 49
    invoke-static {p0}, Lcom/termux/app/ux/UxPermissionGuide;->show(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1000(Landroid/content/Context;)Z
    .locals 0

    .line 49
    invoke-static {p0}, Lcom/termux/app/ux/UxPermissionGuide;->storageOk(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1100(Landroid/content/Context;)Z
    .locals 0

    .line 49
    invoke-static {p0}, Lcom/termux/app/ux/UxPermissionGuide;->notifOk(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Landroid/content/Context;)Z
    .locals 0

    .line 49
    invoke-static {p0}, Lcom/termux/app/ux/UxPermissionGuide;->batteryOk(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Landroid/content/Context;)Z
    .locals 0

    .line 49
    invoke-static {p0}, Lcom/termux/app/ux/UxPermissionGuide;->overlayOk(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Landroid/content/Context;)Z
    .locals 0

    .line 49
    invoke-static {p0}, Lcom/termux/app/ux/UxPermissionGuide;->accessOk(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private static accessOk(Landroid/content/Context;)Z
    .locals 0

    .line 155
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxClickService;->isEnabled(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 156
    :catchall_0
    move-exception p0

    .line 157
    const/4 p0, 0x0

    return p0
.end method

.method private static batteryOk(Landroid/content/Context;)Z
    .locals 2

    .line 133
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 134
    if-eqz v1, :cond_0

    .line 135
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 134
    :goto_0
    return v0

    .line 136
    :catchall_0
    move-exception p0

    .line 137
    return v0
.end method

.method public static maybeShow(Landroid/app/Activity;)V
    .locals 3

    .line 68
    if-nez p0, :cond_0

    .line 69
    return-void

    .line 72
    :cond_0
    :try_start_0
    const-string v0, "ux_guide"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 73
    const-string v2, "done"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 74
    return-void

    .line 76
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxPermissionGuide$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxPermissionGuide$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    goto :goto_0

    .line 81
    :catchall_0
    move-exception p0

    .line 83
    :goto_0
    return-void
.end method

.method private static notifOk(Landroid/content/Context;)Z
    .locals 4

    .line 118
    const/4 v0, 0x1

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const/4 v3, 0x0

    if-lt v1, v2, :cond_0

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    .line 119
    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 121
    return v3

    .line 123
    :cond_0
    const-string v1, "notification"

    .line 124
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 125
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :cond_2
    :goto_0
    return v0

    .line 126
    :catchall_0
    move-exception p0

    .line 127
    return v0
.end method

.method private static overlayOk(Landroid/content/Context;)Z
    .locals 3

    .line 142
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    .line 143
    return v2

    .line 146
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 147
    :catchall_0
    move-exception p0

    .line 148
    return v2
.end method

.method private static show(Landroid/app/Activity;)V
    .locals 3

    .line 87
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 88
    const-string v1, "ux_guide"

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 89
    return-void

    .line 91
    :cond_0
    new-instance v1, Lcom/termux/app/ux/UxPermissionGuide$Guide;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;-><init>(Landroid/app/Activity;)V

    .line 92
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p0, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    goto :goto_0

    .line 93
    :catchall_0
    move-exception p0

    .line 95
    :goto_0
    return-void
.end method

.method private static storageOk(Landroid/content/Context;)Z
    .locals 1

    .line 101
    :try_start_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    .line 103
    const/4 p0, 0x1

    return p0

    .line 106
    :cond_0
    goto :goto_0

    .line 105
    :catchall_0
    move-exception p0

    .line 107
    :goto_0
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p0, v0, :cond_1

    .line 109
    :try_start_1
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return p0

    .line 110
    :catchall_1
    move-exception p0

    .line 113
    :cond_1
    const/4 p0, 0x0

    return p0
.end method
