.class Lcom/termux/app/ux/ServicePanelView$16;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$boreBox:Landroid/widget/LinearLayout;

.field final synthetic val$eng:[I

.field final synthetic val$frpBox:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/LinearLayout;[ILandroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 974
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$16;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iput-object p2, p0, Lcom/termux/app/ux/ServicePanelView$16;->val$boreBox:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/termux/app/ux/ServicePanelView$16;->val$eng:[I

    iput-object p4, p0, Lcom/termux/app/ux/ServicePanelView$16;->val$frpBox:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 976
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$16;->val$boreBox:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView$16;->val$eng:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    const/16 v3, 0x8

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 977
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$16;->val$frpBox:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView$16;->val$eng:[I

    aget v1, v1, v2

    const/4 v4, 0x1

    if-ne v1, v4, :cond_1

    goto :goto_1

    :cond_1
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 978
    return-void
.end method
