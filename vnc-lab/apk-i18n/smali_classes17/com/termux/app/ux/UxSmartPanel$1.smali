.class Lcom/termux/app/ux/UxSmartPanel$1;
.super Ljava/lang/Object;
.source "UxSmartPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxSmartPanel;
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

    .line 57
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$1;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 60
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel$1;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartPanel;->access$000(Lcom/termux/app/ux/UxSmartPanel;)V

    .line 61
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel$1;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartPanel;->access$100(Lcom/termux/app/ux/UxSmartPanel;)Landroid/widget/ScrollView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel$1;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartPanel;->access$100(Lcom/termux/app/ux/UxSmartPanel;)Landroid/widget/ScrollView;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 64
    :cond_0
    return-void
.end method
