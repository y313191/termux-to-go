.class public Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ModelManagementOptions"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;
    }
.end annotation


# instance fields
.field public final language:Ljava/lang/String;

.field public final operation:Ljava/lang/String;

.field public final operationLevel:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;)V
    .locals 2

    .line 434
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 435
    iget-object v0, p1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mLanguage:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 436
    iget-object v0, p1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mLanguage:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->language:Ljava/lang/String;

    goto :goto_0

    .line 438
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mLanguage:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->language:Ljava/lang/String;

    .line 440
    :goto_0
    iget-object v0, p1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mOperation:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->operation:Ljava/lang/String;

    .line 441
    iget-object p1, p1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mOperationLevel:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->operationLevel:Ljava/lang/String;

    .line 442
    return-void
.end method


# virtual methods
.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 447
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 448
    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->language:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 449
    const-string v1, "language"

    iget-object v2, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->language:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->operation:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "operation"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->operationLevel:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "operationLevel"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    return-object v0
.end method
