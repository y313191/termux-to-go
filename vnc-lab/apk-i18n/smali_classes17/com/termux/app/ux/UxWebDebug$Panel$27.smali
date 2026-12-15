.class Lcom/termux/app/ux/UxWebDebug$Panel$27;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->buildSourcesTab()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 2243
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$27;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2245
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$27;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$27;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$27;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const-string v1, "\u6e90\u4ee3\u7801"

    invoke-static {p1, v1, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$3100(Lcom/termux/app/ux/UxWebDebug$Panel;Ljava/lang/String;Ljava/lang/String;)V

    .line 2246
    return-void
.end method
