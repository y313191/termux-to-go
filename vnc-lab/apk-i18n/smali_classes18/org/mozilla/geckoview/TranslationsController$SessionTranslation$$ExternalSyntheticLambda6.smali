.class public final synthetic Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda6;->f$0:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    iput-object p2, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda6;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p3, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda6;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda6;->f$0:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda6;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v2, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda6;->f$3:Ljava/lang/String;

    check-cast p1, Ljava/lang/Long;

    invoke-static {v0, v1, v2, v3, p1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->$r8$lambda$2CWSldu0bR7aJptHwNdgefjAb9E(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
