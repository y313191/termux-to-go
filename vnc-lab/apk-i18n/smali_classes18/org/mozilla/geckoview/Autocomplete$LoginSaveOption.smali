.class public Lorg/mozilla/geckoview/Autocomplete$LoginSaveOption;
.super Lorg/mozilla/geckoview/Autocomplete$SaveOption;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LoginSaveOption"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/Autocomplete$SaveOption<",
        "Lorg/mozilla/geckoview/Autocomplete$LoginEntry;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)V
    .locals 1

    .line 1390
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/Autocomplete$LoginSaveOption;-><init>(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;I)V

    .line 1391
    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;I)V
    .locals 0

    .line 1381
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/Autocomplete$SaveOption;-><init>(Ljava/lang/Object;I)V

    .line 1382
    return-void
.end method


# virtual methods
.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 1401
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1402
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginSaveOption;->value:Ljava/lang/Object;

    check-cast v1, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    const-string v2, "value"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1403
    const-string v1, "hint"

    iget v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginSaveOption;->hint:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 1404
    return-object v0
.end method
