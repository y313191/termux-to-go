.class Lcom/termux/app/ux/ServicePanelView$6;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView;->rootRow(I)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/ServicePanelView;

.field final synthetic val$chips:[Landroid/widget/TextView;

.field final synthetic val$idx:I

.field final synthetic val$modes:[I

.field final synthetic val$svc:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView;I[II[Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 438
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$6;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iput p2, p0, Lcom/termux/app/ux/ServicePanelView$6;->val$svc:I

    iput-object p3, p0, Lcom/termux/app/ux/ServicePanelView$6;->val$modes:[I

    iput p4, p0, Lcom/termux/app/ux/ServicePanelView$6;->val$idx:I

    iput-object p5, p0, Lcom/termux/app/ux/ServicePanelView$6;->val$chips:[Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 440
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$6;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget v0, p0, Lcom/termux/app/ux/ServicePanelView$6;->val$svc:I

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView$6;->val$modes:[I

    iget v2, p0, Lcom/termux/app/ux/ServicePanelView$6;->val$idx:I

    aget v1, v1, v2

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$6;->val$chips:[Landroid/widget/TextView;

    invoke-static {p1, v0, v1, v2}, Lcom/termux/app/ux/ServicePanelView;->access$600(Lcom/termux/app/ux/ServicePanelView;II[Landroid/widget/TextView;)V

    .line 441
    return-void
.end method
