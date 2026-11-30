.class Lcom/termux/app/ux/UxAutoClickerPanel$21;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;->scrollToList()V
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

    .line 798
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$21;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 801
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$21;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$100(Lcom/termux/app/ux/UxAutoClickerPanel;)Landroid/widget/ScrollView;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$21;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$1000(Lcom/termux/app/ux/UxAutoClickerPanel;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getTop()I

    move-result v1

    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$21;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$1100(Lcom/termux/app/ux/UxAutoClickerPanel;F)I

    move-result v2

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    .line 802
    return-void
.end method
