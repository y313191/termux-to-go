.class Lcom/termux/app/ux/UxClickOverlay$CappedScrollView;
.super Landroid/widget/ScrollView;
.source "UxClickOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxClickOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CappedScrollView"
.end annotation


# instance fields
.field private final maxPx:I

.field final synthetic this$0:Lcom/termux/app/ux/UxClickOverlay;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;Landroid/content/Context;I)V
    .locals 0

    .line 1967
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$CappedScrollView;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    .line 1968
    invoke-direct {p0, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1969
    iput p3, p0, Lcom/termux/app/ux/UxClickOverlay$CappedScrollView;->maxPx:I

    .line 1970
    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    .line 1974
    iget p2, p0, Lcom/termux/app/ux/UxClickOverlay$CappedScrollView;->maxPx:I

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 1975
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    .line 1976
    return-void
.end method
