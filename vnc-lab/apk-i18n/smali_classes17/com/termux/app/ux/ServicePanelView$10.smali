.class Lcom/termux/app/ux/ServicePanelView$10;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/ServicePanelView;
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

    .line 512
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$10;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 514
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$10;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {p1, p2}, Lcom/termux/app/ux/ServicePanelView;->access$900(Lcom/termux/app/ux/ServicePanelView;Z)V

    .line 515
    return-void
.end method
