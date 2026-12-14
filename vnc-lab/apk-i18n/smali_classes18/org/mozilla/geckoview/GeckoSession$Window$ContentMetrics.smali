.class Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$Window;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ContentMetrics"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field devicePixelRatio:F

.field height:I

.field scrollX:F

.field scrollY:F

.field width:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1464
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method set(IIFFF)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1473
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->width:I

    .line 1474
    iput p2, p0, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->height:I

    .line 1475
    iput p3, p0, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->devicePixelRatio:F

    .line 1476
    iput p4, p0, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->scrollX:F

    .line 1477
    iput p5, p0, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->scrollY:F

    .line 1478
    return-void
.end method
