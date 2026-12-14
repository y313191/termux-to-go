.class public final Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
.super Lorg/mozilla/geckoview/RuntimeSettings$Builder;
.source "GeckoRuntimeSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoRuntimeSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/RuntimeSettings$Builder<",
        "Lorg/mozilla/geckoview/GeckoRuntimeSettings;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public aboutConfigEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 548
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 549
    return-object p0
.end method

.method public allowInsecureConnections(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 571
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setAllowInsecureConnections(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 572
    return-object p0
.end method

.method public appZygoteProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 2

    .line 733
    if-eqz p1, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    .line 734
    const-string p1, "GeckoRuntimeSettings"

    const-string v0, "Cannot set app Zygote preloading to true below SDK 29 (Android 10)!"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 736
    return-object p0

    .line 738
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 740
    return-object p0
.end method

.method public arguments([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 56
    if-eqz p1, :cond_0

    .line 59
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 60
    return-object p0

    .line 57
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Arguments must not  be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public automaticFontSizeAdjustment(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 252
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setAutomaticFontSizeAdjustment(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 253
    return-object p0
.end method

.method public configFilePath(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 86
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    .line 87
    return-object p0
.end method

.method public consoleOutput(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 239
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 240
    return-object p0
.end method

.method public contentBlocking(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 463
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 464
    return-object p0
.end method

.method public crashHandler(Ljava/lang/Class;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;"
        }
    .end annotation

    .line 441
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    .line 442
    return-object p0
.end method

.method public crashPullNeverShowAgain(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 401
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteSettingCrashPullNeverShowAgain:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->set(Ljava/lang/Object;)V

    .line 402
    return-object p0
.end method

.method public creditCardSecurityCodeEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 367
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setCreditCardSecurityCodeEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 368
    return-object p0
.end method

.method public debugLogging(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 2

    .line 533
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDevToolsConsoleToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 534
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleServiceToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 535
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGeckoViewLogLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    if-eqz p1, :cond_0

    const-string p1, "Debug"

    goto :goto_0

    :cond_0
    const-string p1, "Fatal"

    :goto_0
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 536
    return-object p0
.end method

.method public defaultRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 655
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setDefaultRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 656
    return-object p0
.end method

.method public displayDensityOverride(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 318
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 319
    return-object p0
.end method

.method public displayDpiOverride(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 329
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 330
    return-object p0
.end method

.method public doubleTapZoomingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 497
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 498
    return-object p0
.end method

.method public enterpriseRootsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 284
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setEnterpriseRootsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 285
    return-object p0
.end method

.method public experimentDelegate(Lorg/mozilla/geckoview/ExperimentDelegate;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 521
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    .line 522
    return-object p0
.end method

.method public extensionsProcessCrashThreshold(Ljava/lang/Integer;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 122
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->set(Ljava/lang/Object;)V

    .line 123
    return-object p0
.end method

.method public extensionsProcessCrashTimeframe(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 136
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->set(Ljava/lang/Object;)V

    .line 137
    return-object p0
.end method

.method public extensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 110
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->set(Ljava/lang/Object;)V

    .line 111
    return-object p0
.end method

.method public extensionsWebAPIEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 582
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 583
    return-object p0
.end method

.method public extras(Landroid/os/Bundle;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 70
    if-eqz p1, :cond_0

    .line 73
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 74
    return-object p0

    .line 71
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Extras must not  be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public fissionEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 378
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->set(Ljava/lang/Object;)V

    .line 379
    return-object p0
.end method

.method public fontInflation(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 307
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontInflationEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 308
    return-object p0
.end method

.method public fontSizeFactor(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 270
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontSizeFactor(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 271
    return-object p0
.end method

.method public forceUserScalableEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 560
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 561
    return-object p0
.end method

.method public glMsaaLevel(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 508
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 509
    return-object p0
.end method

.method public globalPrivacyControlEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 161
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setGlobalPrivacyControl(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 162
    return-object p0
.end method

.method public inputAutoZoomEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 486
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 487
    return-object p0
.end method

.method public isolatedProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 718
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 719
    return-object p0
.end method

.method public javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 147
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 148
    return-object p0
.end method

.method public largeKeepaliveFactor(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 667
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLargeKeepaliveFactor(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 668
    return-object p0
.end method

.method public locales([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 452
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 453
    return-object p0
.end method

.method public loginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 354
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLoginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 355
    return-object p0
.end method

.method public lowMemoryDetection(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 679
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 680
    return-object p0
.end method

.method protected newSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 46
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    return-object v0
.end method

.method protected bridge synthetic newSettings(Lorg/mozilla/geckoview/RuntimeSettings;)Lorg/mozilla/geckoview/RuntimeSettings;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 38
    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->newSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object p1

    return-object p1
.end method

.method public pauseForDebugger(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 196
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 197
    return-object p0
.end method

.method public preferredColorScheme(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 475
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setPreferredColorScheme(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 476
    return-object p0
.end method

.method public proguardUuid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 98
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProguardUuid:Ljava/lang/String;

    .line 99
    return-object p0
.end method

.method public remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 172
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 173
    return-object p0
.end method

.method public screenSizeOverride(II)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 341
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 342
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput p2, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 343
    return-object p0
.end method

.method public setLnaBlockTrackers(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 608
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLnaBlockTrackers(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 609
    return-object p0
.end method

.method public setLnaBlocking(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 595
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLnaBlocking(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 596
    return-object p0
.end method

.method public setLnaEnabled(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 620
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLnaEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 621
    return-object p0
.end method

.method public setSameDocumentNavigationOverridesLoadType(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 691
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setSameDocumentNavigationOverridesLoadType(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 692
    return-object p0
.end method

.method public setSameDocumentNavigationOverridesLoadTypeForceDisable(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 706
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setSameDocumentNavigationOverridesLoadTypeForceDisable(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 707
    return-object p0
.end method

.method public translationsOfferPopup(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 389
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setTranslationsOfferPopup(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 390
    return-object p0
.end method

.method public trustedRecursiveResolverMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 633
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setTrustedRecursiveResolverMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 634
    return-object p0
.end method

.method public trustedRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 644
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setTrustedRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 645
    return-object p0
.end method

.method public useMaxScreenDepth(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 210
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 211
    return-object p0
.end method

.method public webFontsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 183
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 184
    return-object p0
.end method

.method public webManifest(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 224
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 225
    return-object p0
.end method
