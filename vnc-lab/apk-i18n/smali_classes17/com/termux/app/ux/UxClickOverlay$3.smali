.class Lcom/termux/app/ux/UxClickOverlay$3;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickOverlay;->buildMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickOverlay;

.field final synthetic val$downRawX:[F

.field final synthetic val$downRawY:[F

.field final synthetic val$moved:[Z

.field final synthetic val$startX:[I

.field final synthetic val$startY:[I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;[I[I[F[F[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 801
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iput-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$startX:[I

    iput-object p3, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$startY:[I

    iput-object p4, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$downRawX:[F

    iput-object p5, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$downRawY:[F

    iput-object p6, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$moved:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    .line 804
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    .line 836
    return v1

    .line 813
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$downRawX:[F

    aget v2, v2, v1

    sub-float/2addr p1, v2

    .line 814
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$downRawY:[F

    aget v2, v2, v1

    sub-float/2addr p2, v2

    .line 815
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$moved:[Z

    aget-boolean v2, v2, v1

    if-nez v2, :cond_1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxClickOverlay;->access$200(Lcom/termux/app/ux/UxClickOverlay;F)I

    move-result v3

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxClickOverlay;->access$200(Lcom/termux/app/ux/UxClickOverlay;F)I

    move-result v3

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    .line 816
    :cond_0
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$moved:[Z

    aput-boolean v0, v2, v1

    .line 818
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$moved:[Z

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_2

    .line 819
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$startX:[I

    aget v3, v3, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    sub-int/2addr v3, p1

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxClickOverlay;->access$1002(Lcom/termux/app/ux/UxClickOverlay;I)I

    .line 820
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$startY:[I

    aget v1, v2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr v1, p2

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxClickOverlay;->access$1102(Lcom/termux/app/ux/UxClickOverlay;I)I

    .line 821
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$1200(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 822
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickOverlay;->access$1000(Lcom/termux/app/ux/UxClickOverlay;)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 823
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickOverlay;->access$1100(Lcom/termux/app/ux/UxClickOverlay;)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 824
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickOverlay;->access$1300(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/View;

    move-result-object p2

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-static {p1, p2, v1}, Lcom/termux/app/ux/UxClickOverlay;->access$500(Lcom/termux/app/ux/UxClickOverlay;Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 826
    :cond_2
    return v0

    .line 829
    :pswitch_1
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$moved:[Z

    aget-boolean p1, p1, v1

    if-nez p1, :cond_3

    .line 830
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$1400(Lcom/termux/app/ux/UxClickOverlay;)V

    goto :goto_0

    .line 832
    :cond_3
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$1500(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 834
    :goto_0
    return v0

    .line 806
    :pswitch_2
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$startX:[I

    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v2}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    aput v2, p1, v1

    .line 807
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$startY:[I

    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay$3;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v2}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    aput v2, p1, v1

    .line 808
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$downRawX:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    aput v2, p1, v1

    .line 809
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$downRawY:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    aput p2, p1, v1

    .line 810
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$3;->val$moved:[Z

    aput-boolean v1, p1, v1

    .line 811
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
