.class Lcom/termux/app/ux/UxAutoClickerPanel$2;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;->build()V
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

    .line 143
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$2;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 146
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$2;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$200(Lcom/termux/app/ux/UxAutoClickerPanel;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 147
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$2;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$200(Lcom/termux/app/ux/UxAutoClickerPanel;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 149
    :cond_0
    return-void
.end method
