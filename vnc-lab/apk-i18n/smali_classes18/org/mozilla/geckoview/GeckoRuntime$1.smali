.class Lorg/mozilla/geckoview/GeckoRuntime$1;
.super Ljava/lang/Object;
.source "GeckoRuntime.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 337
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$handleMessage$0(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 356
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 357
    invoke-interface {p0, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 358
    return-object v0

    .line 360
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v1

    if-nez v1, :cond_1

    .line 361
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntime;->-$$Nest$sfgetsRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 363
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 364
    return-object v0
.end method

.method static synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " Could not open tab."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 370
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 383
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 384
    invoke-interface {p0, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 385
    return-object v0

    .line 387
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v1

    .line 388
    if-nez v1, :cond_1

    .line 389
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntime;->-$$Nest$sfgetsRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 391
    :cond_1
    new-instance v2, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 392
    const-string v3, "isOpen"

    invoke-virtual {v2, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 393
    const-string v1, "sessionId"

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    invoke-interface {p0, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 395
    return-object v0
.end method

.method static synthetic lambda$handleMessage$3(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 400
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " Could not open tab."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 401
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 344
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    .line 346
    const-string v1, "Gecko:Exited"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoRuntime;->-$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 347
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoRuntime;->-$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    move-result-object p1

    invoke-interface {p1}, Lorg/mozilla/geckoview/GeckoRuntime$Delegate;->onShutdown()V

    .line 348
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoRuntime;->-$$Nest$fgetmEventListener(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/gecko/util/BundleEventListener;

    move-result-object p2

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object p3

    .line 349
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto/16 :goto_1

    .line 350
    :cond_0
    const-string v1, "GeckoView:Test:NewTab"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "about:blank"

    const-string v3, "url"

    if-eqz v1, :cond_1

    .line 351
    invoke-virtual {p2, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 352
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoRuntime;->-$$Nest$smserviceWorkerOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoRuntime$1$$ExternalSyntheticLambda0;

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/GeckoRuntime$1$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 353
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoRuntime$1$$ExternalSyntheticLambda1;

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/GeckoRuntime$1$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 366
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 372
    goto :goto_1

    :cond_1
    const-string v1, "GeckoView:ChildCrashReport"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    .line 373
    nop

    .line 374
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 373
    invoke-static {v0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->launchCrashReporter(Ljava/lang/Class;Landroid/content/Context;Lorg/mozilla/gecko/util/GeckoBundle;)Z

    goto :goto_1

    .line 377
    :cond_2
    const-string v0, "GeckoView:ServiceWorkerOpenWindow"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 378
    invoke-virtual {p2, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 379
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoRuntime;->-$$Nest$smserviceWorkerOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoRuntime$1$$ExternalSyntheticLambda2;

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/GeckoRuntime$1$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 380
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoRuntime$1$$ExternalSyntheticLambda3;

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/GeckoRuntime$1$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 397
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    goto :goto_0

    .line 403
    :cond_3
    const-string p3, "GeckoView:GeckoPreferences:Change"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 404
    nop

    .line 405
    const-string p1, "data"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;

    move-result-object p1

    .line 406
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime$1;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoRuntime;->-$$Nest$fgetmPreferencesObserverDelegate(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;

    move-result-object p2

    .line 408
    const-string p3, "GeckoRuntime"

    if-nez p1, :cond_4

    .line 409
    const-string p1, "Could not deserialize a message for onGeckoPreferenceChange!"

    invoke-static {p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 410
    :cond_4
    if-nez p2, :cond_5

    .line 411
    const-string p1, "No observer delegate is registered for onGeckoPreferenceChange!"

    invoke-static {p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 413
    :cond_5
    invoke-interface {p2, p1}, Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;->onGeckoPreferenceChange(Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;)V

    goto :goto_1

    .line 403
    :cond_6
    :goto_0
    nop

    .line 416
    :goto_1
    return-void
.end method
