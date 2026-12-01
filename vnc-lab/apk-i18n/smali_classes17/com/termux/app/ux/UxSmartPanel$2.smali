.class Lcom/termux/app/ux/UxSmartPanel$2;
.super Ljava/lang/Object;
.source "UxSmartPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartPanel;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSmartPanel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSmartPanel;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$2;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 130
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$2;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartPanel;->access$200(Lcom/termux/app/ux/UxSmartPanel;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 131
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$2;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartPanel;->access$200(Lcom/termux/app/ux/UxSmartPanel;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 133
    :cond_0
    return-void
.end method
