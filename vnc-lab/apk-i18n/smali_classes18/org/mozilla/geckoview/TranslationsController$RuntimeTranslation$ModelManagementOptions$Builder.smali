.class public Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field mLanguage:Ljava/lang/String;

.field mOperation:Ljava/lang/String;

.field mOperationLevel:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 461
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 463
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mLanguage:Ljava/lang/String;

    .line 465
    const-string v0, "all"

    iput-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mOperationLevel:Ljava/lang/String;

    .line 461
    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;
    .locals 1

    .line 512
    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;-><init>(Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;)V

    return-object v0
.end method

.method public languageToManage(Ljava/lang/String;)Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;
    .locals 0

    .line 476
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mLanguage:Ljava/lang/String;

    .line 477
    return-object p0
.end method

.method public operation(Ljava/lang/String;)Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;
    .locals 0

    .line 488
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mOperation:Ljava/lang/String;

    .line 489
    return-object p0
.end method

.method public operationLevel(Ljava/lang/String;)Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;
    .locals 0

    .line 501
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mOperationLevel:Ljava/lang/String;

    .line 502
    return-object p0
.end method
