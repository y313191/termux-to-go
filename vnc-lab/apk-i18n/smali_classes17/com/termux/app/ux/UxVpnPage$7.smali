.class Lcom/termux/app/ux/UxVpnPage$7;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage;->onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final lastY:[F

.field final synthetic this$0:Lcom/termux/app/ux/UxVpnPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 2

    .line 338
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$7;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 339
    const/4 p1, 0x1

    new-array p1, p1, [F

    const/4 v0, 0x0

    const/4 v1, 0x0

    aput v0, p1, v1

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$7;->lastY:[F

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 343
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 349
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage$7;->lastY:[F

    aget v3, v3, v2

    sub-float/2addr v0, v3

    .line 350
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage$7;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {v3}, Lcom/termux/app/ux/UxVpnPage;->access$600(Lcom/termux/app/ux/UxVpnPage;)Landroid/widget/ScrollView;

    move-result-object v3

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result v3

    .line 351
    iget-object v4, p0, Lcom/termux/app/ux/UxVpnPage$7;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {v4}, Lcom/termux/app/ux/UxVpnPage;->access$600(Lcom/termux/app/ux/UxVpnPage;)Landroid/widget/ScrollView;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result v4

    .line 352
    const/4 v5, 0x0

    cmpl-float v6, v0, v5

    if-lez v6, :cond_0

    if-eqz v3, :cond_1

    :cond_0
    cmpg-float v0, v0, v5

    if-gez v0, :cond_2

    if-nez v4, :cond_2

    :cond_1
    move v0, v1

    goto :goto_0

    :cond_2
    move v0, v2

    .line 353
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    xor-int/2addr v0, v1

    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 354
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$7;->lastY:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    aput p2, p1, v2

    .line 355
    goto :goto_1

    .line 359
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 360
    goto :goto_1

    .line 345
    :pswitch_2
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$7;->lastY:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    aput p2, v0, v2

    .line 346
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 347
    nop

    .line 364
    :goto_1
    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
