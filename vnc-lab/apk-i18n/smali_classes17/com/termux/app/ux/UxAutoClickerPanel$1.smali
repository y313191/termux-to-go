.class Lcom/termux/app/ux/UxAutoClickerPanel$1;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAutoClickerPanel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$1;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$1;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$000(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    .line 64
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$1;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$100(Lcom/termux/app/ux/UxAutoClickerPanel;)Landroid/widget/ScrollView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$1;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$100(Lcom/termux/app/ux/UxAutoClickerPanel;)Landroid/widget/ScrollView;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 67
    :cond_0
    return-void
.end method
