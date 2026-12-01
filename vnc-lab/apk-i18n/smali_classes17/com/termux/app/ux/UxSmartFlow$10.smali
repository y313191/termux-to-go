.class Lcom/termux/app/ux/UxSmartFlow$10;
.super Ljava/lang/Object;
.source "UxSmartFlow.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartFlow;->enableDrag(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private downX:F

.field private downY:F

.field private moved:Z

.field private startY:I

.field final synthetic this$0:Lcom/termux/app/ux/UxSmartFlow;

.field final synthetic val$bar:Landroid/view/View;

.field final synthetic val$lp:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSmartFlow;Landroid/view/WindowManager$LayoutParams;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1220
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$10;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    iput-object p2, p0, Lcom/termux/app/ux/UxSmartFlow$10;->val$lp:Landroid/view/WindowManager$LayoutParams;

    iput-object p3, p0, Lcom/termux/app/ux/UxSmartFlow$10;->val$bar:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 1228
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    .line 1249
    :pswitch_0
    return v0

    .line 1236
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget p2, p0, Lcom/termux/app/ux/UxSmartFlow$10;->downY:F

    sub-float/2addr p1, p2

    .line 1237
    iget-boolean p2, p0, Lcom/termux/app/ux/UxSmartFlow$10;->moved:Z

    if-nez p2, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow$10;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxSmartFlow;->access$2000(Lcom/termux/app/ux/UxSmartFlow;F)I

    move-result v1

    int-to-float v1, v1

    cmpl-float p2, p2, v1

    if-lez p2, :cond_0

    .line 1238
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/termux/app/ux/UxSmartFlow$10;->moved:Z

    .line 1240
    :cond_0
    iget-boolean p2, p0, Lcom/termux/app/ux/UxSmartFlow$10;->moved:Z

    if-eqz p2, :cond_1

    .line 1241
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow$10;->val$lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/termux/app/ux/UxSmartFlow$10;->startY:I

    int-to-float v1, v1

    add-float/2addr v1, p1

    float-to-int p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1243
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$10;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartFlow;->access$2100(Lcom/termux/app/ux/UxSmartFlow;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow$10;->val$bar:Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow$10;->val$lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1245
    goto :goto_0

    .line 1244
    :catchall_0
    move-exception p1

    .line 1247
    :cond_1
    :goto_0
    return v0

    .line 1230
    :pswitch_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxSmartFlow$10;->downX:F

    .line 1231
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxSmartFlow$10;->downY:F

    .line 1232
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$10;->val$lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/termux/app/ux/UxSmartFlow$10;->startY:I

    .line 1233
    iput-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow$10;->moved:Z

    .line 1234
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
