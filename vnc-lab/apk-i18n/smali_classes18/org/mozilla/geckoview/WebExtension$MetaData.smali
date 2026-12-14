.class public Lorg/mozilla/geckoview/WebExtension$MetaData;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MetaData"
.end annotation


# instance fields
.field public final allowedInPrivateBrowsing:Z

.field public final amoListingUrl:Ljava/lang/String;

.field public final averageRating:D

.field public final baseUrl:Ljava/lang/String;

.field public final blocklistState:I

.field public final creatorName:Ljava/lang/String;

.field public final creatorUrl:Ljava/lang/String;

.field public final description:Ljava/lang/String;

.field public final disabledFlags:I

.field public final downloadUrl:Ljava/lang/String;

.field public final enabled:Z

.field public final fullDescription:Ljava/lang/String;

.field public final grantedOptionalDataCollectionPermissions:[Ljava/lang/String;

.field public final grantedOptionalOrigins:[Ljava/lang/String;

.field public final grantedOptionalPermissions:[Ljava/lang/String;

.field public final homepageUrl:Ljava/lang/String;

.field public final icon:Lorg/mozilla/geckoview/Image;

.field public final incognito:Ljava/lang/String;

.field public final isRecommended:Z

.field public final name:Ljava/lang/String;

.field public final openOptionsPageInTab:Z

.field public final optionalDataCollectionPermissions:[Ljava/lang/String;

.field public final optionalOrigins:[Ljava/lang/String;

.field public final optionalPermissions:[Ljava/lang/String;

.field public final optionsPageUrl:Ljava/lang/String;

.field public final requiredDataCollectionPermissions:[Ljava/lang/String;

.field public final requiredOrigins:[Ljava/lang/String;

.field public final requiredPermissions:[Ljava/lang/String;

.field public final reviewCount:I

.field public final reviewUrl:Ljava/lang/String;

.field public final signedState:I

.field public final temporary:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/WebExtension;

.field public final updateDate:Ljava/lang/String;

.field public final version:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2199
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->this$0:Lorg/mozilla/geckoview/WebExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2200
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->icon:Lorg/mozilla/geckoview/Image;

    .line 2201
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredPermissions:[Ljava/lang/String;

    .line 2202
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredOrigins:[Ljava/lang/String;

    .line 2203
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredDataCollectionPermissions:[Ljava/lang/String;

    .line 2204
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalPermissions:[Ljava/lang/String;

    .line 2205
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalOrigins:[Ljava/lang/String;

    .line 2206
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalDataCollectionPermissions:[Ljava/lang/String;

    .line 2207
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalPermissions:[Ljava/lang/String;

    .line 2208
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalOrigins:[Ljava/lang/String;

    .line 2209
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalDataCollectionPermissions:[Ljava/lang/String;

    .line 2210
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->name:Ljava/lang/String;

    .line 2211
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->description:Ljava/lang/String;

    .line 2212
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->version:Ljava/lang/String;

    .line 2213
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorName:Ljava/lang/String;

    .line 2214
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorUrl:Ljava/lang/String;

    .line 2215
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->homepageUrl:Ljava/lang/String;

    .line 2216
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionsPageUrl:Ljava/lang/String;

    .line 2217
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->openOptionsPageInTab:Z

    .line 2218
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->isRecommended:Z

    .line 2219
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->blocklistState:I

    .line 2220
    const/4 v1, -0x1

    iput v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->signedState:I

    .line 2221
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->disabledFlags:I

    .line 2222
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    .line 2223
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->temporary:Z

    .line 2224
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->baseUrl:Ljava/lang/String;

    .line 2225
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->allowedInPrivateBrowsing:Z

    .line 2226
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->fullDescription:Ljava/lang/String;

    .line 2227
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->averageRating:D

    .line 2228
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewCount:I

    .line 2229
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewUrl:Ljava/lang/String;

    .line 2230
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->updateDate:Ljava/lang/String;

    .line 2231
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->downloadUrl:Ljava/lang/String;

    .line 2232
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->amoListingUrl:Ljava/lang/String;

    .line 2233
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->incognito:Ljava/lang/String;

    .line 2234
    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 2236
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->this$0:Lorg/mozilla/geckoview/WebExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2237
    const-string p1, "requiredPermissions"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredPermissions:[Ljava/lang/String;

    .line 2238
    const-string p1, "requiredOrigins"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredOrigins:[Ljava/lang/String;

    .line 2239
    nop

    .line 2240
    const-string p1, "requiredDataCollectionPermissions"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->requiredDataCollectionPermissions:[Ljava/lang/String;

    .line 2241
    const-string p1, "optionalPermissions"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalPermissions:[Ljava/lang/String;

    .line 2242
    const-string p1, "optionalOrigins"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalOrigins:[Ljava/lang/String;

    .line 2243
    nop

    .line 2244
    const-string p1, "optionalDataCollectionPermissions"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionalDataCollectionPermissions:[Ljava/lang/String;

    .line 2245
    const-string p1, "grantedOptionalPermissions"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalPermissions:[Ljava/lang/String;

    .line 2246
    const-string p1, "grantedOptionalOrigins"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalOrigins:[Ljava/lang/String;

    .line 2247
    nop

    .line 2248
    const-string p1, "grantedOptionalDataCollectionPermissions"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->grantedOptionalDataCollectionPermissions:[Ljava/lang/String;

    .line 2249
    const-string p1, "description"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->description:Ljava/lang/String;

    .line 2250
    const-string p1, "version"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->version:Ljava/lang/String;

    .line 2251
    const-string p1, "creatorName"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorName:Ljava/lang/String;

    .line 2252
    const-string p1, "creatorURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->creatorUrl:Ljava/lang/String;

    .line 2253
    const-string p1, "homepageURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->homepageUrl:Ljava/lang/String;

    .line 2254
    const-string p1, "name"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->name:Ljava/lang/String;

    .line 2255
    const-string p1, "optionsPageURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->optionsPageUrl:Ljava/lang/String;

    .line 2256
    const-string p1, "openOptionsPageInTab"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->openOptionsPageInTab:Z

    .line 2257
    const-string p1, "isRecommended"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->isRecommended:Z

    .line 2258
    const-string p1, "blocklistState"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->blocklistState:I

    .line 2259
    const-string p1, "enabled"

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->enabled:Z

    .line 2260
    const-string p1, "temporary"

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->temporary:Z

    .line 2261
    const-string p1, "baseURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->baseUrl:Ljava/lang/String;

    .line 2262
    const-string p1, "privateBrowsingAllowed"

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->allowedInPrivateBrowsing:Z

    .line 2263
    const-string p1, "fullDescription"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->fullDescription:Ljava/lang/String;

    .line 2264
    const-string p1, "averageRating"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->averageRating:D

    .line 2265
    const-string p1, "reviewCount"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewCount:I

    .line 2266
    const-string p1, "reviewURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->reviewUrl:Ljava/lang/String;

    .line 2267
    const-string p1, "updateDate"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->updateDate:Ljava/lang/String;

    .line 2268
    const-string p1, "downloadUrl"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->downloadUrl:Ljava/lang/String;

    .line 2269
    const-string p1, "amoListingURL"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->amoListingUrl:Ljava/lang/String;

    .line 2270
    const-string p1, "incognito"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->incognito:Ljava/lang/String;

    .line 2272
    const-string p1, "signedState"

    const/4 v1, -0x1

    invoke-virtual {p2, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 2273
    const/4 v2, 0x4

    const-string v3, "WebExtension"

    if-gt p1, v2, :cond_0

    .line 2274
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->signedState:I

    goto :goto_0

    .line 2276
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unrecognized signed state: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2277
    iput v1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->signedState:I

    .line 2280
    :goto_0
    nop

    .line 2281
    const-string p1, "disabledFlags"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 2283
    array-length v1, p1

    move v2, v0

    :goto_1
    if-ge v0, v1, :cond_7

    aget-object v4, p1, v0

    .line 2284
    const-string v5, "userDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 2285
    or-int/lit8 v2, v2, 0x2

    goto :goto_2

    .line 2286
    :cond_1
    const-string v5, "blocklistDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 2287
    or-int/lit8 v2, v2, 0x4

    goto :goto_2

    .line 2288
    :cond_2
    const-string v5, "softBlocklistDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 2289
    or-int/lit8 v2, v2, 0x40

    goto :goto_2

    .line 2290
    :cond_3
    const-string v5, "appDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 2291
    or-int/lit8 v2, v2, 0x8

    goto :goto_2

    .line 2292
    :cond_4
    const-string v5, "signatureDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 2293
    or-int/lit8 v2, v2, 0x10

    goto :goto_2

    .line 2294
    :cond_5
    const-string v5, "appVersionDisabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 2295
    or-int/lit8 v2, v2, 0x20

    goto :goto_2

    .line 2297
    :cond_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unrecognized disabledFlag state: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2283
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2300
    :cond_7
    iput v2, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->disabledFlags:I

    .line 2302
    const-string p1, "icons"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2303
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/Image;->fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Image;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->icon:Lorg/mozilla/geckoview/Image;

    goto :goto_3

    .line 2305
    :cond_8
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MetaData;->icon:Lorg/mozilla/geckoview/Image;

    .line 2307
    :goto_3
    return-void
.end method
