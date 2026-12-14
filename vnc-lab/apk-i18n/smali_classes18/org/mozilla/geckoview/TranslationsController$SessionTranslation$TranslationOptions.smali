.class public Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TranslationOptions"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;
    }
.end annotation


# instance fields
.field public final downloadModel:Z


# direct methods
.method protected constructor <init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;)V
    .locals 0

    .line 942
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 943
    iget-boolean p1, p1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;->mDownloadModel:Z

    iput-boolean p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;->downloadModel:Z

    .line 944
    return-void
.end method
