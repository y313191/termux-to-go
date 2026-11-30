.class Lcom/termux/app/ux/UxAdSkipPanel$1;
.super Ljava/lang/Object;
.source "UxAdSkipPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxAdSkipPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAdSkipPanel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAdSkipPanel;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$1;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel$1;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->access$000(Lcom/termux/app/ux/UxAdSkipPanel;)V

    .line 69
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel$1;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->access$100(Lcom/termux/app/ux/UxAdSkipPanel;)Landroid/widget/ScrollView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel$1;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->access$100(Lcom/termux/app/ux/UxAdSkipPanel;)Landroid/widget/ScrollView;

    move-result-object v0

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 72
    :cond_0
    return-void
.end method
