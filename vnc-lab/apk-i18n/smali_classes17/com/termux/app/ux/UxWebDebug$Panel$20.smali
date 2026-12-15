.class Lcom/termux/app/ux/UxWebDebug$Panel$20;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Lcom/termux/app/ux/UxWebDebug$Reply;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->inspectSelected()V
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

    .line 1785
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$20;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(ZLjava/lang/String;)V
    .locals 2

    .line 1787
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$20;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesLoading:Z

    .line 1788
    if-nez p1, :cond_0

    .line 1789
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$20;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    const-string p2, "\u8bfb\u53d6\u6837\u5f0f\u5931\u8d25"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1790
    return-void

    .line 1793
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1794
    iget-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$20;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$2400(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1797
    goto :goto_0

    .line 1795
    :catchall_0
    move-exception p1

    .line 1796
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$20;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    const-string p2, "\u6837\u5f0f\u89e3\u6790\u5931\u8d25"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1798
    :goto_0
    return-void
.end method
