.class Lcom/termux/app/ux/UxSmartPanel$9;
.super Ljava/lang/Object;
.source "UxSmartPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartPanel;->confirmDelete(Lcom/termux/app/ux/UxSmartStore$Task;)V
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

    .line 431
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$9;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$9;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 434
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$9;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartPanel;->access$300(Lcom/termux/app/ux/UxSmartPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$9;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    iget-wide v0, p2, Lcom/termux/app/ux/UxSmartStore$Task;->id:J

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxSmartStore;->remove(Landroid/content/Context;J)V

    .line 435
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$9;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxSmartPanel;->reload()V

    .line 436
    return-void
.end method
