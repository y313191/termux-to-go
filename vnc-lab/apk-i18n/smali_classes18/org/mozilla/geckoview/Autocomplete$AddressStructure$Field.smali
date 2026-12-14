.class public interface abstract Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete$AddressStructure;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Field"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;,
        Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;
    }
.end annotation


# direct methods
.method public static bridge synthetic -$$Nest$smfromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;

    move-result-object p0

    return-object p0
.end method

.method private static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;
    .locals 1

    .line 750
    const-string v0, "options"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 751
    invoke-static {p0}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->-$$Nest$smfromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;

    move-result-object p0

    return-object p0

    .line 753
    :cond_0
    invoke-static {p0}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .line 731
    const-string v0, ""

    return-object v0
.end method

.method public getLocalizationKey()Ljava/lang/String;
    .locals 1

    .line 745
    const-string v0, ""

    return-object v0
.end method
