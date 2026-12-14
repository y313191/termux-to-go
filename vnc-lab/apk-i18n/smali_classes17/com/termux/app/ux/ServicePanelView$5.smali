.class Lcom/termux/app/ux/ServicePanelView$5;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView;->statusRow(Landroid/widget/TextView;I)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/ServicePanelView;

.field final synthetic val$svc:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 350
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$5;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iput p2, p0, Lcom/termux/app/ux/ServicePanelView$5;->val$svc:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 352
    iget p1, p0, Lcom/termux/app/ux/ServicePanelView$5;->val$svc:I

    const/16 v0, 0x9

    if-ne p1, v0, :cond_0

    .line 353
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$5;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {p1}, Lcom/termux/app/ux/ServicePanelView;->access$200(Lcom/termux/app/ux/ServicePanelView;)V

    goto :goto_0

    .line 355
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$5;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget v0, p0, Lcom/termux/app/ux/ServicePanelView$5;->val$svc:I

    invoke-static {p1, v0}, Lcom/termux/app/ux/ServicePanelView;->access$500(Lcom/termux/app/ux/ServicePanelView;I)V

    .line 357
    :goto_0
    return-void
.end method
