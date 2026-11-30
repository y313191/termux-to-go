.class Lcom/termux/app/ux/ServicePanelView$15;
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

.field final synthetic val$idx:I

.field final synthetic val$local:[I

.field final synthetic val$localVals:[I

.field final synthetic val$locals:[Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView;[I[II[Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 952
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$15;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iput-object p2, p0, Lcom/termux/app/ux/ServicePanelView$15;->val$local:[I

    iput-object p3, p0, Lcom/termux/app/ux/ServicePanelView$15;->val$localVals:[I

    iput p4, p0, Lcom/termux/app/ux/ServicePanelView$15;->val$idx:I

    iput-object p5, p0, Lcom/termux/app/ux/ServicePanelView$15;->val$locals:[Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 954
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$15;->val$local:[I

    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$15;->val$localVals:[I

    iget v1, p0, Lcom/termux/app/ux/ServicePanelView$15;->val$idx:I

    aget v0, v0, v1

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 955
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x2

    if-ge p1, v0, :cond_1

    .line 956
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$15;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$15;->val$locals:[Landroid/widget/TextView;

    aget-object v2, v2, p1

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView$15;->val$local:[I

    aget v3, v3, v1

    iget-object v4, p0, Lcom/termux/app/ux/ServicePanelView$15;->val$localVals:[I

    aget v4, v4, p1

    if-ne v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    invoke-static {v0, v2, v3}, Lcom/termux/app/ux/ServicePanelView;->access$2000(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/TextView;Z)V

    .line 955
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 958
    :cond_1
    return-void
.end method
