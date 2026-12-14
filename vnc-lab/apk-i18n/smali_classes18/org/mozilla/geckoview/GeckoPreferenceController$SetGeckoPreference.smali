.class public Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;
.super Ljava/lang/Object;
.source "GeckoPreferenceController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoPreferenceController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SetGeckoPreference"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final branch:I

.field public final pref:Ljava/lang/String;

.field public final type:I

.field public final value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/Object;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TT;II)V"
        }
    .end annotation

    .line 482
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 483
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->pref:Ljava/lang/String;

    .line 484
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->value:Ljava/lang/Object;

    .line 485
    iput p3, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->branch:I

    .line 486
    iput p4, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->type:I

    .line 487
    return-void
.end method

.method public static setBoolPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 528
    new-instance v0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    const/16 v1, 0x80

    invoke-direct {v0, p0, p1, p2, v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;-><init>(Ljava/lang/String;Ljava/lang/Object;II)V

    return-object v0
.end method

.method public static setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 514
    new-instance v0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    const/16 v1, 0x40

    invoke-direct {v0, p0, p1, p2, v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;-><init>(Ljava/lang/String;Ljava/lang/Object;II)V

    return-object v0
.end method

.method public static setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 500
    new-instance v0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    const/16 v1, 0x20

    invoke-direct {v0, p0, p1, p2, v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;-><init>(Ljava/lang/String;Ljava/lang/Object;II)V

    return-object v0
.end method


# virtual methods
.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 4

    .line 540
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 541
    const-string v1, "pref"

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->pref:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 542
    iget v1, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->branch:I

    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController;->toBranchString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "branch"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    const-string v1, "type"

    iget v2, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->type:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 545
    iget v1, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->type:I

    const/4 v2, 0x0

    const-string v3, "value"

    sparse-switch v1, :sswitch_data_0

    .line 568
    invoke-virtual {v0, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    return-object v0

    .line 558
    :sswitch_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 559
    return-object v0

    .line 563
    :sswitch_1
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 564
    return-object v0

    .line 553
    :sswitch_2
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 554
    return-object v0

    .line 548
    :sswitch_3
    invoke-virtual {v0, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x20 -> :sswitch_2
        0x40 -> :sswitch_1
        0x80 -> :sswitch_0
    .end sparse-switch
.end method
