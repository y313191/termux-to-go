.class public Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
.super Lorg/mozilla/geckoview/RuntimeSettings;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SafeBrowsingProvider"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
            ">;"
        }
    .end annotation
.end field

.field private static final ROOT:Ljava/lang/String; = "browser.safebrowsing.provider."


# instance fields
.field final mAdvisoryName:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mAdvisoryUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mDataSharingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mDataSharingUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mGetHashUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mLists:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mName:Ljava/lang/String;

.field final mReportMalwareMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mReportPhishingMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mReportUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mUpdateUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1790
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 1620
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    .line 1621
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V
    .locals 3

    .line 1625
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/RuntimeSettings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 1627
    if-eqz p1, :cond_0

    .line 1628
    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    goto :goto_0

    .line 1629
    :cond_0
    if-eqz p3, :cond_2

    .line 1630
    iget-object p1, p3, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    .line 1635
    :goto_0
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "browser.safebrowsing.provider."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ".pver"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    invoke-direct {p1, p0, p2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1636
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".lists"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mLists:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1637
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".updateURL"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mUpdateUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1638
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".gethashURL"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mGetHashUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1639
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".reportURL"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1640
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".reportPhishMistakeURL"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportPhishingMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1641
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".reportMalwareMistakeURL"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportMalwareMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1642
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".advisoryURL"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1643
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".advisoryName"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryName:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1644
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".dataSharingURL"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1645
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ".dataSharing.enabled"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {p1, p0, p2, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1646
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ".enabled"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 1648
    if-eqz p3, :cond_1

    .line 1649
    invoke-virtual {p0, p3}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 1651
    :cond_1
    return-void

    .line 1632
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Either name or source must be non-null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V
    .locals 1

    .line 1611
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    .line 1612
    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V
    .locals 1

    .line 1616
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1, p2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    .line 1617
    return-void
.end method

.method public static from(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 2

    .line 1438
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;-><init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder-IA;)V

    return-object v0
.end method

.method public static withName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 2

    .line 1421
    const-string v0, "mozilla"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1424
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder-IA;)V

    return-object v0

    .line 1422
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "The \'mozilla\' name is reserved for internal use."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getAdvisoryName()Ljava/lang/String;
    .locals 1

    .line 1750
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryName:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getAdvisoryUrl()Ljava/lang/String;
    .locals 1

    .line 1741
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getDataSharingEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 1770
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getDataSharingUrl()Ljava/lang/String;
    .locals 1

    .line 1760
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 1779
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getGetHashUrl()Ljava/lang/String;
    .locals 1

    .line 1703
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mGetHashUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getLists()[Ljava/lang/String;
    .locals 1

    .line 1677
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mLists:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 1659
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getReportMalwareMistakeUrl()Ljava/lang/String;
    .locals 1

    .line 1732
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportMalwareMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getReportPhishingMistakeUrl()Ljava/lang/String;
    .locals 1

    .line 1722
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportPhishingMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getReportUrl()Ljava/lang/String;
    .locals 1

    .line 1712
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getUpdateUrl()Ljava/lang/String;
    .locals 1

    .line 1690
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mUpdateUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .line 1668
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 1785
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 1786
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/RuntimeSettings;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1787
    return-void
.end method
