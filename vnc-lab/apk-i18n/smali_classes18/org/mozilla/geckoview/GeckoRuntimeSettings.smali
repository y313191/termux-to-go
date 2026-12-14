.class public final Lorg/mozilla/geckoview/GeckoRuntimeSettings;
.super Lorg/mozilla/geckoview/RuntimeSettings;
.source "GeckoRuntimeSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$TrustedRecursiveResolverMode;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$HttpsOnlyMode;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$IpProtectionAuthProvider;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$FirefoxRelayMode;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$WebContentIsolationStrategy;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$ColorScheme;,
        Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    }
.end annotation


# static fields
.field public static final ALLOW_ALL:I = 0x0

.field public static final COLOR_SCHEME_DARK:I = 0x1

.field public static final COLOR_SCHEME_LIGHT:I = 0x0

.field public static final COLOR_SCHEME_SYSTEM:I = -0x1

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/GeckoRuntimeSettings;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_FONT_SIZE_FACTOR:F = 1.0f

.field private static final DEFAULT_LARGE_KEEPALIVE_FACTOR:I = 0x1

.field public static final FIREFOX_RELAY_AVAILABLE:Ljava/lang/String; = "available"

.field public static final FIREFOX_RELAY_DISABLED:Ljava/lang/String; = "disabled"

.field public static final FIREFOX_RELAY_ENABLED:Ljava/lang/String; = "enabled"

.field public static final FIREFOX_RELAY_OFFERED:Ljava/lang/String; = "offered"

.field private static final FONT_INFLATION_BASE_VALUE:I = 0x78

.field public static final HTTPS_ONLY:I = 0x2

.field public static final HTTPS_ONLY_PRIVATE:I = 0x1

.field public static final IP_PROTECTION_AUTH_PROVIDER_FXA:Ljava/lang/String; = "fxa"

.field public static final IP_PROTECTION_AUTH_PROVIDER_GPI:Ljava/lang/String; = "gpi"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoRuntimeSettings"

.field public static final STRATEGY_ISOLATE_EVERYTHING:I = 0x1

.field public static final STRATEGY_ISOLATE_HIGH_VALUE:I = 0x2

.field public static final STRATEGY_ISOLATE_NOTHING:I = 0x0

.field public static final TRR_MODE_DISABLED:I = 0x5

.field public static final TRR_MODE_FIRST:I = 0x2

.field public static final TRR_MODE_OFF:I = 0x0

.field public static final TRR_MODE_ONLY:I = 0x3


# instance fields
.field final mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mAppZygoteProcess:Z

