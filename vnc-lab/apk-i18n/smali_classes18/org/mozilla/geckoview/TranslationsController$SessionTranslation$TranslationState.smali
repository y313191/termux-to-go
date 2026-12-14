.class public Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TranslationState"
.end annotation


# instance fields
.field public final detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

.field public final error:Ljava/lang/String;

.field public final hasVisibleChange:Ljava/lang/Boolean;

.field public final isEngineReady:Ljava/lang/Boolean;

.field public final requestedTranslationPair:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;Ljava/lang/String;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;Ljava/lang/Boolean;Ljava/lang/Boolean;)V
    .locals 0

    .line 1165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1166
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->requestedTranslationPair:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;

    .line 1167
    iput-object p2, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->error:Ljava/lang/String;

    .line 1168
    iput-object p3, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    .line 1169
    iput-object p4, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->isEngineReady:Ljava/lang/Boolean;

    .line 1170
    iput-object p5, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->hasVisibleChange:Ljava/lang/Boolean;

    .line 1171
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;
    .locals 7

    .line 1198
    if-nez p0, :cond_0

    .line 1199
    const/4 p0, 0x0

    return-object p0

    .line 1201
    :cond_0
    new-instance v6, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;

    .line 1202
    const-string v0, "requestedLanguagePair"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;

    move-result-object v1

    .line 1203
    const-string v0, "error"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1204
    const-string v0, "detectedLanguages"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    move-result-object v3

    .line 1205
    const-string v0, "isEngineReady"

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 1206
    const-string v0, "hasVisibleChange"

    invoke-virtual {p0, v0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    move-object v0, v6

    move-object v4, v5

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;-><init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;Ljava/lang/String;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;Ljava/lang/Boolean;Ljava/lang/Boolean;)V

    .line 1201
    return-object v6
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TranslationState {requestedTranslationPair="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->requestedTranslationPair:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", error=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", detectedLanguages="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isEngineReady="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->isEngineReady:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasVisibleChange="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->hasVisibleChange:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
