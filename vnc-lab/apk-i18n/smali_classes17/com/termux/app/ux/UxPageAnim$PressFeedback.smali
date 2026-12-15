.class final Lcom/termux/app/ux/UxPageAnim$PressFeedback;
.super Ljava/lang/Object;
.source "UxPageAnim.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxPageAnim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PressFeedback"
.end annotation


# instance fields
.field private baseAlpha:F

.field private baseScaleX:F

.field private baseScaleY:F


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/termux/app/ux/UxPageAnim$1;)V
    .locals 0

    .line 117
    invoke-direct {p0}, Lcom/termux/app/ux/UxPageAnim$PressFeedback;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 124
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    .line 126
    if-nez p2, :cond_0

    .line 127
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p2

    iput p2, p0, Lcom/termux/app/ux/UxPageAnim$PressFeedback;->baseAlpha:F

    .line 128
    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p2

    iput p2, p0, Lcom/termux/app/ux/UxPageAnim$PressFeedback;->baseScaleX:F

    .line 129
    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p2

    iput p2, p0, Lcom/termux/app/ux/UxPageAnim$PressFeedback;->baseScaleY:F

    .line 130
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 131
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget p2, p0, Lcom/termux/app/ux/UxPageAnim$PressFeedback;->baseScaleX:F

    const v0, 0x3f770a3d    # 0.965f

    mul-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget p2, p0, Lcom/termux/app/ux/UxPageAnim$PressFeedback;->baseScaleY:F

    mul-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget p2, p0, Lcom/termux/app/ux/UxPageAnim$PressFeedback;->baseAlpha:F

    const v0, 0x3f51eb85    # 0.82f

    mul-float/2addr p2, v0

    .line 132
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x5a

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 140
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 133
    :cond_0
    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v0, 0x3

    if-ne p2, v0, :cond_2

    .line 135
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 136
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget p2, p0, Lcom/termux/app/ux/UxPageAnim$PressFeedback;->baseScaleX:F

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget p2, p0, Lcom/termux/app/ux/UxPageAnim$PressFeedback;->baseScaleY:F

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget p2, p0, Lcom/termux/app/ux/UxPageAnim$PressFeedback;->baseAlpha:F

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 137
    const-wide/16 v0, 0xbe

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    const v0, 0x400ccccd    # 2.2f

    invoke-direct {p2, v0}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 138
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    :cond_2
    :goto_0
    nop

    .line 143
    :goto_1
    const/4 p1, 0x0

    return p1
.end method
