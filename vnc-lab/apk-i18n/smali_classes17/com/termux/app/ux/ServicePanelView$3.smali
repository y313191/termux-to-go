.class Lcom/termux/app/ux/ServicePanelView$3;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 254
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$3;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    .line 256
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$3;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {p1}, Lcom/termux/app/ux/ServicePanelView;->access$300(Lcom/termux/app/ux/ServicePanelView;)V

    .line 257
    const/4 p1, 0x1

    return p1
.end method
