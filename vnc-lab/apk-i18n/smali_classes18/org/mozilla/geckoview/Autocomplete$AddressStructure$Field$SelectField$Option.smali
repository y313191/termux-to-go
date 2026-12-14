.class public Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Option"
.end annotation


# instance fields
.field public final key:Ljava/lang/String;

.field public final value:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smfromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 868
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 869
    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;->key:Ljava/lang/String;

    .line 870
    iput-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;->value:Ljava/lang/String;

    .line 871
    return-void
.end method

.method private static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;
    .locals 4

    .line 875
    const-string v0, ""

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    .line 877
    :cond_0
    :try_start_0
    const-string v2, "text"

    invoke-virtual {p0, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 878
    const-string v3, "value"

    invoke-virtual {p0, v3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 880
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 885
    new-instance v0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;

    invoke-direct {v0, p0, v2}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 881
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "AddressFieldOption text or value should not be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 886
    :catch_0
    move-exception p0

    .line 887
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not deserialize AddressFieldOption: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Autocomplete"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 888
    return-object v1
.end method
