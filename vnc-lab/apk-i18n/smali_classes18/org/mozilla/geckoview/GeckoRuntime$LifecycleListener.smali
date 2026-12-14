.class final Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;
.super Ljava/lang/Object;
.source "GeckoRuntime.java"

# interfaces
.implements Landroidx/lifecycle/DefaultLifecycleObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LifecycleListener"
.end annotation


# instance fields
.field private mPaused:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 164
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 162
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    .line 164
    return-void
.end method

.method static synthetic lambda$onResume$0()V
    .locals 1

    .line 203
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 202
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoAppShell;->setIs24HourFormat(Ljava/lang/Boolean;)V

    .line 204
    return-void
.end method

.method static synthetic lambda$onResume$1()V
    .locals 1

    .line 212
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/Clipboard;->updateSequenceNumber(Landroid/content/Context;)V

    .line 213
    return-void
.end method


# virtual methods
.method public onCreate(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    .line 168
    const-string p1, "GeckoRuntime"

    const-string v0, "Lifecycle: onCreate"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    return-void
.end method

.method public onPause(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    .line 219
    const-string p1, "GeckoRuntime"

    const-string v0, "Lifecycle: onPause"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    .line 222
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->pauseLocation()V

    .line 224
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->stop()V

    .line 225
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->onPause()V

    .line 226
    return-void
.end method

.method public onResume(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 2

    .line 178
    const-string p1, "GeckoRuntime"

    const-string v0, "Lifecycle: onResume"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    if-eqz p1, :cond_0

    .line 182
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->onResume()V

    goto :goto_0

    .line 188
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string v0, "GeckoView:InitialForeground"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 190
    :goto_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    .line 192
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->resumeLocation()V

    .line 195
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object p1

    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->start(Landroid/content/Context;)V

    .line 198
    new-instance p1, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1}, Lorg/mozilla/gecko/util/ThreadUtils;->postToBackgroundThread(Ljava/lang/Runnable;)V

    .line 209
    sget-object p1, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 210
    sget-object p1, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoHandler:Landroid/os/Handler;

    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 215
    :cond_1
    return-void
.end method

.method public onStart(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    .line 173
    const-string p1, "GeckoRuntime"

    const-string v0, "Lifecycle: onStart"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    return-void
.end method

.method public onStop(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string p1, "GeckoRuntime"

    const-string v0, "Lifecycle: onStop"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDestroy(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string p1, "GeckoRuntime"

    const-string v0, "Lifecycle: onDestroy"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
