.class Lcom/termux/app/ux/UxSmartPanel$5;
.super Ljava/lang/Object;
.source "UxSmartPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartPanel;->recordCard()Landroid/widget/LinearLayout;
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

    .line 262
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$5;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 265
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object p1

    .line 266
    if-eqz p1, :cond_0

    .line 267
    invoke-virtual {p1}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 269
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$5;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartPanel;->access$000(Lcom/termux/app/ux/UxSmartPanel;)V

    .line 270
    return-void
.end method
