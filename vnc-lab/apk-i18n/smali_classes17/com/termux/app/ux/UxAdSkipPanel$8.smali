.class Lcom/termux/app/ux/UxAdSkipPanel$8;
.super Ljava/lang/Object;
.source "UxAdSkipPanel.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAdSkipPanel;->buildStatsCard()Landroid/view/View;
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

    .line 356
    iput-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$8;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 359
    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 360
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 361
    return v1

    .line 363
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel$8;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->access$300(Lcom/termux/app/ux/UxAdSkipPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 364
    const/4 p1, 0x1

    return p1
.end method
