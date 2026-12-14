.class public Lorg/mozilla/geckoview/ContentBlocking;
.super Ljava/lang/Object;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsing;,
        Lorg/mozilla/geckoview/ContentBlocking$AntiTracking;,
        Lorg/mozilla/geckoview/ContentBlocking$CookieBehavior;,
        Lorg/mozilla/geckoview/ContentBlocking$BounceTrackingProtectionMode;,
        Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;,
        Lorg/mozilla/geckoview/ContentBlocking$CBCBounceTrackingProtectionMode;,
        Lorg/mozilla/geckoview/ContentBlocking$Delegate;,
        Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;,
        Lorg/mozilla/geckoview/ContentBlocking$EtpCategory;,
        Lorg/mozilla/geckoview/ContentBlocking$CBEtpCategory;,
        Lorg/mozilla/geckoview/ContentBlocking$EtpLevel;,
        Lorg/mozilla/geckoview/ContentBlocking$CBEtpLevel;,
        Lorg/mozilla/geckoview/ContentBlocking$CBCookieBehavior;,
        Lorg/mozilla/geckoview/ContentBlocking$CBSafeBrowsing;,
        Lorg/mozilla/geckoview/ContentBlocking$CBAntiTracking;,
        Lorg/mozilla/geckoview/ContentBlocking$Settings;
    }
.end annotation


# static fields
.field private static final AD:Ljava/lang/String; = "ads-track-digest256"

.field private static final ANALYTIC:Ljava/lang/String; = "analytics-track-digest256"

.field private static final CONTENT:Ljava/lang/String; = "content-track-digest256"

.field private static final CRYPTOMINING:Ljava/lang/String; = "base-cryptomining-track-digest256"

.field private static final EMAIL:Ljava/lang/String; = "base-email-track-digest256"

.field private static final FINGERPRINTING:Ljava/lang/String; = "base-fingerprinting-track-digest256"

.field public static final GOOGLE_LEGACY_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

.field public static final GOOGLE_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

.field public static final GOOGLE_SAFE_BROWSING_V5_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

.field private static final HARMFULADDON:Ljava/lang/String; = "harmful-addon-block-digest256"

.field private static final SOCIAL:Ljava/lang/String; = "social-track-digest256"

.field private static final STATE_COOKIES_BLOCKED_ALL:J = 0x40000000L

.field private static final STATE_COOKIES_BLOCKED_FOREIGN:J = 0x80L

.field private static final STATE_COOKIES_BLOCKED_SOCIALTRACKER:J = 0x1000000L

.field private static final STATE_COOKIES_BLOCKED_TRACKER:J = 0x20000000L

.field private static final STATE_COOKIES_LOADED:J = 0x8000L

.field private static final STATE_COOKIES_LOADED_SOCIALTRACKER:J = 0x80000L

.field private static final STATE_COOKIES_LOADED_TRACKER:J = 0x40000L

.field private static final STP:Ljava/lang/String; = "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

.field private static final TEST:Ljava/lang/String; = "moztest-track-simple"


