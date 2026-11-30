.class Lcom/termux/app/ux/ServicePanelView$4;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/ServicePanelView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView;)V
    .locals 0

    .line 275
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$4;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 277
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$4;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {p1}, Lcom/termux/app/ux/ServicePanelView;->access$400(Lcom/termux/app/ux/ServicePanelView;)V

    .line 278
    return-void
.end method
