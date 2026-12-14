.class public Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field mDownloadModel:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 950
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 952
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;->mDownloadModel:Z

    .line 950
    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;
    .locals 1

    .line 972
    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;-><init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;)V

    return-object v0
.end method

.method public downloadModel(Z)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;
    .locals 0

    .line 961
    iput-boolean p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;->mDownloadModel:Z

    .line 962
    return-object p0
.end method
