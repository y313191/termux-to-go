.class Lcom/termux/app/ux/UxAutoClickerPanel$17;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;->openSingleSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

.field final synthetic val$forever:[Z

.field final synthetic val$loop:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutoClickerPanel;[ZLandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 639
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$17;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$17;->val$forever:[Z

    iput-object p3, p0, Lcom/termux/app/ux/UxAutoClickerPanel$17;->val$loop:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 642
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$17;->val$forever:[Z

    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$17;->val$forever:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    xor-int/lit8 v0, v0, 0x1

    aput-boolean v0, p1, v1

    .line 643
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$17;->val$loop:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$17;->val$forever:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    const-string v0, "\u65e0\u9650\u5faa\u73af"

    goto :goto_0

    :cond_0
    const-string v0, "\u91cd\u590d\u6b21\u6570"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 644
    return-void
.end method