# direct methods
.method static bridge synthetic -$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->listsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smmapToBounceTrackingProtectionMode(I)I
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->mapToBounceTrackingProtectionMode(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->prefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 14

    .line 28
    nop

    .line 29
    const-string v0, "google"

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->withName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 30
    const-string v1, "2.2"

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->version(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    const-string v5, "goog-malware-shavar"

    const-string v6, "goog-unwanted-shavar"

    const-string v1, "goog-badbinurl-shavar"

    const-string v2, "goog-downloadwhite-digest256"

    const-string v3, "goog-phish-shavar"

    const-string v4, "googpub-phish-shavar"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    .line 31
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 38
    const-string v1, "https://safebrowsing.google.com/safebrowsing/downloads?client=SAFEBROWSING_ID&appver=%MAJOR_VERSION%&pver=2.2&key=%GOOGLE_SAFEBROWSING_API_KEY%"

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 40
    const-string v1, "https://safebrowsing.google.com/safebrowsing/gethash?client=SAFEBROWSING_ID&appver=%MAJOR_VERSION%&pver=2.2"

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 42
    const-string v1, "https://safebrowsing.google.com/safebrowsing/diagnostic?site="

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 43
    const-string v2, "https://%LOCALE%.phish-error.mozilla.com/?url="

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 44
    const-string v3, "https://%LOCALE%.malware-error.mozilla.com/?url="

    invoke-virtual {v0, v3}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 45
    const-string v4, "https://developers.google.com/safe-browsing/v4/advisory"

    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 46
    const-string v5, "Google Safe Browsing"

    invoke-virtual {v0, v5}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 47
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_LEGACY_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 50
    nop

    .line 51
    const-string v0, "google4"

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->withName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 52
    const-string v6, "4"

    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->version(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    const-string v11, "goog-unwanted-proto"

    const-string v12, "goog-harmful-proto"

    const-string v6, "goog-badbinurl-proto"

    const-string v7, "goog-downloadwhite-proto"

    const-string v8, "goog-phish-proto"

    const-string v9, "googpub-phish-proto"

    const-string v10, "goog-malware-proto"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/String;

    move-result-object v6

    .line 53
    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 61
    const-string v6, "https://safebrowsing.googleapis.com/v4/threatListUpdates:fetch?$ct=application/x-protobuf&key=%GOOGLE_SAFEBROWSING_API_KEY%&$httpMethod=POST"

    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 63
    const-string v6, "https://safebrowsing.googleapis.com/v4/fullHashes:find?$ct=application/x-protobuf&key=%GOOGLE_SAFEBROWSING_API_KEY%&$httpMethod=POST"

    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 65
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 66
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 67
    invoke-virtual {v0, v3}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 68
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 69
    invoke-virtual {v0, v5}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 70
    const-string v6, "https://safebrowsing.googleapis.com/v4/threatHits?$ct=application/x-protobuf&key=%GOOGLE_SAFEBROWSING_API_KEY%&$httpMethod=POST"

    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->dataSharingUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 72
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->dataSharingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 73
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 76
    nop

    .line 77
    const-string v0, "google5"

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->withName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    const-string v12, "goog-harmful-proto"

    const-string v13, "goog-globalcache-proto"

    const-string v6, "goog-badbinurl-proto"

    const-string v7, "goog-downloadwhite-proto"

    const-string v8, "goog-phish-proto"

    const-string v9, "googpub-phish-proto"

    const-string v10, "goog-malware-proto"

    const-string v11, "goog-unwanted-proto"

    filled-new-array/range {v6 .. v13}, [Ljava/lang/String;

    move-result-object v6

    .line 78
    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 87
    const-string v6, "https://safebrowsing.googleapis.com/v5/hashLists:batchGet?key=%GOOGLE_SAFEBROWSING_API_KEY%"

    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 89
    const-string v6, "https://safebrowsing.googleapis.com/v5/hashes:search?key=%GOOGLE_SAFEBROWSING_API_KEY%"

    invoke-virtual {v0, v6}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 91
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 92
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 93
    invoke-virtual {v0, v3}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 94
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 95
    invoke-virtual {v0, v5}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 96
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->enabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_V5_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 76
    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static atListToAtCat(Ljava/lang/String;)I
    .locals 3

    .line 2277
    nop

    .line 2279
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2280
    return v0

    .line 2282
    :cond_0
    const-string v1, "moztest-track-simple"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 2283
    const/16 v0, 0x20

    .line 2285
    :cond_1
    const-string v1, "ads-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 2286
    or-int/lit8 v0, v0, 0x2

    .line 2288
    :cond_2
    const-string v1, "analytics-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3

    .line 2289
    or-int/lit8 v0, v0, 0x4

    .line 2291
    :cond_3
    const-string v1, "social-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_4

    .line 2292
    or-int/lit8 v0, v0, 0x8

    .line 2294
    :cond_4
    const-string v1, "content-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    if-eq p0, v2, :cond_5

    .line 2295
    or-int/lit8 v0, v0, 0x10

    .line 2297
    :cond_5
    return v0
.end method

.method static catToAtPref(I)Ljava/lang/String;
    .locals 3

    .line 2190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2192
    and-int/lit8 v1, p0, 0x20

    const/16 v2, 0x2c

    if-eqz v1, :cond_0

    .line 2193
    const-string v1, "moztest-track-simple"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2195
    :cond_0
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_1

    .line 2196
    const-string v1, "ads-track-digest256"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2198
    :cond_1
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_2

    .line 2199
    const-string v1, "analytics-track-digest256"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2201
    :cond_2
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_3

    .line 2202
    const-string v1, "social-track-digest256"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2204
    :cond_3
    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_4

    .line 2205
    const-string p0, "content-track-digest256"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2207
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_5

    .line 2208
    const-string p0, ""

    return-object p0

    .line 2211
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static catToCmListPref(I)Ljava/lang/String;
    .locals 1

    .line 2219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2221
    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_0

    .line 2222
    const-string p0, "base-cryptomining-track-digest256"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2224
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static catToCmPref(I)Z
    .locals 0

    .line 2215
    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToEtbPref(I)Z
    .locals 0

    .line 2256
    and-int/lit16 p0, p0, 0x200

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToFpListPref(I)Ljava/lang/String;
    .locals 1

    .line 2232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2234
    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_0

    .line 2235
    const-string p0, "base-fingerprinting-track-digest256"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2237
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static catToFpPref(I)Z
    .locals 0

    .line 2228
    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToPref(IILjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 2269
    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    .line 2270
    return-object p2

    .line 2272
    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method static catToSbHarmfulAddon(I)Z
    .locals 0

    .line 2186
    and-int/lit16 p0, p0, 0x4000

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToSbMalware(I)Z
    .locals 0

    .line 2178
    and-int/lit16 p0, p0, 0x1c00

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToSbPhishing(I)Z
    .locals 0

    .line 2182
    and-int/lit16 p0, p0, 0x2000

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToStPref(I)Z
    .locals 0

    .line 2252
    and-int/lit16 p0, p0, 0x100

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static cmListToAtCat(Ljava/lang/String;)I
    .locals 2

    .line 2301
    nop

    .line 2302
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2303
    return v0

    .line 2305
    :cond_0
    const-string v1, "base-cryptomining-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_1

    .line 2306
    const/16 v0, 0x40

    .line 2308
    :cond_1
    return v0
.end method

.method static errorToSbCat(J)I
    .locals 2

    .line 2335
    const-wide v0, 0x805d001fL

    cmp-long v0, p0, v0

    if-nez v0, :cond_0

    .line 2336
    const/16 p0, 0x2000

    return p0

    .line 2338
    :cond_0
    const-wide v0, 0x805d001eL

    cmp-long v0, p0, v0

    if-nez v0, :cond_1

    .line 2339
    const/16 p0, 0x400

    return p0

    .line 2341
    :cond_1
    const-wide/32 v0, -0x7fa2ffd2

    cmp-long v0, p0, v0

    if-nez v0, :cond_2

    .line 2342
    const/16 p0, 0x4000

    return p0

    .line 2344
    :cond_2
    const-wide v0, 0x805d0023L

    cmp-long v0, p0, v0

    if-nez v0, :cond_3

    .line 2345
    const/16 p0, 0x800

    return p0

    .line 2347
    :cond_3
    const-wide v0, 0x805d0026L

    cmp-long p0, p0, v0

    if-nez p0, :cond_4

    .line 2348
    const/16 p0, 0x1000

    return p0

    .line 2350
    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method static etbListToAtCat(Ljava/lang/String;)I
    .locals 2

    .line 2323
    nop

    .line 2324
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2325
    return v0

    .line 2327
    :cond_0
    const-string v1, "base-email-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_1

    .line 2328
    const/16 v0, 0x200

    .line 2330
    :cond_1
    return v0
.end method

.method static fpListToAtCat(Ljava/lang/String;)I
    .locals 2

    .line 2241
    nop

    .line 2242
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2243
    return v0

    .line 2245
    :cond_0
    const-string v1, "base-fingerprinting-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_1

    .line 2246
    const/16 v0, 0x80

    .line 2248
    :cond_1
    return v0
.end method

.method static geckoCatToCbCat(J)I
    .locals 6

    .line 2372
    const-wide/32 v0, 0x8000

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    .line 2375
    return v1

    .line 2377
    :cond_0
    const-wide/16 v4, 0x80

    and-long/2addr v4, p0

    cmp-long v0, v4, v2

    if-eqz v0, :cond_1

    .line 2378
    const/4 p0, 0x1

    return p0

    .line 2382
    :cond_1
    const-wide/32 v4, 0x210c0000

    and-long/2addr v4, p0

    cmp-long v0, v4, v2

    if-eqz v0, :cond_2

    .line 2388
    const/4 p0, 0x4

    return p0

    .line 2390
    :cond_2
    const-wide/32 v4, 0x40000000

    and-long/2addr p0, v4

    cmp-long p0, p0, v2

    if-eqz p0, :cond_3

    .line 2391
    return v1

    .line 2394
    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method static isBlockingGeckoCbCat(J)Z
    .locals 2

    .line 2363
    const-wide/32 v0, 0x61000080

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static varargs listsToPref([Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1808
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1810
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 1811
    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 1817
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1818
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1810
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1814
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "List name cannot contain \',\' character."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1822
    :cond_1
    array-length p0, p0

    if-lez p0, :cond_2

    .line 1823
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1826
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final mapToBounceTrackingProtectionMode(I)I
    .locals 0

    .line 2433
    packed-switch p0, :pswitch_data_0

    .line 2440
    const/4 p0, 0x0

    return p0

    .line 2438
    :pswitch_0
    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static prefToLists(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 1830
    if-eqz p0, :cond_0

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method static sbHarmfulAddonToSbCat(Z)I
    .locals 0

    .line 2174
    if-eqz p0, :cond_0

    const/16 p0, 0x4000

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static sbMalwareToSbCat(Z)I
    .locals 0

    .line 2164
    if-eqz p0, :cond_0

    .line 2165
    const/16 p0, 0x1c00

    goto :goto_0

    .line 2166
    :cond_0
    const/4 p0, 0x0

    .line 2164
    :goto_0
    return p0
.end method

.method static sbPhishingToSbCat(Z)I
    .locals 0

    .line 2170
    if-eqz p0, :cond_0

    const/16 p0, 0x2000

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static stListToAtCat(Ljava/lang/String;)I
    .locals 2

    .line 2312
    nop

    .line 2313
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2314
    return v0

    .line 2316
    :cond_0
    const-string v1, "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_1

    .line 2317
    const/16 v0, 0x100

    .line 2319
    :cond_1
    return v0
.end method
