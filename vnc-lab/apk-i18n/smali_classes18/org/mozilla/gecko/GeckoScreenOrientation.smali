.class public Lorg/mozilla/gecko/GeckoScreenOrientation;
.super Ljava/lang/Object;
.source "GeckoScreenOrientation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;,
        Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;
    }
.end annotation


# static fields
.field private static final DEFAULT_ROTATION:I = 0x0

.field private static final LOGTAG:Ljava/lang/String; = "GeckoScreenOrientation"

.field private static sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;


# instance fields
.field private final mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;


# direct methods
.method static bridge synthetic -$$Nest$fgetmListeners(Lorg/mozilla/gecko/GeckoScreenOrientation;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    return-object p0
.end method

.method private constructor <init>()V
    .locals 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    .line 83
    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update()Z

    .line 84
    return-void
.end method

.method public static getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;
    .locals 1

    .line 75
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation;->sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;

    if-nez v0, :cond_0

    .line 76
    new-instance v0, Lorg/mozilla/gecko/GeckoScreenOrientation;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation;->sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;

    .line 78
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation;->sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;

    return-object v0
.end method

.method private getRotation()I
    .locals 1

    .line 242
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getRotation()I

    move-result v0

    return v0
.end method

.method private getScreenOrientation(II)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;
    .locals 1

    .line 199
    const/4 v0, 0x1

    if-eqz p2, :cond_1

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move p2, v0

    .line 200
    :goto_1
    if-ne p1, v0, :cond_3

    .line 201
    if-eqz p2, :cond_2

    .line 204
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    .line 206
    :cond_2
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    .line 208
    :cond_3
    const/4 v0, 0x2

    if-ne p1, v0, :cond_5

    .line 209
    if-eqz p2, :cond_4

    .line 212
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    .line 214
    :cond_4
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    .line 216
    :cond_5
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->NONE:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1
.end method

.method private notifyListeners(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)V
    .locals 1

    .line 166
    new-instance v0, Lorg/mozilla/gecko/GeckoScreenOrientation$1;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation$1;-><init>(Lorg/mozilla/gecko/GeckoScreenOrientation;Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)V

    .line 176
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnUiThread()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 177
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 179
    :cond_0
    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 181
    :goto_0
    return-void
.end method


# virtual methods
.method public addListener(Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;)V
    .locals 1

    .line 92
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 93
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    return-void
.end method

.method public getAngle()S
    .locals 3

    .line 223
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getRotation()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    .line 233
    const-string v0, "GeckoScreenOrientation"

    const-string v2, "getAngle: unexpected rotation value"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    return v1

    .line 231
    :pswitch_0
    const/16 v0, 0x10e

    return v0

    .line 229
    :pswitch_1
    const/16 v0, 0xb4

    return v0

    .line 227
    :pswitch_2
    const/16 v0, 0x5a

    return v0

    .line 225
    :pswitch_3
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getScreenOrientation()Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;
    .locals 1

    .line 187
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object v0
.end method

.method public removeListener(Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;)V
    .locals 1

    .line 102
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 103
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 104
    return-void
.end method

.method public update()Z
    .locals 2

    .line 113
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 114
    if-nez v0, :cond_0

    .line 115
    const/4 v0, 0x0

    return v0

    .line 117
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getScreenSizeIgnoreOverride()Landroid/graphics/Rect;

    move-result-object v0

    .line 119
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-lt v1, v0, :cond_1

    const/4 v0, 0x2

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 120
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getRotation()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getScreenOrientation(II)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)Z

    move-result v0

    return v0
.end method

.method public update(I)Z
    .locals 1

    .line 131
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getRotation()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getScreenOrientation(II)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized update(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)Z
    .locals 2

    monitor-enter p0

    .line 144
    :try_start_0
    iget-short v0, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v1, v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 145
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 146
    :cond_0
    iget-short v0, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v1, v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 147
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 148
    :cond_1
    iget-short v0, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v1, v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 149
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 150
    :cond_2
    iget-short p1, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr p1, v0

    if-eqz p1, :cond_3

    .line 151
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 153
    :cond_3
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    .line 155
    :goto_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_4

    .line 156
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 158
    :cond_4
    :try_start_1
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    .line 159
    const-string p1, "GeckoScreenOrientation"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updating to new orientation "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->notifyListeners(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)V

    .line 161
    invoke-static {}, Lorg/mozilla/gecko/ScreenManagerHelper;->refreshScreenInfo()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 162
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 143
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
