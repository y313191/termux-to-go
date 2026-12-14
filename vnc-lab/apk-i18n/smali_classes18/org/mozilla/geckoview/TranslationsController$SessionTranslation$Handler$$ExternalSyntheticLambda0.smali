.class public final synthetic Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

.field public final synthetic f$1:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    iput-object p2, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler$$ExternalSyntheticLambda0;->f$1:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler$$ExternalSyntheticLambda0;->f$1:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, p1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->$r8$lambda$DnQfXAFPvRQbwLV1ihRFtWJY0_U(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
