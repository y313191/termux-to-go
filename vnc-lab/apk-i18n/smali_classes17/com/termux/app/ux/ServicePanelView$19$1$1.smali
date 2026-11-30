.class Lcom/termux/app/ux/ServicePanelView$19$1$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView$19$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/termux/app/ux/ServicePanelView$19$1;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView$19$1;)V
    .locals 0

    .line 952
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$19$1$1;->this$2:Lcom/termux/app/ux/ServicePanelView$19$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 954
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$19$1$1;->this$2:Lcom/termux/app/ux/ServicePanelView$19$1;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$19$1;->this$1:Lcom/termux/app/ux/ServicePanelView$19;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$19;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0}, Lcom/termux/app/ux/ServicePanelView;->access$000(Lcom/termux/app/ux/ServicePanelView;)V

    return-void
.end method
