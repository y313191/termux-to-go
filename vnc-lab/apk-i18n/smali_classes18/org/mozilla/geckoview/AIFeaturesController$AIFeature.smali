.class public Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;
.super Ljava/lang/Object;
.source "AIFeaturesController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/AIFeaturesController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AIFeature"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;
    }
.end annotation


# instance fields
.field public final id:Ljava/lang/String;

.field public final isAllowed:Z

.field public final isBlocked:Z

.field public final isEnabled:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 161
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->id:Ljava/lang/String;

    .line 162
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isEnabled:Z

    .line 163
    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isAllowed:Z

    .line 164
    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isBlocked:Z

    .line 165
    return-void
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)V
    .locals 1

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    invoke-static {p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->-$$Nest$fgetmId(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->id:Ljava/lang/String;

    .line 174
    invoke-static {p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->-$$Nest$fgetmIsEnabled(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isEnabled:Z

    .line 175
    invoke-static {p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->-$$Nest$fgetmIsAllowed(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isAllowed:Z

    .line 176
    invoke-static {p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->-$$Nest$fgetmIsBlocked(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isBlocked:Z

    .line 177
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;Lorg/mozilla/geckoview/AIFeaturesController$AIFeature-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;-><init>(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)V

    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;
    .locals 3

    .line 252
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 253
    return-object v0

    .line 256
    :cond_0
    :try_start_0
    const-string v1, "featureId"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 257
    if-nez v1, :cond_1

    .line 258
    return-object v0

    .line 261
    :cond_1
    new-instance v2, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;-><init>(Ljava/lang/String;)V

    const-string v1, "isEnabled"

    .line 262
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->isEnabled(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;

    move-result-object v1

    const-string v2, "isAllowed"

    .line 263
    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->isAllowed(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;

    move-result-object v1

    const-string v2, "isBlocked"

    .line 264
    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->isBlocked(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;

    move-result-object p0

    .line 265
    invoke-virtual {p0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->build()Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 261
    return-object p0

    .line 266
    :catch_0
    move-exception p0

    .line 267
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not deserialize AIFeature object: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "AIFeaturesController"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AIFeature { id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isAllowed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isAllowed:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isBlocked="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isBlocked:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