.field mArgs:[Ljava/lang/String;

.field final mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mBannedPorts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mBaselineFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mBaselineFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field mConfigFilePath:Ljava/lang/String;

.field final mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mConsoleServiceToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

.field final mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mCrashHandler:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field

.field final mCreditCardSecurityCodeSupported:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mCrliteChannel:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mDebugPause:Z

.field final mDefaultRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mDevToolsConsoleToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mDisplayDensityOverride:F

.field mDisplayDpiOverride:I

.field final mDohAutoselectEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

.field final mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mExtras:Landroid/os/Bundle;

.field final mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFirefoxRelay:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field mFontSizeFactor:F

.field mForceEnableAccessibility:Z

.field final mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mGeckoViewLogLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mIpProtectionAuthProvider:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mIsolatedProcess:Z

.field final mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mLnaBlockTrackers:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mLnaBlocking:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mLnaEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mLowMemoryDetection:Z

.field final mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mPostQuantumKeyExchangeHttp3Enabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mPostQuantumKeyExchangeTLSEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mPreferredColorScheme:I

.field final mProcessCount:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field mProguardUuid:Ljava/lang/String;

.field final mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mRemoteSettingCrashPullNeverShowAgain:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field mRequestedLocales:[Ljava/lang/String;

.field private mRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

.field final mSameDocumentNavigationOverridesLoadType:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSameDocumentNavigationOverridesLoadTypeForceDisable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mScreenHeightOverride:I

.field mScreenWidthOverride:I

.field final mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mUseMaxScreenDepth:Z

.field final mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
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
    .locals 1

    .line 2675
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 909
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    .line 910
    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V
    .locals 9

    .line 913
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/RuntimeSettings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 761
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "dom.manifest.enabled"

    invoke-direct {v1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 762
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v4, "javascript.enabled"

    invoke-direct {v1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 763
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 764
    const/4 v4, 0x0

    .line 773
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 764
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string v7, "devtools.debugger.remote-enabled"

    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 765
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 766
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "browser.display.use_document_fonts"

    invoke-direct {v1, p0, v8, v7}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 767
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 768
    const-string v7, "geckoview.console.enabled"

    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 769
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    .line 770
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 771
    const-string v7, "security.enterprise_roots.enabled"

    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 772
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 773
    const-string v7, "font.size.inflation.minTwips"

    invoke-direct {v1, p0, v7, v5}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 774
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v7, "formhelper.autozoom"

    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 775
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 776
    const-string v7, "apz.allow_double_tap_zooming"

    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 777
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v7, 0x4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "webgl.msaa-samples"

    invoke-direct {v1, p0, v8, v7}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 778
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v7, "geckoview.logging"

    const-string v8, "Warn"

    invoke-direct {v1, p0, v7, v8}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGeckoViewLogLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 780
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 781
    const-string v7, "consoleservice.logcat"

    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleServiceToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 782
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 783
    const-string v7, "devtools.console.stdout.chrome"

    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDevToolsConsoleToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 784
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v7, "general.aboutConfig.enable"

    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 785
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "fission.autostart"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 787
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 788
    const-string v7, "browser.ui.zoom.force-user-scalable"

    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 789
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "fission.webContentIsolationStrategy"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 791
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 792
    const-string v7, "signon.autofillForms"

    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 793
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "signon.firefoxRelay.feature"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFirefoxRelay:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 795
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v7, "extensions.formautofill.creditCards.cvv.supported"

    const-string v8, "off"

    invoke-direct {v1, p0, v7, v8}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCreditCardSecurityCodeSupported:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 797
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "toolkit.ipProtection.android.authProvider"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIpProtectionAuthProvider:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 799
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 800
    const-string v7, "browser.translations.automaticallyPopup"

    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 801
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 802
    const-string v7, "dom.security.https_only_mode"

    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 803
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 804
    const-string v7, "dom.security.https_only_mode_pbm"

    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 806
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "network.lna.blocking"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlocking:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 808
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "network.lna.block_trackers"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlockTrackers:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 810
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "network.lna.enabled"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 812
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "network.trr.mode"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 814
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "network.trr.uri"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 816
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "network.trr.default_provider_uri"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDefaultRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 818
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "network.trr.excluded-domains"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 820
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "network.http.largeKeepaliveFactor"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 822
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v7, 0x2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "dom.ipc.processCount"

    invoke-direct {v1, p0, v8, v7}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProcessCount:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 823
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 824
    const-string v7, "extensions.webapi.enabled"

    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 825
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "extensions.webextensions.remote"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 827
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "extensions.webextensions.crash.timeframe"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 829
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "extensions.webextensions.crash.threshold"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 831
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 832
    const-string v7, "privacy.globalprivacycontrol.enabled"

    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 833
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 834
    const-string v7, "privacy.globalprivacycontrol.pbmode.enabled"

    invoke-direct {v1, p0, v7, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 835
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "privacy.fingerprintingProtection"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 837
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "privacy.fingerprintingProtection.pbmode"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 839
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v7, "privacy.fingerprintingProtection.overrides"

    invoke-direct {v1, p0, v7}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 841
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 842
    const-string v7, "javascript.options.use_fdlibm_for_sin_cos_tan"

    invoke-direct {v1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 843
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 844
    const-string v7, "toolkit.telemetry.user_characteristics_ping.current_version"

    invoke-direct {v1, p0, v7, v5}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 845
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v5, "privacy.baselineFingerprintingProtection"

    invoke-direct {v1, p0, v5}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 847
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v5, "privacy.baselineFingerprintingProtection.overrides"

    invoke-direct {v1, p0, v5}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 849
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 850
    const-string v5, "network.fetchpriority.enabled"

    invoke-direct {v1, p0, v5, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 851
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 852
    const-string v5, "javascript.options.mem.gc_parallel_marking"

    invoke-direct {v1, p0, v5, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 853
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 854
    const-string v5, "network.cookie.cookieBehavior.optInPartitioning"

    invoke-direct {v1, p0, v5, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 855
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 856
    const-string v5, "network.cookie.cookieBehavior.optInPartitioning.pbmode"

    invoke-direct {v1, p0, v5, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 857
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v5, "security.pki.certificate_transparency.mode"

    invoke-direct {v1, p0, v5}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 859
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v5, "security.tls.enable_kyber"

    invoke-direct {v1, p0, v5}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeTLSEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 861
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v5, "network.http.http3.enable_kyber"

    invoke-direct {v1, p0, v5}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeHttp3Enabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 863
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 864
    const-string v5, "network.android_doh.autoselect_enabled"

    invoke-direct {v1, p0, v5, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDohAutoselectEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 865
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 866
    const-string v5, "docshell.shistory.sameDocumentNavigationOverridesLoadType"

    invoke-direct {v1, p0, v5, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadType:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 867
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v3, "docshell.shistory.sameDocumentNavigationOverridesLoadType.forceDisable"

    const-string v5, ""

    invoke-direct {v1, p0, v3, v5}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadTypeForceDisable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 870
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v3, "network.security.ports.banned"

    invoke-direct {v1, p0, v3, v5}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBannedPorts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 872
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v3, "browser.crashReports.requestedNeverShowAgain"

    invoke-direct {v1, p0, v3}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteSettingCrashPullNeverShowAgain:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 874
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v3, "security.pki.crlite_channel"

    invoke-direct {v1, p0, v3}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrliteChannel:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 877
    const/4 v1, -0x1

    iput v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    .line 882
    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 883
    iput-boolean v4, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 884
    iput-boolean v4, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 885
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 915
    if-nez p1, :cond_0

    .line 916
    new-array p1, v4, [Ljava/lang/String;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 917
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 918
    new-instance p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-direct {p1, p0, v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 919
    return-void

    .line 922
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->updateSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    .line 923
    return-void
.end method

.method private commitLocales()V
    .locals 4

    .line 1535
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1536
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    const-string v2, "requestedLocales"

    if-eqz v1, :cond_0

    .line 1538
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 1539
    invoke-static {v1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lorg/mozilla/geckoview/GeckoRuntimeSettings$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$$ExternalSyntheticLambda0;-><init>()V

    .line 1540
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lorg/mozilla/geckoview/GeckoRuntimeSettings$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$$ExternalSyntheticLambda1;-><init>()V

    .line 1541
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lorg/mozilla/geckoview/GeckoRuntimeSettings$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$$ExternalSyntheticLambda2;-><init>()V

    .line 1542
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 1543
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1544
    goto :goto_0

    .line 1545
    :cond_0
    const/4 v1, 0x0

    move-object v3, v1

    check-cast v3, [Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1548
    :goto_0
    const-string v1, "acceptLanguages"

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->computeAcceptLanguages()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1549
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    const-string v2, "GeckoView:SetLocale"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1550
    return-void
.end method

.method private computeAcceptLanguages()Ljava/lang/String;
    .locals 7

    .line 1553
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1556
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1557
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    array-length v3, v1

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v1, v4

    .line 1559
    nop

    .line 1560
    invoke-static {v5}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v5

    invoke-static {v5}, Lorg/mozilla/gecko/util/LocaleUtils;->getLanguageRegionLocale(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 1561
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1557
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1565
    :cond_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getSystemLocalesForAcceptLanguage()[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    :goto_1
    if-ge v2, v3, :cond_2

    aget-object v4, v1, v2

    .line 1566
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 1567
    invoke-virtual {v0, v5}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 1568
    invoke-virtual {v0, v5, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1565
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1572
    :cond_2
    const-string v1, ","

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getSystemLocalesForAcceptLanguage()[Ljava/lang/String;
    .locals 4

    .line 1576
    invoke-static {}, Landroid/os/LocaleList;->getDefault()Landroid/os/LocaleList;

    move-result-object v0

    .line 1577
    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 1578
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 1580
    invoke-virtual {v0, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/gecko/util/LocaleUtils;->getLanguageRegionLocale(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 1578
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1582
    :cond_0
    return-object v1
.end method

.method static synthetic lambda$commitLocales$0(I)[Ljava/lang/String;
    .locals 0

    .line 1542
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method private sanitizeFontSizeFactor(F)F
    .locals 1

    .line 1705
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    .line 1709
    const-string p1, "GeckoRuntimeSettings"

    const-string v0, "fontSizeFactor cannot be < 0"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1710
    const/high16 p1, 0x3f800000    # 1.0f

    return p1

    .line 1714
    :cond_0
    return p1
.end method

.method private sanitizeLargeKeepaliveFactor(I)I
    .locals 2

    .line 2372
    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const/16 v1, 0xa

    if-le p1, v1, :cond_0

    goto :goto_0

    .line 2382
    :cond_0
    return p1

    .line 2377
    :cond_1
    :goto_0
    const-string p1, "GeckoRuntimeSettings"

    const-string v1, "largeKeepaliveFactor must be between 1 to 10 inclusive"

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2378
    return v0
.end method

.method private updateSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V
    .locals 2

    .line 926
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 928
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getArguments()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 929
    new-instance v0, Landroid/os/Bundle;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 930
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 932
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 933
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 934
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 935
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 936
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 937
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 938
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 939
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 940
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 941
    iget v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 942
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    .line 943
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 944
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    .line 945
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProguardUuid:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProguardUuid:Ljava/lang/String;

    .line 946
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    .line 947
    return-void
.end method


# virtual methods
.method attachTo(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0

    .line 899
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 900
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->commit()V

    .line 901
    return-void
.end method

.method commit()V
    .locals 0

    .line 950
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->commitLocales()V

    .line 951
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->commitResetPrefs()V

    .line 952
    return-void
.end method

.method public getAboutConfigEnabled()Z
    .locals 1

    .line 1916
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getAllowInsecureConnections()I
    .locals 2

    .line 2259
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 2260
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 2261
    if-eqz v0, :cond_0

    .line 2262
    const/4 v0, 0x2

    return v0

    .line 2263
    :cond_0
    if-eqz v1, :cond_1

    .line 2264
    const/4 v0, 0x1

    return v0

    .line 2266
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public getAppZygoteProcessEnabled()Z
    .locals 1

    .line 2619
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    return v0
.end method

.method public getArguments()[Ljava/lang/String;
    .locals 1

    .line 960
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    return-object v0
.end method

.method public getAutomaticFontSizeAdjustment()Z
    .locals 1

    .line 1652
    invoke-static {}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getEnabled()Z

    move-result v0

    return v0
.end method

.method public getBannedPorts()Ljava/lang/String;
    .locals 1

    .line 2524
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBannedPorts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getBaselineFingerprintingProtection()Ljava/lang/Boolean;
    .locals 1

    .line 1146
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getBaselineFingerprintingProtectionOverrides()Ljava/lang/String;
    .locals 1

    .line 1155
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getCertificateTransparencyMode()I
    .locals 2

    .line 1315
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1316
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 1317
    if-eqz v1, :cond_0

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getConfigFilePath()Ljava/lang/String;
    .locals 1

    .line 981
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public getConsoleOutputEnabled()Z
    .locals 1

    .line 1626
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getContentBlocking()Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 758
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    return-object v0
.end method

.method public getCookieBehaviorOptInPartitioning()Z
    .locals 1

    .line 1200
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getCookieBehaviorOptInPartitioningPBM()Z
    .locals 1

    .line 1209
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getCrashHandler()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation

    .line 1461
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    return-object v0
.end method

.method public getCreditCardSecurityCodeEnabled()Z
    .locals 2

    .line 2065
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCreditCardSecurityCodeSupported:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public getCrliteChannel()Ljava/lang/String;
    .locals 1

    .line 2545
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrliteChannel:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getDefaultRecursiveResolverUri()Ljava/lang/String;
    .locals 1

    .line 2424
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDefaultRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayDensityOverride()Ljava/lang/Float;
    .locals 2

    .line 1437
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 1438
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    .line 1440
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDisplayDpiOverride()Ljava/lang/Integer;
    .locals 1

    .line 1449
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    if-lez v0, :cond_0

    .line 1450
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 1452
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDohAutoselectEnabled()Z
    .locals 1

    .line 1857
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDohAutoselectEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getDoubleTapZoomingEnabled()Z
    .locals 1

    .line 1866
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getEnterpriseRootsEnabled()Z
    .locals 1

    .line 1699
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;
    .locals 1

    .line 1907
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    return-object v0
.end method

.method public getExtensionsProcessCrashThreshold()Ljava/lang/Integer;
    .locals 1

    .line 1238
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public getExtensionsProcessCrashTimeframe()Ljava/lang/Long;
    .locals 1

    .line 1248
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method

.method public getExtensionsProcessEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 1218
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getExtensionsWebAPIEnabled()Z
    .locals 1

    .line 1502
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getExtras()Landroid/os/Bundle;
    .locals 1

    .line 969
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    return-object v0
.end method

.method public getFdlibmMathEnabled()Z
    .locals 1

    .line 1111
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getFetchPriorityEnabled()Z
    .locals 1

    .line 1293
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getFingerprintingProtection()Ljava/lang/Boolean;
    .locals 1

    .line 1084
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getFingerprintingProtectionOverrides()Ljava/lang/String;
    .locals 1

    .line 1102
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getFingerprintingProtectionPrivateBrowsing()Ljava/lang/Boolean;
    .locals 1

    .line 1093
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getFirefoxRelay()Ljava/lang/String;
    .locals 1

    .line 2114
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFirefoxRelay:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getFissionEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 2022
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getFontInflationEnabled()Z
    .locals 1

    .line 1770
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getFontSizeFactor()F
    .locals 1

    .line 1738
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    return v0
.end method

.method public getForceEnableAccessibility()Z
    .locals 1

    .line 1396
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    return v0
.end method

.method public getForceUserScalableEnabled()Z
    .locals 1

    .line 1991
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getGlMsaaLevel()I
    .locals 1

    .line 1886
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getGlobalPrivacyControl()Z
    .locals 1

    .line 1511
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getGlobalPrivacyControlPrivateMode()Z
    .locals 1

    .line 1520
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getInputAutoZoomEnabled()Z
    .locals 1

    .line 1817
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getIpProtectionAuthProvider()Ljava/lang/String;
    .locals 1

    .line 2154
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIpProtectionAuthProvider:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getIsolatedProcessEnabled()Z
    .locals 1

    .line 2610
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    return v0
.end method

.method public getJavaScriptEnabled()Z
    .locals 1

    .line 999
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getLargeKeepaliveFactor()I
    .locals 1

    .line 2344
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getLnaBlockTrackers()Ljava/lang/Boolean;
    .locals 1

    .line 2236
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlockTrackers:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getLnaBlocking()Ljava/lang/Boolean;
    .locals 1

    .line 2192
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlocking:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getLnaEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 2214
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getLocales()[Ljava/lang/String;
    .locals 1

    .line 1483
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    return-object v0
.end method

.method public getLoginAutofillEnabled()Z
    .locals 1

    .line 2012
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getLowMemoryDetection()Z
    .locals 1

    .line 1428
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    return v0
.end method

.method public getParallelMarkingEnabled()Z
    .locals 1

    .line 1338
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getPauseForDebuggerEnabled()Z
    .locals 1

    .line 1387
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    return v0
.end method

.method public getPostQuantumKeyExchangeEnabled()Z
    .locals 2

    .line 2502
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeTLSEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 2503
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeHttp3Enabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 2504
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getPreferredColorScheme()I
    .locals 1

    .line 1793
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    return v0
.end method

.method public getProguardUuid()Ljava/lang/String;
    .locals 1

    .line 990
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProguardUuid:Ljava/lang/String;

    return-object v0
.end method

.method public getRemoteDebuggingEnabled()Z
    .locals 1

    .line 1347
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 905
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    return-object v0
.end method

.method public getSameDocumentNavigationOverridesLoadType()Z
    .locals 1

    .line 2574
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadType:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getSameDocumentNavigationOverridesLoadTypeForceDisable()Ljava/lang/String;
    .locals 1

    .line 2601
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadTypeForceDisable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getScreenSizeOverride()Landroid/graphics/Rect;
    .locals 4

    .line 1471
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    if-lez v0, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    if-lez v0, :cond_0

    .line 1472
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    iget v2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0

    .line 1474
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTranslationsOfferPopup()Z
    .locals 1

    .line 2043
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getTrustedRecursiveResolverExcludedDomains()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2444
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2445
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2446
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 2448
    :cond_0
    const-string v1, "[\\s,]+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getTrustedRecursiveResolverUri()Ljava/lang/String;
    .locals 1

    .line 2404
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getTrustedRecusiveResolverMode()I
    .locals 1

    .line 2323
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2324
    packed-switch v0, :pswitch_data_0

    .line 2333
    :pswitch_0
    const/4 v0, 0x0

    return v0

    .line 2330
    :pswitch_1
    const/4 v0, 0x5

    return v0

    .line 2328
    :pswitch_2
    const/4 v0, 0x3

    return v0

    .line 2326
    :pswitch_3
    const/4 v0, 0x2

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public getUseMaxScreenDepth()Z
    .locals 1

    .line 1419
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    return v0
.end method

.method public getUserCharacteristicPingCurrentVersion()I
    .locals 1

    .line 2470
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getWebContentIsolationStrategy()Ljava/lang/Integer;
    .locals 1

    .line 1967
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public getWebFontsEnabled()Z
    .locals 1

    .line 1367
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getWebManifestEnabled()Z
    .locals 1

    .line 1602
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 2

    .line 2646
    invoke-super {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->readFromParcel(Landroid/os/Parcel;)V

    .line 2648
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 2649
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    invoke-virtual {v0, p1}, Landroid/os/Bundle;->readFromParcel(Landroid/os/Parcel;)V

    .line 2650
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 2651
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 2652
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 2653
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 2654
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 2655
    invoke-static {p1}, Lorg/mozilla/geckoview/ParcelableUtils;->readBoolean(Landroid/os/Parcel;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 2656
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 2657
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 2658
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 2659
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 2661
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 2662
    if-eqz v0, :cond_0

    .line 2664
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Landroid/app/Service;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2666
    goto :goto_0

    .line 2665
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 2669
    :cond_0
    :goto_0
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 2670
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    .line 2671
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProguardUuid:Ljava/lang/String;

    .line 2672
    return-void
.end method

.method public setAboutConfigEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1928
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1929
    return-object p0
.end method

.method public setAllowInsecureConnections(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 2

    .line 2276
    const/4 v0, 0x1

    .line 2283
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 2276
    const/4 v1, 0x0

    .line 2278
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 2276
    packed-switch p1, :pswitch_data_0

    .line 2290
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid setting for setAllowInsecureConnections"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2286
    :pswitch_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2287
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2288
    goto :goto_0

    .line 2282
    :pswitch_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2283
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2284
    goto :goto_0

    .line 2278
    :pswitch_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnly:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2279
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mHttpsOnlyPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2280
    nop

    .line 2292
    :goto_0
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setAutomaticFontSizeAdjustment(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1641
    invoke-static {}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->setEnabled(Z)V

    .line 1642
    return-object p0
.end method

.method public setBannedPorts(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2514
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBannedPorts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2515
    return-object p0
.end method

.method public setBaselineFingerprintingProtection(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1121
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 1122
    return-object p0
.end method

.method public setBaselineFingerprintingProtectionOverrides(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1136
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mBaselineFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 1137
    return-object p0
.end method

.method public setCertificateTransparencyMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1305
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCertificateTransparencyMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 1306
    return-object p0
.end method

.method public setConsoleOutputEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1616
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1617
    return-object p0
.end method

.method public setCookieBehaviorOptInPartitioning(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1165
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioning:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1166
    return-object p0
.end method

.method public setCookieBehaviorOptInPartitioningPBM(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1177
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCookieBehaviorOptInPartitioningPBM:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1178
    return-object p0
.end method

.method public setCreditCardSecurityCodeEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2077
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCreditCardSecurityCodeSupported:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    if-eqz p1, :cond_0

    const-string p1, "on"

    goto :goto_0

    :cond_0
    const-string p1, "off"

    :goto_0
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2078
    return-object p0
.end method

.method public setCrliteChannel(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2535
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrliteChannel:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2536
    return-object p0
.end method

.method public setDefaultRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2434
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDefaultRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2435
    return-object p0
.end method

.method public setDohAutoselectEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1847
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDohAutoselectEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1848
    return-object p0
.end method

.method public setDoubleTapZoomingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1876
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1877
    return-object p0
.end method

.method public setEnterpriseRootsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1689
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mEnterpriseRootsEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1690
    return-object p0
.end method

.method public setExtensionsProcessCrashThreshold(Ljava/lang/Integer;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1259
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 1260
    return-object p0
.end method

.method public setExtensionsProcessCrashTimeframe(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1272
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 1273
    return-object p0
.end method

.method public setExtensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1228
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 1229
    return-object p0
.end method

.method public setExtensionsWebAPIEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1530
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1531
    return-object p0
.end method

.method public setFdlibmMathEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1073
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFdlibmMathEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1074
    return-object p0
.end method

.method public setFetchPriorityEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1283
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFetchPriorityEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1284
    return-object p0
.end method

.method public setFingerprintingProtection(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1035
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtection:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 1036
    return-object p0
.end method

.method public setFingerprintingProtectionOverrides(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1062
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionOverrides:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 1063
    return-object p0
.end method

.method public setFingerprintingProtectionPrivateBrowsing(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1047
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFingerprintingProtectionPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 1048
    return-object p0
.end method

.method public setFirefoxRelay(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2129
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFirefoxRelay:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2130
    return-object p0
.end method

.method public setFontInflationEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1759
    if-eqz p1, :cond_0

    const/high16 p1, 0x42f00000    # 120.0f

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontSizeFactor()F

    move-result v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1760
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1761
    return-object p0
.end method

.method public setFontSizeFactor(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1673
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getAutomaticFontSizeAdjustment()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1676
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontSizeFactorInternal(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object p1

    return-object p1

    .line 1674
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Not allowed when automatic font size adjustment is enabled"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method setFontSizeFactorInternal(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1719
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->sanitizeFontSizeFactor(F)F

    move-result p1

    .line 1720
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    .line 1721
    return-object p0

    .line 1723
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontSizeFactor:F

    .line 1724
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontInflationEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1725
    const/high16 v0, 0x42f00000    # 120.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 1726
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFontInflationMinTwips:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1728
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->onDeviceChanged()V

    .line 1729
    return-object p0
.end method

.method public setForceEnableAccessibility(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 0

    .line 1408
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    .line 1409
    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->setForceEnabled(Z)V

    .line 1410
    return-object p0
.end method

.method public setForceUserScalableEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2002
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2003
    return-object p0
.end method

.method public setGlMsaaLevel(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1896
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1897
    return-object p0
.end method

.method public setGlobalPrivacyControl(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1022
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1024
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlobalPrivacyControlEnabledPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1025
    return-object p0
.end method

.method public setInputAutoZoomEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1827
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1828
    return-object p0
.end method

.method public setIpProtectionAuthProvider(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2169
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIpProtectionAuthProvider:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2170
    return-object p0
.end method

.method public setJavaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1009
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1010
    return-object p0
.end method

.method public setLargeKeepaliveFactor(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2393
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->sanitizeLargeKeepaliveFactor(I)I

    move-result p1

    .line 2394
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLargeKeepalivefactor:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2395
    return-object p0
.end method

.method public setLnaBlockTrackers(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2225
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlockTrackers:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2226
    return-object p0
.end method

.method public setLnaBlocking(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2181
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaBlocking:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2182
    return-object p0
.end method

.method public setLnaEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2203
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLnaEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2204
    return-object p0
.end method

.method public setLocales([Ljava/lang/String;)V
    .locals 0

    .line 1492
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 1493
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->commitLocales()V

    .line 1494
    return-void
.end method

.method public setLoginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2054
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutofillLogins:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2055
    return-object p0
.end method

.method public setParallelMarkingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1328
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mParallelMarkingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1329
    return-object p0
.end method

.method public setPostQuantumKeyExchangeEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 2

    .line 2491
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeTLSEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2492
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPostQuantumKeyExchangeHttp3Enabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2493
    return-object p0
.end method

.method public setPreferredColorScheme(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1804
    iget v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    if-eq v0, p1, :cond_0

    .line 1805
    iput p1, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mPreferredColorScheme:I

    .line 1806
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->onDeviceChanged()V

    .line 1808
    :cond_0
    return-object p0
.end method

.method setProcessCount(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2551
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProcessCount:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2552
    return-object p0
.end method

.method public setRemoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1357
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1358
    return-object p0
.end method

.method public setRemoteSettingCrashPullNeverShowAgain(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1190
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteSettingCrashPullNeverShowAgain:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 1191
    return-object p0
.end method

.method public setSameDocumentNavigationOverridesLoadType(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2564
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadType:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2565
    return-object p0
.end method

.method public setSameDocumentNavigationOverridesLoadTypeForceDisable(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2588
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mSameDocumentNavigationOverridesLoadTypeForceDisable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2589
    return-object p0
.end method

.method public setTranslationsOfferPopup(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2033
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAutomaticallyOfferPopup:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2034
    return-object p0
.end method

.method public setTrustedRecursiveResolverExcludedDomains(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoRuntimeSettings;"
        }
    .end annotation

    .line 2460
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverExcludedDomains:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    const-string v1, ","

    invoke-static {v1, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2461
    return-object p0
.end method

.method public setTrustedRecursiveResolverMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2356
    packed-switch p1, :pswitch_data_0

    .line 2364
    :pswitch_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid setting for setTrustedRecursiveResolverMode"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2361
    :pswitch_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverMode:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2362
    nop

    .line 2366
    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public setTrustedRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2414
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mTrustedRecursiveResolverUri:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 2415
    return-object p0
.end method

.method public setUserCharacteristicPingCurrentVersion(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 2480
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUserCharacteristicPingCurrentVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 2481
    return-object p0
.end method

.method public setWebContentIsolationStrategy(Ljava/lang/Integer;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1981
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebContentIsolationStrategy:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 1982
    return-object p0
.end method

.method public setWebFontsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1377
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1378
    return-object p0
.end method

.method public setWebManifestEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1592
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1593
    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 2624
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/RuntimeSettings;->writeToParcel(Landroid/os/Parcel;I)V

    .line 2626
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 2627
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 2628
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceEnableAccessibility:Z

    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 2629
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 2630
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 2631
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 2632
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 2633
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    invoke-static {p1, p2}, Lorg/mozilla/geckoview/ParcelableUtils;->writeBoolean(Landroid/os/Parcel;Z)V

    .line 2634
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 2635
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2636
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2637
    iget p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2638
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2639
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 2640
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2641
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mProguardUuid:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2642
    return-void
.end method
