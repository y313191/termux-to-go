.class public Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;
.super Ljava/lang/Object;
.source "PageExtractionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PageExtractionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PageMetadata"
.end annotation


# instance fields
.field public final isGated:Z

.field public final isReaderable:Z

.field public final language:Ljava/lang/String;

.field public final structuredDataTypes:[Ljava/lang/String;

.field public final wordCount:I


# direct methods
.method public constructor <init>([Ljava/lang/String;ILjava/lang/String;ZZ)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->structuredDataTypes:[Ljava/lang/String;

    .line 54
    iput p2, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->wordCount:I

    .line 55
    iput-object p3, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->language:Ljava/lang/String;

    .line 56
    iput-boolean p4, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->isReaderable:Z

    .line 57
    iput-boolean p5, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->isGated:Z

    .line 58
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;
    .locals 7

    .line 61
    const-string v0, "structuredDataTypes"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 62
    const-string v0, "wordCount"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 63
    const-string v0, "language"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 64
    const-string v0, "isReaderable"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    .line 65
    const-string v0, "isGated"

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    .line 67
    new-instance p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;-><init>([Ljava/lang/String;ILjava/lang/String;ZZ)V

    return-object p0
.end method
