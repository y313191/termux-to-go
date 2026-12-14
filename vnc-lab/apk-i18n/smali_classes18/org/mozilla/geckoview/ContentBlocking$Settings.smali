.class public Lorg/mozilla/geckoview/ContentBlocking$Settings;
.super Lorg/mozilla/geckoview/RuntimeSettings;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Settings"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/ContentBlocking$Settings;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;


# instance fields
.field final mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mContentBlockingDatabase:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mSafeBrowsingProviders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
            ">;"
        }
    .end annotation
.end field

.field final mSbGlobalCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbHarmfulAddonList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeSimulationCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeSimulationEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeSimulationHitProbability:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeSimulationNegativeCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbRealTimeSimulationNegativeCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 107
    const/4 v0, 0x3

    new-array v0, v0, [Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    const/4 v1, 0x0

    sget-object v2, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_LEGACY_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_V5_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    aput-object v2, v0, v1

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 1224
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$Settings$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 588
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    .line 589
    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V
    .locals 1

    .line 597
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    .line 598
    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V
    .locals 6

    .line 608
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 105
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    .line 464
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 466
    const/16 v0, 0x2e

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->catToAtPref(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "urlclassifier.trackingTable"

    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 467
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 468
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "privacy.trackingprotection.cryptomining.enabled"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 469
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 472
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmListPref(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "urlclassifier.features.cryptomining.blacklistTables"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 473
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 474
    const-string v2, "privacy.trackingprotection.fingerprinting.enabled"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 475
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 478
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpListPref(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "urlclassifier.features.fingerprinting.blacklistTables"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 479
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 480
    const-string v2, "privacy.socialtracking.block_cookies.enabled"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 481
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 482
    const-string v2, "privacy.trackingprotection.socialtracking.enabled"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 483
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 486
    const/16 v2, 0x100

    const-string v3, "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

    invoke-static {v0, v2, v3}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "urlclassifier.features.socialtracking.annotate.blacklistTables"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 488
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 489
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "browser.safebrowsing.malware.enabled"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 490
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 491
    const-string v3, "browser.safebrowsing.phishing.enabled"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 492
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 493
    const-string v3, "privacy.trackingprotection.harmfuladdon.enabled"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 494
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 495
    const-string v3, "browser.safebrowsing.globalCache.enabled"

    invoke-direct {p1, p0, v3, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbGlobalCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 496
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 497
    const-string v3, "browser.safebrowsing.realTime.enabled"

    invoke-direct {p1, p0, v3, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 498
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 499
    const-string v3, "browser.safebrowsing.realTime.simulation.enabled"

    invoke-direct {p1, p0, v3, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 500
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 501
    const/4 v3, 0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "browser.safebrowsing.realTime.simulation.hitProbability"

    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationHitProbability:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 502
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 503
    const/16 v4, 0x12c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "browser.safebrowsing.realTime.simulation.cacheTTLSec"

    invoke-direct {p1, p0, v5, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 504
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 505
    const-string v5, "browser.safebrowsing.realTime.simulation.negativeCacheEnabled"

    invoke-direct {p1, p0, v5, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 506
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 507
    const-string v5, "browser.safebrowsing.realTime.simulation.negativeCacheTTLSec"

    invoke-direct {p1, p0, v5, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 508
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 510
    const-string v4, "network.cookie.cookieBehavior"

    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 511
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 514
    const-string v4, "network.cookie.cookieBehavior.pbmode"

    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 515
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 516
    const-string v3, "privacy.purge_trackers.enabled"

    invoke-direct {p1, p0, v3, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 518
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 519
    const-string v3, "privacy.trackingprotection.annotate_channels"

    invoke-direct {p1, p0, v3, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 520
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 521
    const-string v3, "privacy.annotate_channels.strict_list.enabled"

    invoke-direct {p1, p0, v3, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 523
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v3, "browser.contentblocking.category"

    const-string v4, "standard"

    invoke-direct {p1, p0, v3, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 526
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 527
    const-string v3, "browser.contentblocking.database.enabled"

    invoke-direct {p1, p0, v3, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mContentBlockingDatabase:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 529
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 530
    const-string v3, "privacy.trackingprotection.allow_list.baseline.enabled"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 532
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 533
    const-string v3, "privacy.trackingprotection.allow_list.convenience.enabled"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 535
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 536
    const-string v2, "privacy.query_stripping.enabled"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 538
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 539
    const-string v2, "privacy.query_stripping.enabled.pbmode"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 541
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.query_stripping.allow_list"

    const-string v3, ""

    invoke-direct {p1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 544
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v2, "privacy.query_stripping.strip_list"

    invoke-direct {p1, p0, v2, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 547
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 550
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "privacy.bounceTrackingProtection.mode"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 552
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 553
    const-string v2, "privacy.trackingprotection.emailtracking.enabled"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 555
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 556
    const-string v2, "privacy.trackingprotection.emailtracking.pbmode.enabled"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 558
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 561
    const/16 v1, 0x200

    const-string v2, "base-email-track-digest256"

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "urlclassifier.features.emailtracking.blocklistTables"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 563
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 566
    const/16 v1, 0x4000

    const-string v2, "harmful-addon-block-digest256"

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "urlclassifier.features.harmfuladdon.blocklistTables"

    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddonList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 568
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v0, "moztest-malware-simple"

    const-string v1, "moztest-unwanted-simple"

    const-string v2, "goog-malware-proto"

    const-string v3, "goog-unwanted-proto"

    const-string v4, "moztest-harmful-simple"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 571
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "urlclassifier.malwareTable"

    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 577
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v0, "goog-phish-proto"

    const-string v1, "moztest-phish-simple"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 580
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "urlclassifier.phishTable"

    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 610
    if-eqz p2, :cond_0

    .line 611
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    goto :goto_0

    .line 614
    :cond_0
    sget-object p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;->DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 616
    :goto_0
    return-void
.end method


# virtual methods
.method public getAllowListBaselineTrackingProtection()Z
    .locals 1

    .line 1267
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getAllowListConvenienceTrackingProtection()Z
    .locals 1

    .line 1276
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getAntiTrackingCategories()I
    .locals 2

    .line 1038
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->atListToAtCat(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1039
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->cmListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1040
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->fpListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1041
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->stListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1042
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->etbListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    .line 1038
    return v0
.end method

.method public getBounceTrackingProtectionMode()I
    .locals 1

    .line 1246
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smmapToBounceTrackingProtectionMode(I)I

    move-result v0

    return v0
.end method

.method public getContentBlockingDatabaseStatus()Z
    .locals 1

    .line 1307
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mContentBlockingDatabase:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getCookieBehavior()I
    .locals 1

    .line 1102
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getCookieBehaviorPrivateMode()I
    .locals 1

    .line 1124
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getCookiePurging()Z
    .locals 1

    .line 1145
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getEmailTrackerBlockingPrivateBrowsingEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 1168
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getEnhancedTrackingProtectionCategory()I
    .locals 2

    .line 1065
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1066
    const-string v1, "strict"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1067
    const/4 v0, 0x1

    return v0

    .line 1068
    :cond_0
    const-string v1, "standard"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1069
    const/4 v0, 0x0

    return v0

    .line 1071
    :cond_1
    const/4 v0, 0x2

    return v0
.end method

.method public getEnhancedTrackingProtectionLevel()I
    .locals 1

    .line 1051
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1052
    const/4 v0, 0x2

    return v0

    .line 1053
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1054
    const/4 v0, 0x1

    return v0

    .line 1056
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public getQueryParameterStrippingAllowList()[Ljava/lang/String;
    .locals 1

    .line 902
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getQueryParameterStrippingEnabled()Z
    .locals 1

    .line 1199
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getQueryParameterStrippingPrivateBrowsingEnabled()Z
    .locals 1

    .line 1220
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getQueryParameterStrippingStripList()[Ljava/lang/String;
    .locals 1

    .line 924
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSafeBrowsingCategories()I
    .locals 2

    .line 1090
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->sbMalwareToSbCat(Z)I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1091
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->sbPhishingToSbCat(Z)I

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1092
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->sbHarmfulAddonToSbCat(Z)I

    move-result v1

    or-int/2addr v0, v1

    .line 1090
    return v0
.end method

.method public getSafeBrowsingGlobalCacheEnabled()Z
    .locals 1

    .line 702
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbGlobalCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getSafeBrowsingMalwareTable()[Ljava/lang/String;
    .locals 1

    .line 880
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSafeBrowsingPhishingTable()[Ljava/lang/String;
    .locals 1

    .line 857
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSafeBrowsingProviders()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
            ">;"
        }
    .end annotation

    .line 635
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getSafeBrowsingRealTimeEnabled()Z
    .locals 1

    .line 722
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getSafeBrowsingRealTimeSimulationCacheTTLSec()I
    .locals 1

    .line 788
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getSafeBrowsingRealTimeSimulationEnabled()Z
    .locals 1

    .line 743
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getSafeBrowsingRealTimeSimulationHitProbability()I
    .locals 1

    .line 765
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationHitProbability:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getSafeBrowsingRealTimeSimulationNegativeCacheEnabled()Z
    .locals 1

    .line 810
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getSafeBrowsingRealTimeSimulationNegativeCacheTTLSec()I
    .locals 1

    .line 833
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getSafeBrowsingV5Enabled()Ljava/lang/Boolean;
    .locals 2

    .line 667
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    const-string v1, "google5"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 668
    const/4 v1, 0x0

    .line 669
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 668
    if-nez v0, :cond_0

    .line 669
    return-object v1

    .line 672
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->getEnabled()Ljava/lang/Boolean;

    move-result-object v0

    .line 673
    if-nez v0, :cond_1

    .line 674
    return-object v1

    .line 677
    :cond_1
    return-object v0
.end method

.method public getStrictSocialTrackingProtection()Z
    .locals 1

    .line 1081
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setAllowListBaselineTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1286
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1287
    return-object p0
.end method

.method public setAllowListConvenienceTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1297
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1298
    return-object p0
.end method

.method public setAntiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 3

    .line 947
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToAtPref(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 949
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 950
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmListPref(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 952
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 953
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpListPref(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 955
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToStPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 956
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/16 v1, 0x100

    const-string v2, "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

    invoke-static {p1, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 958
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToEtbPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 959
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/16 v1, 0x200

    const-string v2, "base-email-track-digest256"

    invoke-static {p1, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 960
    return-object p0
.end method

.method public setBounceTrackingProtectionMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1257
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1258
    return-object p0
.end method

.method public setContentBlockingDatabaseStatus(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1318
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mContentBlockingDatabase:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1319
    return-object p0
.end method

.method public setCookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1113
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1114
    return-object p0
.end method

.method public setCookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1135
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1136
    return-object p0
.end method

.method public setCookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1158
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1159
    return-object p0
.end method

.method public setEmailTrackerBlockingPrivateBrowsing(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1178
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1179
    return-object p0
.end method

.method public setEnhancedTrackingProtectionCategory(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 993
    if-nez p1, :cond_0

    .line 994
    iget-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v0, "standard"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    goto :goto_0

    .line 995
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 996
    iget-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v0, "strict"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    goto :goto_0

    .line 997
    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 998
    iget-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v0, "custom"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1001
    :cond_2
    :goto_0
    return-object p0
.end method

.method public setEnhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 5

    .line 978
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq p1, v3, :cond_1

    if-ne p1, v2, :cond_0

    goto :goto_0

    :cond_0
    move v4, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v3

    .line 979
    :goto_1
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 978
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 980
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    if-ne p1, v2, :cond_2

    move v1, v3

    :cond_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 981
    return-object p0
.end method

.method public varargs setQueryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 891
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 892
    return-object p0
.end method

.method public setQueryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1189
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1190
    return-object p0
.end method

.method public setQueryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1210
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1211
    return-object p0
.end method

.method public varargs setQueryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 913
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 914
    return-object p0
.end method

.method public setSafeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 2

    .line 1026
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToSbMalware(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1027
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToSbPhishing(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1028
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToSbHarmfulAddon(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1029
    return-object p0
.end method

.method public setSafeBrowsingGlobalCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 712
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbGlobalCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 713
    return-object p0
.end method

.method public varargs setSafeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 935
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 936
    return-object p0
.end method

.method public varargs setSafeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 868
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 869
    return-object p0
.end method

.method public varargs setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 6

    .line 652
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 654
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 655
    iget-object v3, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v5, p0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 654
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 658
    :cond_0
    return-object p0
.end method

.method public setSafeBrowsingRealTimeEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 732
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 733
    return-object p0
.end method

.method public setSafeBrowsingRealTimeSimulationCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 799
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 800
    return-object p0
.end method

.method public setSafeBrowsingRealTimeSimulationEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 754
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 755
    return-object p0
.end method

.method public setSafeBrowsingRealTimeSimulationHitProbability(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 777
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationHitProbability:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 778
    return-object p0
.end method

.method public setSafeBrowsingRealTimeSimulationNegativeCacheEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 822
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 823
    return-object p0
.end method

.method public setSafeBrowsingRealTimeSimulationNegativeCacheTTLSec(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 845
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbRealTimeSimulationNegativeCacheTTLSec:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 846
    return-object p0
.end method

.method public setSafeBrowsingV5Enabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 2

    .line 687
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    const-string v1, "google5"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 688
    if-nez v0, :cond_0

    .line 689
    return-object p0

    .line 692
    :cond_0
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 693
    return-object p0
.end method

.method public setStrictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1014
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1015
    return-object p0
.end method

.method protected updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 4

    .line 620
    invoke-super {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 622
    check-cast p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 623
    iget-object p1, p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 624
    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v3, p0, v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 625
    goto :goto_0

    .line 626
    :cond_0
    return-void
.end method
