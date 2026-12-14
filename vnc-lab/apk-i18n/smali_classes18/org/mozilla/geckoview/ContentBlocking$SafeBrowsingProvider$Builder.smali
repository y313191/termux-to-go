.class public Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
.super Ljava/lang/Object;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field final mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 1446
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1447
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 1448
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V
    .locals 1

    .line 1450
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1451
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 1452
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;-><init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    return-void
.end method


# virtual methods
.method public advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1562
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryName:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1563
    return-object p0
.end method

.method public advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1551
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1552
    return-object p0
.end method

.method public build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
    .locals 2

    .line 1606
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    return-object v0
.end method

.method public dataSharingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1585
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1586
    return-object p0
.end method

.method public dataSharingUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1573
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1574
    return-object p0
.end method

.method public enabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1596
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1597
    return-object p0
.end method

.method public getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1503
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mGetHashUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1504
    return-object p0
.end method

.method public varargs lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1473
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mLists:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1474
    return-object p0
.end method

.method public reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1540
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportMalwareMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1541
    return-object p0
.end method

.method public reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1527
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportPhishingMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1528
    return-object p0
.end method

.method public reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1514
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1515
    return-object p0
.end method

.method public updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1488
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mUpdateUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1489
    return-object p0
.end method

.method public version(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1461
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1462
    return-object p0
.end method
