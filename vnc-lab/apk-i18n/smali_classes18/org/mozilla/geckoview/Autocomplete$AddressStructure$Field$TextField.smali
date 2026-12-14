.class public final Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;
.super Ljava/lang/Object;
.source "Autocomplete.java"

# interfaces
.implements Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TextField"
.end annotation


# instance fields
.field private final mId:Ljava/lang/String;

.field private final mLocalizationKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 768
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 769
    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;->mId:Ljava/lang/String;

    .line 770
    iput-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;->mLocalizationKey:Ljava/lang/String;

    .line 771
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;
    .locals 3

    .line 787
    new-instance v0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;

    .line 788
    const-string v1, "fieldId"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 789
    const-string v2, "l10nId"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    return-object v0
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .line 776
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;->mId:Ljava/lang/String;

    return-object v0
.end method

.method public getLocalizationKey()Ljava/lang/String;
    .locals 1

    .line 782
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;->mLocalizationKey:Ljava/lang/String;

    return-object v0
.end method
