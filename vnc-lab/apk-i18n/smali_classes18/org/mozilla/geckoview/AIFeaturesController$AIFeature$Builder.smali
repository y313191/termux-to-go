.class Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;
.super Ljava/lang/Object;
.source "AIFeaturesController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Builder"
.end annotation


# instance fields
.field private final mId:Ljava/lang/String;

.field private mIsAllowed:Z

.field private mIsBlocked:Z

.field private mIsEnabled:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmId(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mId:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsAllowed(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsAllowed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsBlocked(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsBlocked:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsEnabled(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsEnabled:Z

    return p0
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    iput-object p1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mId:Ljava/lang/String;

    .line 194
    return-void
.end method


# virtual methods
.method build()Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;
    .locals 2

    .line 241
    new-instance v0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;-><init>(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;Lorg/mozilla/geckoview/AIFeaturesController$AIFeature-IA;)V

    return-object v0
.end method

.method isAllowed(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;
    .locals 0

    .line 218
    iput-boolean p1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsAllowed:Z

    .line 219
    return-object p0
.end method

.method isBlocked(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;
    .locals 0

    .line 231
    iput-boolean p1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsBlocked:Z

    .line 232
    return-object p0
.end method

.method isEnabled(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;
    .locals 0

    .line 205
    iput-boolean p1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsEnabled:Z

    .line 206
    return-object p0
.end method
