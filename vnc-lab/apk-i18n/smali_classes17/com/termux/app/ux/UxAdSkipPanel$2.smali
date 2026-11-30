.class Lcom/termux/app/ux/UxAdSkipPanel$2;
.super Ljava/lang/Object;
.source "UxAdSkipPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAdSkipPanel;->build()V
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

    .line 135
    iput-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$2;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 138
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$2;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAdSkipPanel;->access$200(Lcom/termux/app/ux/UxAdSkipPanel;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 139
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$2;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAdSkipPanel;->access$200(Lcom/termux/app/ux/UxAdSkipPanel;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 141
    :cond_0
    return-void
.end method
