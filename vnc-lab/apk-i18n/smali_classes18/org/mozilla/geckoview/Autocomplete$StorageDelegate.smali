.class public interface abstract Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "StorageDelegate"
.end annotation


# virtual methods
.method public onAddressFetch()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "[",
            "Lorg/mozilla/geckoview/Autocomplete$Address;",
            ">;"
        }
    .end annotation

    .line 1171
    const/4 v0, 0x0

    return-object v0
.end method

.method public onAddressSave(Lorg/mozilla/geckoview/Autocomplete$Address;)V
    .locals 0

    .line 1199
    return-void
.end method

.method public onCreditCardFetch()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "[",
            "Lorg/mozilla/geckoview/Autocomplete$CreditCard;",
            ">;"
        }
    .end annotation

    .line 1158
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreditCardSave(Lorg/mozilla/geckoview/Autocomplete$CreditCard;)V
    .locals 0

    .line 1190
    return-void
.end method

.method public onLoginFetch()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "[",
            "Lorg/mozilla/geckoview/Autocomplete$LoginEntry;",
            ">;"
        }
    .end annotation

    .line 1145
    const/4 v0, 0x0

    return-object v0
.end method

.method public onLoginFetch(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "[",
            "Lorg/mozilla/geckoview/Autocomplete$LoginEntry;",
            ">;"
        }
    .end annotation

    .line 1134
    const/4 p1, 0x0

    return-object p1
.end method

.method public onLoginSave(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)V
    .locals 0

    .line 1181
    return-void
.end method

.method public onLoginUsed(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;I)V
    .locals 0

    .line 1210
    return-void
.end method
