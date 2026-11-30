.class Lcom/termux/app/ux/UxClickOverlay$4;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickOverlay;->menuDragListener()Landroid/view/View$OnTouchListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private downRawX:F

.field private downRawY:F

.field private moved:Z

.field private startX:I

.field private startY:I

.field final synthetic this$0:Lcom/termux/app/ux/UxClickOverlay;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 951
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 960
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    .line 994
    return v0

    .line 969
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay$4;->downRawX:F

    sub-float/2addr p1, v0

    .line 970
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay$4;->downRawY:F

    sub-float/2addr p2, v0

    .line 971
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay$4;->moved:Z

    if-nez v0, :cond_1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxClickOverlay;->access$200(Lcom/termux/app/ux/UxClickOverlay;F)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxClickOverlay;->access$200(Lcom/termux/app/ux/UxClickOverlay;F)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    .line 972
    :cond_0
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->moved:Z

    .line 974
    :cond_1
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay$4;->moved:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 975
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget v2, p0, Lcom/termux/app/ux/UxClickOverlay$4;->startX:I

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    sub-int/2addr v2, p1

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxClickOverlay;->access$1002(Lcom/termux/app/ux/UxClickOverlay;I)I

    .line 976
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay$4;->startY:I

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr v0, p2

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickOverlay;->access$1102(Lcom/termux/app/ux/UxClickOverlay;I)I

    .line 977
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$1200(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 980
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickOverlay;->access$1000(Lcom/termux/app/ux/UxClickOverlay;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxClickOverlay;->access$1602(Lcom/termux/app/ux/UxClickOverlay;I)I

    .line 981
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickOverlay;->access$1100(Lcom/termux/app/ux/UxClickOverlay;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxClickOverlay;->access$1702(Lcom/termux/app/ux/UxClickOverlay;I)I

    .line 982
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickOverlay;->access$1000(Lcom/termux/app/ux/UxClickOverlay;)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 983
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickOverlay;->access$1100(Lcom/termux/app/ux/UxClickOverlay;)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 984
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickOverlay;->access$1300(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/View;

    move-result-object p2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/termux/app/ux/UxClickOverlay;->access$500(Lcom/termux/app/ux/UxClickOverlay;Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 986
    :cond_2
    return v1

    .line 989
    :pswitch_1
    iget-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->moved:Z

    if-eqz p1, :cond_3

    .line 990
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$1500(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 992
    :cond_3
    return v1

    .line 962
    :pswitch_2
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$1000(Lcom/termux/app/ux/UxClickOverlay;)I

    move-result p1

    :goto_0
    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->startX:I

    .line 963
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_1

    :cond_5
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$1100(Lcom/termux/app/ux/UxClickOverlay;)I

    move-result p1

    :goto_1
    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->startY:I

    .line 964
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->downRawX:F

    .line 965
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay$4;->downRawY:F

    .line 966
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay$4;->moved:Z

    .line 967
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
