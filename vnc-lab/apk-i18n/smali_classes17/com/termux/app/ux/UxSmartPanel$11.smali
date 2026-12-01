.class Lcom/termux/app/ux/UxSmartPanel$11;
.super Ljava/lang/Object;
.source "UxSmartPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartPanel;->taskCard(Lcom/termux/app/ux/UxSmartStore$Task;Z)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSmartPanel;

.field final synthetic val$t:Lcom/termux/app/ux/UxSmartStore$Task;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 525
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$11;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$11;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 528
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$11;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel$11;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxSmartPanel;->access$1100(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V

    .line 529
    return-void
.end method
