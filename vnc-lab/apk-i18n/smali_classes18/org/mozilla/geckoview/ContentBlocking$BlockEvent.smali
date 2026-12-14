.class public Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;
.super Ljava/lang/Object;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BlockEvent"
.end annotation


# instance fields
.field private final mAntiTrackingCat:I

.field private final mCookieBehaviorCat:I

.field private final mIsBlocking:Z

.field private final mSafeBrowsingCat:I

.field public final uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;IIIZ)V
    .locals 0

    .line 2052
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2053
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->uri:Ljava/lang/String;

    .line 2054
    iput p2, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mAntiTrackingCat:I

    .line 2055
    iput p3, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mSafeBrowsingCat:I

    .line 2056
    iput p4, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mCookieBehaviorCat:I

    .line 2057
    iput-boolean p5, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mIsBlocking:Z

    .line 2058
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;
    .locals 10

    .line 2091
    const-string v0, "uri"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2092
    const-string v0, "blockedList"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2093
    const-string v1, "loadedLists"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const-string v3, ","

    invoke-static {v3, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 2094
    const-string v3, "error"

    const-wide/16 v4, 0x0

    invoke-virtual {p0, v3, v4, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 2095
    const-string v3, "category"

    invoke-virtual {p0, v3, v4, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 2097
    if-eqz v0, :cond_0

    move-object v1, v0

    .line 2101
    :cond_0
    if-nez v0, :cond_2

    cmp-long p0, v6, v4

    if-nez p0, :cond_2

    .line 2102
    invoke-static {v8, v9}, Lorg/mozilla/geckoview/ContentBlocking;->isBlockingGeckoCbCat(J)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    .line 2104
    :goto_1
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;

    .line 2106
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->atListToAtCat(Ljava/lang/String;)I

    move-result v3

    .line 2107
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->cmListToAtCat(Ljava/lang/String;)I

    move-result v4

    or-int/2addr v3, v4

    .line 2108
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->fpListToAtCat(Ljava/lang/String;)I

    move-result v4

    or-int/2addr v3, v4

    .line 2109
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->stListToAtCat(Ljava/lang/String;)I

    move-result v4

    or-int/2addr v3, v4

    .line 2110
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->etbListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v3, v1

    .line 2111
    invoke-static {v6, v7}, Lorg/mozilla/geckoview/ContentBlocking;->errorToSbCat(J)I

    move-result v4

    .line 2112
    invoke-static {v8, v9}, Lorg/mozilla/geckoview/ContentBlocking;->geckoCatToCbCat(J)I

    move-result v5

    move-object v1, v0

    move v6, p0

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;-><init>(Ljava/lang/String;IIIZ)V

    .line 2104
    return-object v0
.end method


# virtual methods
.method public getAntiTrackingCategory()I
    .locals 1

    .line 2067
    iget v0, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mAntiTrackingCat:I

    return v0
.end method

.method public getCookieBehaviorCategory()I
    .locals 1

    .line 2087
    iget v0, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mCookieBehaviorCat:I

    return v0
.end method

.method public getSafeBrowsingCategory()I
    .locals 1

    .line 2077
    iget v0, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mSafeBrowsingCat:I

    return v0
.end method

.method public isBlocking()Z
    .locals 1

    .line 2123
    iget-boolean v0, p0, Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;->mIsBlocking:Z

    return v0
.end method
