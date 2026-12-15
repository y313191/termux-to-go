.class Lcom/termux/app/ux/UxWebDebug$Panel$2;
.super Landroid/widget/FrameLayout;
.source "UxWebDebug.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;Landroid/content/Context;)V
    .locals 0

    .line 833
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 838
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->minimized:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_b

    .line 839
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 840
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 841
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 842
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v3, v3, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->getHitRect(Landroid/graphics/Rect;)V

    .line 843
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 844
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput-boolean v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->trackingBubble:Z

    .line 845
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput-boolean v1, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleMoved:Z

    .line 846
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleDownX:F

    .line 847
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleDownY:F

    .line 848
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v0, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleStartLeft:I

    .line 849
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v0, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleStartTop:I

    .line 850
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setPressed(Z)V

    .line 851
    return v2

    .line 853
    :cond_0
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-boolean v3, v3, Lcom/termux/app/ux/UxWebDebug$Panel;->trackingBubble:Z

    if-eqz v3, :cond_a

    .line 854
    const/4 v3, 0x2

    if-ne v0, v3, :cond_6

    .line 855
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleDownX:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    .line 856
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleDownY:F

    sub-float/2addr p1, v1

    float-to-int p1, p1

    .line 857
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-boolean v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleMoved:Z

    if-nez v1, :cond_2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$900(Lcom/termux/app/ux/UxWebDebug$Panel;F)I

    move-result v3

    if-gt v1, v3, :cond_1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$900(Lcom/termux/app/ux/UxWebDebug$Panel;F)I

    move-result v3

    if-le v1, v3, :cond_2

    .line 858
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput-boolean v2, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleMoved:Z

    .line 860
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-boolean v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleMoved:Z

    if-eqz v1, :cond_5

    .line 861
    invoke-virtual {p0}, Lcom/termux/app/ux/UxWebDebug$Panel$2;->getWidth()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {p0}, Lcom/termux/app/ux/UxWebDebug$Panel$2;->getWidth()I

    move-result v1

    goto :goto_0

    .line 862
    :cond_3
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 863
    :goto_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxWebDebug$Panel$2;->getHeight()I

    move-result v3

    if-lez v3, :cond_4

    invoke-virtual {p0}, Lcom/termux/app/ux/UxWebDebug$Panel$2;->getHeight()I

    move-result v3

    goto :goto_1

    .line 864
    :cond_4
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v3, v3, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 865
    :goto_1
    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v4, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$900(Lcom/termux/app/ux/UxWebDebug$Panel;F)I

    move-result v4

    iget-object v6, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v6, v6, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v6, v6, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sub-int/2addr v1, v6

    iget-object v6, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    .line 866
    invoke-static {v6, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$900(Lcom/termux/app/ux/UxWebDebug$Panel;F)I

    move-result v5

    sub-int/2addr v1, v5

    iget-object v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget v5, v5, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleStartLeft:I

    add-int/2addr v5, v0

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 865
    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 867
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v1, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$900(Lcom/termux/app/ux/UxWebDebug$Panel;F)I

    move-result v1

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    .line 868
    const/high16 v5, 0x42dc0000    # 110.0f

    invoke-static {v4, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$900(Lcom/termux/app/ux/UxWebDebug$Panel;F)I

    move-result v4

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget v4, v4, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleStartTop:I

    add-int/2addr v4, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 867
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 869
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 870
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 871
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 873
    :cond_5
    return v2

    .line 875
    :cond_6
    if-eq v0, v2, :cond_7

    const/4 v3, 0x3

    if-ne v0, v3, :cond_b

    .line 876
    :cond_7
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setPressed(Z)V

    .line 877
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput-boolean v1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->trackingBubble:Z

    .line 878
    if-ne v0, v2, :cond_9

    .line 879
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-boolean p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleMoved:Z

    if-eqz p1, :cond_8

    .line 880
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$1000(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    goto :goto_2

    .line 882
    :cond_8
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$2;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$1100(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    .line 885
    :cond_9
    :goto_2
    return v2

    .line 853
    :cond_a
    nop

    .line 889
    :cond_b
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
