.class public Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LanguageModel"
.end annotation


# instance fields
.field public final isDownloaded:Ljava/lang/Boolean;

.field public final language:Lorg/mozilla/geckoview/TranslationsController$Language;

.field public final size:J


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/TranslationsController$Language;Ljava/lang/Boolean;J)V
    .locals 0

    .line 637
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 638
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;->language:Lorg/mozilla/geckoview/TranslationsController$Language;

    .line 639
    iput-object p2, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;->isDownloaded:Ljava/lang/Boolean;

    .line 640
    iput-wide p3, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;->size:J

    .line 641
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;
    .locals 5

    .line 663
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 664
    return-object v0

    .line 667
    :cond_0
    :try_start_0
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$Language;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$Language;

    move-result-object v1

    .line 668
    const-string v2, "isDownloaded"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    .line 669
    const-string v3, "size"

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 670
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {p0, v1, v2, v3, v4}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;-><init>(Lorg/mozilla/geckoview/TranslationsController$Language;Ljava/lang/Boolean;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 671
    :catch_0
    move-exception p0

    .line 672
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not deserialize LanguageModel object: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "TranslationsController"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 645
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LanguageModel {language="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;->language:Lorg/mozilla/geckoview/TranslationsController$Language;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isDownloaded="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;->isDownloaded:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$LanguageModel;->size:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
