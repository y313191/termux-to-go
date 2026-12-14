.class public Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete$CreditCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final mBundle:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 220
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 213
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 214
    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/Autocomplete$CreditCard;
    .locals 2

    .line 229
    new-instance v0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-object v0
.end method

.method public expirationMonth(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 276
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "expMonth"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    return-object p0
.end method

.method public expirationYear(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 288
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "expYear"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    return-object p0
.end method

.method public guid(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 240
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "guid"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    return-object p0
.end method

.method public name(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 252
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "name"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    return-object p0
.end method

.method public number(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 264
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "number"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    return-object p0
.end method

.method public securityCode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 300
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "cvv"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    return-object p0
.end method
