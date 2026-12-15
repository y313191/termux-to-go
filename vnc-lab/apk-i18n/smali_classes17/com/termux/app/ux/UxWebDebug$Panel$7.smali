.class Lcom/termux/app/ux/UxWebDebug$Panel$7;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downX:F

.field downY:F

.field startH:I

.field startW:I

.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 1095
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1102
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    .line 1123
    :pswitch_0
    return v0

    .line 1110
    :pswitch_1
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p1

    goto :goto_0

    .line 1111
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1112
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    goto :goto_1

    .line 1113
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1114
    :goto_1
    iget v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->startW:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->downX:F

    sub-float/2addr v3, v4

    float-to-int v3, v3

    add-int/2addr v2, v3

    .line 1115
    iget v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->startH:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->downY:F

    sub-float/2addr p2, v4

    float-to-int p2, p2

    add-int/2addr v3, p2

    .line 1116
    iget-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    const/high16 v4, 0x43820000    # 260.0f

    invoke-static {p2, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$900(Lcom/termux/app/ux/UxWebDebug$Panel;F)I

    move-result p2

    iget-object v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v5, v5, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v5, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    sub-int/2addr p1, v5

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1117
    iget-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p2, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$900(Lcom/termux/app/ux/UxWebDebug$Panel;F)I

    move-result p2

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v2, v2, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    sub-int/2addr v1, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p2, v1}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 1118
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 1119
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1120
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p2, p2, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1121
    return v0

    .line 1104
    :pswitch_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->downX:F

    .line 1105
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->downY:F

    .line 1106
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget p1, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->startW:I

    .line 1107
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget p1, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iput p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$7;->startH:I

    .line 1108
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
