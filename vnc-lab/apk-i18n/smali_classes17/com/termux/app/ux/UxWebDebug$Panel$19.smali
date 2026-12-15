.class Lcom/termux/app/ux/UxWebDebug$Panel$19;
.super Landroid/text/style/ClickableSpan;
.source "UxWebDebug.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->renderDomTree()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

.field final synthetic val$fpath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;Ljava/lang/String;)V
    .locals 0

    .line 1751
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$19;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$19;->val$fpath:Ljava/lang/String;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1754
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$19;->val$fpath:Ljava/lang/String;

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$19;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->selectedPath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1755
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$19;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$19;->val$fpath:Ljava/lang/String;

    iput-object v0, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->selectedPath:Ljava/lang/String;

    .line 1756
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$19;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$2200(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    .line 1757
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$19;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$2300(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    .line 1759
    :cond_0
    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    .line 1763
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 1764
    return-void
.end method
