.class Lcom/termux/app/ux/UxWebDebug$Panel$10;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->snapBubbleToEdge()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 1296
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$10;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 1298
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$10;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1299
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$10;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$10;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1300
    return-void
.end method
