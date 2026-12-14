.class final Lorg/mozilla/geckoview/GeckoFontScaleListener;
.super Landroid/database/ContentObserver;
.source "GeckoFontScaleListener.java"


# static fields
.field private static final DEFAULT_FONT_SCALE:F = 1.0f

.field private static final LOGTAG:Ljava/lang/String; = "GeckoFontScaleListener"

.field private static final sInstance:Lorg/mozilla/geckoview/GeckoFontScaleListener;


# instance fields
.field private mApplicationContext:Landroid/content/Context;

.field private mAttached:Z

.field private mEnabled:Z

.field private mPrevGeckoFontScale:F

.field private mRunning:Z

.field private mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    new-instance v0, Lorg/mozilla/geckoview/GeckoFontScaleListener;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->sInstance:Lorg/mozilla/geckoview/GeckoFontScaleListener;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 45
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 46
    return-void
.end method

.method public static getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;
    .locals 1

    .line 40
    sget-object v0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->sInstance:Lorg/mozilla/geckoview/GeckoFontScaleListener;

    return-object v0
.end method

.method private onEnabledChange()V
    .locals 1

    .line 109
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    if-nez v0, :cond_0

    .line 110
    return-void

    .line 113
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mEnabled:Z

    if-eqz v0, :cond_1

    .line 114
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->start()V

    goto :goto_0

    .line 116
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->stop()V

    .line 118
    :goto_0
    return-void
.end method

.method private onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V
    .locals 1

    .line 150
    if-nez p2, :cond_1

    .line 151
    nop

    .line 152
    const-string p2, "font_scale"

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, p2, v0}, Landroid/provider/Settings$System;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result p1

    .line 154
    const/4 p2, 0x0

    cmpg-float p2, p1, p2

    if-gez p2, :cond_0

    .line 155
    goto :goto_0

    .line 154
    :cond_0
    move v0, p1

    goto :goto_0

    .line 158
    :cond_1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mPrevGeckoFontScale:F

    .line 161
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontSizeFactorInternal(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 162
    return-void
.end method

.method private start()V
    .locals 3

    .line 121
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    if-eqz v0, :cond_0

    .line 122
    return-void

    .line 125
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontSizeFactor()F

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mPrevGeckoFontScale:F

    .line 126
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 127
    const-string v1, "font_scale"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 128
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 129
    invoke-direct {p0, v0, v2}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V

    .line 131
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    .line 132
    return-void
.end method

.method private stop()V
    .locals 2

    .line 135
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    if-nez v0, :cond_0

    .line 136
    return-void

    .line 139
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 140
    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 141
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V

    .line 143
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    .line 144
    return-void
.end method


# virtual methods
.method public attachToContext(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V
    .locals 1

    .line 53
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 55
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    if-eqz v0, :cond_0

    .line 56
    const-string p1, "GeckoFontScaleListener"

    const-string p2, "Already attached!"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    return-void

    .line 60
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    .line 61
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 62
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    .line 63
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onEnabledChange()V

    .line 64
    return-void
.end method

.method public detachFromContext()V
    .locals 2

    .line 71
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 73
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    if-nez v0, :cond_0

    .line 74
    const-string v0, "GeckoFontScaleListener"

    const-string v1, "Already detached!"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    return-void

    .line 78
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->stop()V

    .line 79
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    .line 80
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 81
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    .line 82
    return-void
.end method

.method public getEnabled()Z
    .locals 1

    .line 105
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mEnabled:Z

    return v0
.end method

.method public onChange(Z)V
    .locals 1

    .line 167
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V

    .line 168
    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 94
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 95
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mEnabled:Z

    .line 96
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onEnabledChange()V

    .line 97
    return-void
.end method
