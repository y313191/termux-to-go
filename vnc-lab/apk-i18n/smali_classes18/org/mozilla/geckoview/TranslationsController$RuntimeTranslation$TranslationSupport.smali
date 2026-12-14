.class public Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TranslationSupport"
.end annotation


# instance fields
.field public final fromLanguages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/TranslationsController$Language;",
            ">;"
        }
    .end annotation
.end field

.field public final toLanguages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/TranslationsController$Language;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/TranslationsController$Language;",
            ">;",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/TranslationsController$Language;",
            ">;)V"
        }
    .end annotation

    .line 564
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 565
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;->fromLanguages:Ljava/util/List;

    .line 566
    iput-object p2, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;->toLanguages:Ljava/util/List;

    .line 567
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;
    .locals 7

    .line 587
    if-nez p0, :cond_0

    .line 588
    const/4 p0, 0x0

    return-object p0

    .line 590
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 591
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 593
    :try_start_0
    const-string v2, "sourceLanguages"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    .line 594
    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_2

    aget-object v6, v2, v5

    .line 595
    invoke-static {v6}, Lorg/mozilla/geckoview/TranslationsController$Language;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$Language;

    move-result-object v6

    .line 596
    if-eqz v6, :cond_1

    .line 597
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 594
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 601
    :cond_2
    const-string v2, "targetLanguages"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 602
    array-length v2, p0

    :goto_1
    if-ge v4, v2, :cond_4

    aget-object v3, p0, v4

    .line 603
    invoke-static {v3}, Lorg/mozilla/geckoview/TranslationsController$Language;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$Language;

    move-result-object v3

    .line 604
    if-eqz v3, :cond_3

    .line 605
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 602
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 612
    :cond_4
    goto :goto_2

    .line 608
    :catch_0
    move-exception p0

    .line 609
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "An issue occurred while deserializing translation support information: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "TranslationsController"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 614
    :goto_2
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;

    invoke-direct {p0, v0, v1}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 571
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TranslationSupport {fromLanguages="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;->fromLanguages:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", toLanguages="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$TranslationSupport;->toLanguages:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
