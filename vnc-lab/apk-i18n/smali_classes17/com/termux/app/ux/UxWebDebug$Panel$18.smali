.class Lcom/termux/app/ux/UxWebDebug$Panel$18;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Lcom/termux/app/ux/UxWebDebug$Reply;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->ensureDom()V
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

    .line 1621
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(ZLjava/lang/String;)V
    .locals 4

    .line 1623
    const-string v0, ""

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->domLoading:Z

    .line 1624
    if-nez p1, :cond_1

    .line 1625
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 1626
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    const-string p2, "\u8bfb\u53d6 DOM \u5931\u8d25"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1628
    :cond_0
    return-void

    .line 1631
    :cond_1
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1632
    iget-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    const-string v1, "nodes"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    iput-object v1, p2, Lcom/termux/app/ux/UxWebDebug$Panel;->domNodes:Lorg/json/JSONArray;

    .line 1633
    iget-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p2, p2, Lcom/termux/app/ux/UxWebDebug$Panel;->domNodes:Lorg/json/JSONArray;

    if-nez p2, :cond_2

    move p2, v2

    goto :goto_0

    :cond_2
    iget-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p2, p2, Lcom/termux/app/ux/UxWebDebug$Panel;->domNodes:Lorg/json/JSONArray;

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p2

    .line 1634
    :goto_0
    const-string v1, "truncated"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 1635
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    if-eqz v1, :cond_4

    .line 1636
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8282\u70b9 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    if-eqz p1, :cond_3

    const-string p1, "\uff08\u5df2\u622a\u65ad\uff09"

    goto :goto_1

    :cond_3
    move-object p1, v0

    :goto_1
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1643
    :cond_4
    goto :goto_2

    .line 1638
    :catchall_0
    move-exception p1

    .line 1639
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    iput-object p2, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->domNodes:Lorg/json/JSONArray;

    .line 1640
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    .line 1641
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    const-string p2, "DOM \u89e3\u6790\u5931\u8d25"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1644
    :cond_5
    :goto_2
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->selectedPath:Ljava/lang/String;

    if-nez p1, :cond_6

    .line 1645
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iput-object v0, p1, Lcom/termux/app/ux/UxWebDebug$Panel;->selectedPath:Ljava/lang/String;

    .line 1647
    :cond_6
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$2200(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    .line 1648
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$18;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$2300(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    .line 1649
    return-void
.end method
