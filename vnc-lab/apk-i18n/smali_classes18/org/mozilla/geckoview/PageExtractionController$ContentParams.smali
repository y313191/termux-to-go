.class public Lorg/mozilla/geckoview/PageExtractionController$ContentParams;
.super Ljava/lang/Object;
.source "PageExtractionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PageExtractionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ContentParams"
.end annotation


# instance fields
.field public final removeBoilerplate:Z

.field public final useSimpleText:Z


# direct methods
.method public constructor <init>(ZZ)V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput-boolean p1, p0, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;->removeBoilerplate:Z

    .line 95
    iput-boolean p2, p0, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;->useSimpleText:Z

    .line 96
    return-void
.end method


# virtual methods
.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 99
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 100
    const-string v1, "removeBoilerplate"

    iget-boolean v2, p0, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;->removeBoilerplate:Z

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 101
    const-string v1, "useSimpleText"

    iget-boolean v2, p0, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;->useSimpleText:Z

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 102
    return-object v0
.end method
