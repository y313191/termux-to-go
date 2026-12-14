.class Lcom/termux/app/ux/ServicePanelView$7$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/ServicePanelView$7;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView$7;)V
    .locals 0

    .line 490
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$7$1;->this$1:Lcom/termux/app/ux/ServicePanelView$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 492
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$7$1;->this$1:Lcom/termux/app/ux/ServicePanelView$7;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$7;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 493
    return-void
.end method
