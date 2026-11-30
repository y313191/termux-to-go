.class Lcom/termux/app/ux/ServicePanelView$2$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/ServicePanelView$2;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView$2;)V
    .registers 2

    .line 336
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$2$1;->this$1:Lcom/termux/app/ux/ServicePanelView$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 338
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$2$1;->this$1:Lcom/termux/app/ux/ServicePanelView$2;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$2;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 339
    return-void
.end method
