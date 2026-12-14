.class Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Handler"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;",
        ">;"
    }
.end annotation


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public static synthetic $r8$lambda$DnQfXAFPvRQbwLV1ihRFtWJY0_U(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->lambda$handleMessage$0(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1215
    const-string v0, "GeckoView:Translations:Offer"

    const-string v1, "GeckoView:Translations:StateChange"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeckoViewTranslations"

    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 1221
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 1222
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method private synthetic lambda$handleMessage$0(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1256
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1257
    iget-object p2, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;->onExpectedTranslate(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1259
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 1210
    check-cast p1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->handleMessage(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 1233
    if-nez p1, :cond_0

    .line 1234
    const-string p1, "TranslationsController"

    const-string p2, "The translations session delegate is not set."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1235
    return-void

    .line 1237
    :cond_0
    const-string p4, "GeckoView:Translations:Offer"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    .line 1238
    iget-object p2, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;->onOfferTranslate(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1239
    return-void

    .line 1240
    :cond_1
    const-string p4, "GeckoView:Translations:StateChange"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1241
    const-string p2, "data"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    .line 1242
    invoke-static {p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;

    move-result-object p2

    .line 1246
    iget-object p3, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p3, p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;->onTranslationStateChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;)V

    .line 1247
    if-eqz p2, :cond_2

    iget-object p3, p2, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    if-eqz p3, :cond_2

    iget-object p3, p2, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    iget-object p3, p3, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->docLangTag:Ljava/lang/String;

    if-eqz p3, :cond_2

    iget-object p3, p2, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    iget-object p3, p3, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->userLangTag:Ljava/lang/String;

    if-eqz p3, :cond_2

    iget-object p2, p2, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    iget-object p2, p2, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->isDocLangTagSupported:Ljava/lang/Boolean;

    .line 1251
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1252
    invoke-static {}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation;->isTranslationsEngineSupported()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    new-instance p3, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;)V

    .line 1253
    invoke-virtual {p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 1261
    return-void

    .line 1264
    :cond_2
    return-void
.end method
