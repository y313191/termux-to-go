.class public Lorg/mozilla/geckoview/Autocomplete$CreditCard;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CreditCard"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    }
.end annotation


# static fields
.field private static final EXP_MONTH_KEY:Ljava/lang/String; = "expMonth"

.field private static final EXP_YEAR_KEY:Ljava/lang/String; = "expYear"

.field private static final GUID_KEY:Ljava/lang/String; = "guid"

.field private static final NAME_KEY:Ljava/lang/String; = "name"

.field private static final NUMBER_KEY:Ljava/lang/String; = "number"

.field private static final SECURITY_CODE_KEY:Ljava/lang/String; = "cvv"


# instance fields
.field public final expirationMonth:Ljava/lang/String;

.field public final expirationYear:Ljava/lang/String;

.field public final guid:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final number:Ljava/lang/String;

.field public final securityCode:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->guid:Ljava/lang/String;

    .line 142
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->name:Ljava/lang/String;

    .line 143
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->number:Ljava/lang/String;

    .line 144
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->expirationMonth:Ljava/lang/String;

    .line 145
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->expirationYear:Ljava/lang/String;

    .line 146
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->securityCode:Ljava/lang/String;

    .line 147
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    const-string v0, "guid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->guid:Ljava/lang/String;

    .line 157
    const-string v0, "name"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->name:Ljava/lang/String;

    .line 158
    const-string v0, "number"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->number:Ljava/lang/String;

    .line 159
    const-string v0, "expMonth"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->expirationMonth:Ljava/lang/String;

    .line 160
    const-string v0, "expYear"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->expirationYear:Ljava/lang/String;

    .line 161
    const-string v0, "cvv"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->securityCode:Ljava/lang/String;

    .line 162
    return-void
.end method


# virtual methods
.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 191
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 192
    const-string v1, "guid"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->guid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    const-string v1, "name"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    const-string v1, "number"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->number:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    const-string v1, "expMonth"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->expirationMonth:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    const-string v1, "expYear"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->expirationYear:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    const-string v1, "cvv"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->securityCode:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CreditCard {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 168
    nop

    .line 169
    const-string v1, "guid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->guid:Ljava/lang/String;

    .line 170
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 171
    const-string v2, ", name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->name:Ljava/lang/String;

    .line 172
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 173
    const-string v2, ", number=<redacted>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 174
    const-string v2, ", expirationMonth="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->expirationMonth:Ljava/lang/String;

    .line 175
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 176
    const-string v2, ", expirationYear="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->expirationYear:Ljava/lang/String;

    .line 177
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 178
    const-string v2, ", securityCode=<redacted>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 179
    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
