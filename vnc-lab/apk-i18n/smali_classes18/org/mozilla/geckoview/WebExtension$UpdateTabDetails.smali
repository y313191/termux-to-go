.class public Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UpdateTabDetails"
.end annotation


# instance fields
.field public final active:Ljava/lang/Boolean;

.field public final autoDiscardable:Ljava/lang/Boolean;

.field public final highlighted:Ljava/lang/Boolean;

.field public final muted:Ljava/lang/Boolean;

.field public final pinned:Ljava/lang/Boolean;

.field public final url:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 700
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 701
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->active:Ljava/lang/Boolean;

    .line 702
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->autoDiscardable:Ljava/lang/Boolean;

    .line 703
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->highlighted:Ljava/lang/Boolean;

    .line 704
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->muted:Ljava/lang/Boolean;

    .line 705
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->pinned:Ljava/lang/Boolean;

    .line 706
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->url:Ljava/lang/String;

    .line 707
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 709
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 710
    const-string v0, "active"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->active:Ljava/lang/Boolean;

    .line 711
    const-string v0, "autoDiscardable"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->autoDiscardable:Ljava/lang/Boolean;

    .line 712
    const-string v0, "highlighted"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->highlighted:Ljava/lang/Boolean;

    .line 713
    const-string v0, "muted"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->muted:Ljava/lang/Boolean;

    .line 714
    const-string v0, "pinned"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->pinned:Ljava/lang/Boolean;

    .line 715
    const-string v0, "url"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->url:Ljava/lang/String;

    .line 716
    return-void
.end method
