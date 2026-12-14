.class public Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
.super Lorg/mozilla/geckoview/RuntimeSettings$Builder;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking$Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/RuntimeSettings$Builder<",
        "Lorg/mozilla/geckoview/ContentBlocking$Settings;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 117
    invoke-direct {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public allowListBaselineTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 348
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setAllowListBaselineTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 349
    return-object p0
.end method

.method public allowListConvenienceTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 361
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setAllowListConvenienceTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 362
    return-object p0
.end method

.method public antiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 171
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setAntiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 172
    return-object p0
.end method

.method public bounceTrackingProtectionMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 336
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setBounceTrackingProtectionMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 337
    return-object p0
.end method

.method public contentBlockingDatabase(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 374
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setContentBlockingDatabaseStatus(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 375
    return-object p0
.end method

.method public cookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 195
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 196
    return-object p0
.end method

.method public cookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 207
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 208
    return-object p0
.end method

.method public cookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 277
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 278
    return-object p0
.end method

.method public emailTrackerBlockingPrivateMode(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 249
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setEmailTrackerBlockingPrivateBrowsing(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 250
    return-object p0
.end method

.method public enhancedTrackingProtectionCategory(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 237
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setEnhancedTrackingProtectionCategory(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 238
    return-object p0
.end method

.method public enhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 220
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setEnhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 221
    return-object p0
.end method

.method protected newSettings(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 121
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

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

    .line 114
    check-cast p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->newSettings(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    move-result-object p1

    return-object p1
.end method

.method public varargs queryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 312
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 313
    return-object p0
.end method

.method public queryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 289
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 290
    return-object p0
.end method

.method public queryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 301
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 302
    return-object p0
.end method

.method public varargs queryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 324
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 325
    return-object p0
.end method

.method public safeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 183
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 184
    return-object p0
.end method

.method public safeBrowsingGlobalCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 385
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingGlobalCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 386
    return-object p0
.end method

.method public safeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 159
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 160
    return-object p0
.end method

.method public safeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 146
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 147
    return-object p0
.end method

.method public varargs safeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 133
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 134
    return-object p0
.end method

.method public safeBrowsingRealTimeEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 396
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 397
    return-object p0
.end method

.method public safeBrowsingRealTimeSimulationCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 433
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeSimulationCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 434
    return-object p0
.end method

.method public safeBrowsingRealTimeSimulationEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 408
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeSimulationEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 409
    return-object p0
.end method

.method public safeBrowsingRealTimeSimulationHitProbability(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 421
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeSimulationHitProbability(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 422
    return-object p0
.end method

.method public safeBrowsingRealTimeSimulationNegativeCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 446
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeSimulationNegativeCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 447
    return-object p0
.end method

.method public safeBrowsingRealTimeSimulationNegativeCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 459
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingRealTimeSimulationNegativeCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 460
    return-object p0
.end method

.method public strictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 263
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setStrictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 264
    return-object p0
.end method
