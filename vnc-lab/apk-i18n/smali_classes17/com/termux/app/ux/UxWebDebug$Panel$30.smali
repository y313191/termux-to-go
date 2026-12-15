.class Lcom/termux/app/ux/UxWebDebug$Panel$30;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Lcom/termux/app/ux/UxWebDebug$Reply;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->openSource(I)V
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

    .line 2377
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$30;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(ZLjava/lang/String;)V
    .locals 2

    .line 2380
    const-string p1, ""

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2381
    const-string p2, "name"

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2382
    const-string v1, "text"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2383
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel$30;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2384
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const v0, 0x35b60

    if-le p2, v0, :cond_0

    .line 2385
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\n\u2026\uff08\u5185\u5bb9\u8fc7\u957f\uff0c\u5df2\u622a\u65ad\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2387
    :cond_0
    iget-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$30;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p2, p2, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2391
    goto :goto_0

    .line 2388
    :catchall_0
    move-exception p1

    .line 2389
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$30;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerTitle:Landroid/widget/TextView;

    const-string p2, "\u8bfb\u53d6\u5931\u8d25"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2390
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$30;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    const-string p2, "\u65e0\u6cd5\u8bfb\u53d6\u8be5\u6e90\u6587\u4ef6"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2392
    :goto_0
    return-void
.end method
