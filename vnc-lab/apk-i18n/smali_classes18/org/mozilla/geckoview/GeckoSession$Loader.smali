.class public Lorg/mozilla/geckoview/GeckoSession$Loader;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Loader"
.end annotation


# instance fields
.field private mAppLinkLaunchType:I

.field private mHeaderFilter:I

.field private mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

.field private mIsDataUri:Z

.field private mLoadFlags:I

.field private mOriginalInput:Ljava/lang/String;

.field private mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mReferrerUri:Ljava/lang/String;

.field private mTextDirectiveUserActivation:Z

.field private mUri:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAppLinkLaunchType(Lorg/mozilla/geckoview/GeckoSession$Loader;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mAppLinkLaunchType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHeaderFilter(Lorg/mozilla/geckoview/GeckoSession$Loader;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHeaders(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsDataUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLoadFlags(Lorg/mozilla/geckoview/GeckoSession$Loader;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmOriginalInput(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mOriginalInput:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReferrerSession(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReferrerUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTextDirectiveUserActivation(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mTextDirectiveUserActivation:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 2

    .line 2210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2216
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    .line 2218
    const/4 v1, 0x1

    iput v1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    .line 2221
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mAppLinkLaunchType:I

    .line 2210
    return-void
.end method

.method private static createDataUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 2232
    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "data:%s,%s"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static createDataUri([BLjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2225
    nop

    .line 2227
    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    const/4 v0, 0x2

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 2225
    const-string p1, "data:%s;base64,%s"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 2245
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public additionalHeaders(Ljava/util/Map;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoSession$Loader;"
        }
    .end annotation

    .line 2372
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2373
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 2374
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 2376
    goto :goto_0

    .line 2378
    :cond_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2379
    goto :goto_0

    .line 2380
    :cond_1
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2381
    return-object p0
.end method

.method public appLinkLaunchType(I)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2446
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mAppLinkLaunchType:I

    .line 2447
    return-object p0
.end method

.method public data(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2316
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->createDataUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    .line 2317
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    .line 2318
    return-object p0
.end method

.method public data([BLjava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2301
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->createDataUri([BLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    .line 2302
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    .line 2303
    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 2250
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2251
    return v1

    .line 2254
    :cond_0
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$Loader;

    .line 2255
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2256
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    .line 2257
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2258
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    .line 2259
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    .line 2260
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-boolean v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    .line 2261
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mTextDirectiveUserActivation:Z

    .line 2262
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-boolean p1, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mTextDirectiveUserActivation:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 2255
    :goto_0
    return v1
.end method

.method public flags(I)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2406
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    .line 2407
    return-object p0
.end method

.method public hashCode()I
    .locals 7

    .line 2238
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

    iget v4, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    .line 2240
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-boolean v5, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget v6, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 2238
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public headerFilter(I)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2393
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    .line 2394
    return-object p0
.end method

.method public originalInput(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2419
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mOriginalInput:Ljava/lang/String;

    .line 2420
    return-object p0
.end method

.method public referrer(Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2341
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    .line 2342
    return-object p0
.end method

.method public referrer(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2353
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    .line 2354
    return-object p0
.end method

.method public referrer(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2329
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2330
    return-object p0
.end method

.method public textDirectiveUserActivation(Z)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2432
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mTextDirectiveUserActivation:Z

    .line 2433
    return-object p0
.end method

.method public uri(Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2286
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    .line 2287
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    .line 2288
    return-object p0
.end method

.method public uri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 2273
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    .line 2274
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    .line 2275
    return-object p0
.end method
