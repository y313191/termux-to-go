.class public Lorg/mozilla/geckoview/IPProtectionController$Country;
.super Ljava/lang/Object;
.source "IPProtectionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/IPProtectionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Country"
.end annotation


# instance fields
.field public final available:Z

.field public final code:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$Country;->code:Ljava/lang/String;

    .line 197
    iput-boolean p2, p0, Lorg/mozilla/geckoview/IPProtectionController$Country;->available:Z

    .line 198
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 201
    const-string v0, "code"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "available"

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/IPProtectionController$Country;-><init>(Ljava/lang/String;Z)V

    .line 202
    return-void
.end method
