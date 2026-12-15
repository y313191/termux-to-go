.class final Lcom/termux/app/ux/UxPageAnim$LateChildFeedback;
.super Ljava/lang/Object;
.source "UxPageAnim.java"

# interfaces
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxPageAnim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LateChildFeedback"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/termux/app/ux/UxPageAnim$1;)V
    .locals 0

    .line 106
    invoke-direct {p0}, Lcom/termux/app/ux/UxPageAnim$LateChildFeedback;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 109
    const/4 p1, 0x1

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxPageAnim;->access$200(Landroid/view/View;I)I

    .line 110
    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 114
    return-void
.end method
