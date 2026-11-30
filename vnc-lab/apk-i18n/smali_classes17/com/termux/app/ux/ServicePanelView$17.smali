.class Lcom/termux/app/ux/ServicePanelView$17;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView;->openTunnelConfig()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/ServicePanelView;

.field final synthetic val$applyVisibility:Ljava/lang/Runnable;

.field final synthetic val$eng:[I

.field final synthetic val$engChips:[Landroid/widget/TextView;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView;[II[Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 984
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$17;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iput-object p2, p0, Lcom/termux/app/ux/ServicePanelView$17;->val$eng:[I

    iput p3, p0, Lcom/termux/app/ux/ServicePanelView$17;->val$idx:I

    iput-object p4, p0, Lcom/termux/app/ux/ServicePanelView$17;->val$engChips:[Landroid/widget/TextView;

    iput-object p5, p0, Lcom/termux/app/ux/ServicePanelView$17;->val$applyVisibility:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 986
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$17;->val$eng:[I

    iget v0, p0, Lcom/termux/app/ux/ServicePanelView$17;->val$idx:I

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 987
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x2

    if-ge p1, v0, :cond_1

    .line 988
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$17;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$17;->val$engChips:[Landroid/widget/TextView;

    aget-object v2, v2, p1

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView$17;->val$eng:[I

    aget v3, v3, v1

    if-ne v3, p1, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    invoke-static {v0, v2, v3}, Lcom/termux/app/ux/ServicePanelView;->access$2000(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/TextView;Z)V

    .line 987
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 990
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$17;->val$applyVisibility:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 991
    return-void
.end method
