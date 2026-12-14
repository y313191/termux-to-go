.class Lcom/termux/app/ux/HomeDashboardView$Ring$1;
.super Ljava/lang/Object;
.source "HomeDashboardView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/HomeDashboardView$Ring;->setFraction(FZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/HomeDashboardView$Ring;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/HomeDashboardView$Ring;)V
    .locals 0

    .line 655
    iput-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring$1;->this$0:Lcom/termux/app/ux/HomeDashboardView$Ring;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 657
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    .line 658
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_0

    .line 659
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView$Ring$1;->this$0:Lcom/termux/app/ux/HomeDashboardView$Ring;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/termux/app/ux/HomeDashboardView$Ring;->access$402(Lcom/termux/app/ux/HomeDashboardView$Ring;F)F

    .line 660
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring$1;->this$0:Lcom/termux/app/ux/HomeDashboardView$Ring;

    invoke-virtual {p1}, Lcom/termux/app/ux/HomeDashboardView$Ring;->invalidate()V

    .line 662
    :cond_0
    return-void
.end method
