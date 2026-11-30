.class Lcom/termux/app/ux/UxAutoClickerPanel$6;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;->buildStartBlock()Landroid/widget/LinearLayout;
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

    .line 333
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$6;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 336
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object p1

    .line 337
    if-eqz p1, :cond_0

    .line 338
    invoke-virtual {p1}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 340
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$6;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$000(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    .line 341
    return-void
.end method
