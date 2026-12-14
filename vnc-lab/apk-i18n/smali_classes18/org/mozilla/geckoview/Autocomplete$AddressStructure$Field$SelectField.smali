.class public Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;
.super Ljava/lang/Object;
.source "Autocomplete.java"

# interfaces
.implements Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SelectField"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;
    }
.end annotation


# instance fields
.field public final defaultValue:Ljava/lang/String;

.field private final mId:Ljava/lang/String;

.field private final mLocalizationKey:Ljava/lang/String;

.field public final options:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smfromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;",
            ">;)V"
        }
    .end annotation

    .line 818
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 819
    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->mId:Ljava/lang/String;

    .line 820
    iput-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->mLocalizationKey:Ljava/lang/String;

    .line 821
    iput-object p3, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->defaultValue:Ljava/lang/String;

    .line 822
    iput-object p4, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->options:Ljava/util/List;

    .line 823
    return-void
.end method

.method private static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;
    .locals 7

    .line 839
    const-string v0, "fieldId"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 840
    const-string v1, "l10nId"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 841
    const-string v2, "value"

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 843
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 844
    const-string v4, "options"

    invoke-virtual {p0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 845
    const/4 v4, 0x0

    if-nez p0, :cond_0

    new-array p0, v4, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 847
    :cond_0
    array-length v5, p0

    :goto_0
    if-ge v4, v5, :cond_1

    aget-object v6, p0, v4

    .line 848
    invoke-static {v6}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;->-$$Nest$smfromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 847
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 851
    :cond_1
    new-instance p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-object p0
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .line 828
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->mId:Ljava/lang/String;

    return-object v0
.end method

.method public getLocalizationKey()Ljava/lang/String;
    .locals 1

    .line 834
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->mLocalizationKey:Ljava/lang/String;

    return-object v0
.end method
