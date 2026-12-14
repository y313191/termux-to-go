.class public Lorg/mozilla/geckoview/Autocomplete;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$StorageProxy;,
        Lorg/mozilla/geckoview/Autocomplete$AddressSelectOption;,
        Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;,
        Lorg/mozilla/geckoview/Autocomplete$LoginSelectOption;,
        Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;,
        Lorg/mozilla/geckoview/Autocomplete$AddressSaveOption;,
        Lorg/mozilla/geckoview/Autocomplete$LoginSaveOption;,
        Lorg/mozilla/geckoview/Autocomplete$SelectOption;,
        Lorg/mozilla/geckoview/Autocomplete$SaveOption;,
        Lorg/mozilla/geckoview/Autocomplete$Option;,
        Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;,
        Lorg/mozilla/geckoview/Autocomplete$UsedField;,
        Lorg/mozilla/geckoview/Autocomplete$LSUsedField;,
        Lorg/mozilla/geckoview/Autocomplete$LoginEntry;,
        Lorg/mozilla/geckoview/Autocomplete$AddressStructure;,
        Lorg/mozilla/geckoview/Autocomplete$Address;,
        Lorg/mozilla/geckoview/Autocomplete$CreditCard;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "Autocomplete"


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
