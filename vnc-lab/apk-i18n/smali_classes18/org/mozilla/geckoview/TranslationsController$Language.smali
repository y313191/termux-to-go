.class public Lorg/mozilla/geckoview/TranslationsController$Language;
.super Ljava/lang/Object;
.source "TranslationsController.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Language"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lorg/mozilla/geckoview/TranslationsController$Language;",
        ">;"
    }
.end annotation


# instance fields
.field public final code:Ljava/lang/String;

.field public final localizedDisplayName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1283
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$Language;->code:Ljava/lang/String;

    .line 1284
    iput-object p2, p0, Lorg/mozilla/geckoview/TranslationsController$Language;->localizedDisplayName:Ljava/lang/String;

    .line 1285
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$Language;
    .locals 5

    .line 1341
    const-string v0, "TranslationsController"

    const-string v1, ""

    const/4 v2, 0x0

    if-nez p0, :cond_0

    .line 1342
    return-object v2

    .line 1345
    :cond_0
    :try_start_0
    const-string v3, "variant"

    invoke-virtual {p0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1346
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1348
    return-object v2

    .line 1350
    :cond_1
    const-string v3, "langTag"

    invoke-virtual {p0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1351
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1352
    const-string v1, "Deserialized an empty language code."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1354
    :cond_2
    new-instance v1, Lorg/mozilla/geckoview/TranslationsController$Language;

    const-string v4, "displayName"

    invoke-virtual {p0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v3, p0}, Lorg/mozilla/geckoview/TranslationsController$Language;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 1355
    :catch_0
    move-exception p0

    .line 1356
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not deserialize language object: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1357
    return-object v2
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1269
    check-cast p1, Lorg/mozilla/geckoview/TranslationsController$Language;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/TranslationsController$Language;->compareTo(Lorg/mozilla/geckoview/TranslationsController$Language;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/mozilla/geckoview/TranslationsController$Language;)I
    .locals 1

    .line 1306
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$Language;->localizedDisplayName:Ljava/lang/String;

    iget-object p1, p1, Lorg/mozilla/geckoview/TranslationsController$Language;->localizedDisplayName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 1317
    instance-of v0, p1, Lorg/mozilla/geckoview/TranslationsController$Language;

    if-eqz v0, :cond_0

    .line 1318
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$Language;->code:Ljava/lang/String;

    check-cast p1, Lorg/mozilla/geckoview/TranslationsController$Language;

    iget-object p1, p1, Lorg/mozilla/geckoview/TranslationsController$Language;->code:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 1320
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .locals 1

    .line 1330
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$Language;->code:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 1289
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$Language;->localizedDisplayName:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1290
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$Language;->localizedDisplayName:Ljava/lang/String;

    return-object v0

    .line 1292
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$Language;->code:Ljava/lang/String;

    return-object v0
.end method
