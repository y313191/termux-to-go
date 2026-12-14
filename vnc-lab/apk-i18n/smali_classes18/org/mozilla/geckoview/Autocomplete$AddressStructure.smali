.class public Lorg/mozilla/geckoview/Autocomplete$AddressStructure;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AddressStructure"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;
    }
.end annotation


# static fields
.field private static final FIELD_ID_KEY:Ljava/lang/String; = "fieldId"

.field private static final GET_ADDRESS_STRUCTURE:Ljava/lang/String; = "GeckoView:Autofill:GetAddressStructure"

.field private static final L10N_ID_KEY:Ljava/lang/String; = "l10nId"


# direct methods
.method public static synthetic $r8$lambda$OxvBT77k3TZVof1mVvCgKq1UD40(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 682
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;",
            ">;"
        }
    .end annotation

    .line 703
    if-eqz p0, :cond_2

    .line 707
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 709
    const-string v1, "fields"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 710
    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 711
    new-array p0, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 713
    :cond_0
    array-length v2, p0

    :goto_0
    if-ge v1, v2, :cond_1

    aget-object v3, p0, v1

    .line 714
    invoke-static {v3}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;->-$$Nest$smfromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;

    move-result-object v3

    .line 715
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 713
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 718
    :cond_1
    return-object v0

    .line 704
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "AddressStructure.fromBundle expects non-null bundle, but got null value"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getAddressStructure(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;",
            ">;>;"
        }
    .end annotation

    .line 693
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 694
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 695
    const-string v1, "country"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 696
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    .line 697
    const-string v1, "GeckoView:Autofill:GetAddressStructure"

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance v0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$$ExternalSyntheticLambda0;-><init>()V

    .line 698
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    .line 696
    return-object p0
.end method
