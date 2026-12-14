.class final Lcom/termux/app/ux/UxUpdateCard$CheckTask;
.super Landroid/os/AsyncTask;
.source "UxUpdateCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxUpdateCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CheckTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxUpdateCard;


# direct methods
.method private constructor <init>(Lcom/termux/app/ux/UxUpdateCard;)V
    .locals 0

    .line 564
    iput-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/termux/app/ux/UxUpdateCard;Lcom/termux/app/ux/UxUpdateCard$1;)V
    .locals 0

    .line 564
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxUpdateCard$CheckTask;-><init>(Lcom/termux/app/ux/UxUpdateCard;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 564
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/String;
    .locals 2

    .line 568
    :try_start_0
    const-string p1, "https://api.github.com/repos/y313191/termux-to-go/releases/latest"

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$300(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 569
    :catchall_0
    move-exception p1

    .line 570
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ERR:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$400(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 564
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 9

    .line 576
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxUpdateCard;->access$502(Lcom/termux/app/ux/UxUpdateCard;Z)Z

    .line 577
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v0}, Lcom/termux/app/ux/UxUpdateCard;->access$600(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 578
    const-string v0, "\u91cd\u8bd5\u68c0\u67e5"

    const/4 v3, 0x0

    if-eqz p1, :cond_4

    const-string v4, "ERR:"

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_2

    .line 589
    :cond_0
    :try_start_0
    const-string v4, "tag_name"

    invoke-static {p1, v4}, Lcom/termux/app/ux/UxUpdateCard;->access$1300(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 590
    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$1400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 591
    invoke-static {v4}, Lcom/termux/app/ux/UxUpdateCard;->access$1500(Ljava/lang/String;)J

    move-result-wide v5

    .line 592
    iget-object v7, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v7, v4}, Lcom/termux/app/ux/UxUpdateCard;->access$1102(Lcom/termux/app/ux/UxUpdateCard;Ljava/lang/String;)Ljava/lang/String;

    .line 593
    iget-object v7, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v7, p1}, Lcom/termux/app/ux/UxUpdateCard;->access$1202(Lcom/termux/app/ux/UxUpdateCard;Ljava/lang/String;)Ljava/lang/String;

    .line 594
    iget-object v7, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v7}, Lcom/termux/app/ux/UxUpdateCard;->access$900(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object v7

    iget-object v8, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v8}, Lcom/termux/app/ux/UxUpdateCard;->access$800(Lcom/termux/app/ux/UxUpdateCard;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 595
    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-gez v7, :cond_1

    .line 596
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$700(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    const-string v2, "\u65e0\u6cd5\u89e3\u6790\u6700\u65b0\u7248\u672c"

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 597
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$600(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 598
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxUpdateCard;->access$1002(Lcom/termux/app/ux/UxUpdateCard;I)I

    .line 599
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1, v3}, Lcom/termux/app/ux/UxUpdateCard;->access$1102(Lcom/termux/app/ux/UxUpdateCard;Ljava/lang/String;)Ljava/lang/String;

    .line 600
    return-void

    .line 602
    :cond_1
    invoke-static {}, Lcom/termux/app/ux/UxUpdateVersion;->get()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/termux/app/ux/UxUpdateCard;->access$1500(Ljava/lang/String;)J

    move-result-wide v7

    .line 603
    cmp-long v5, v5, v7

    if-lez v5, :cond_3

    .line 604
    iget-object v5, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v5}, Lcom/termux/app/ux/UxUpdateCard;->access$700(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u53d1\u73b0\u65b0\u7248\u672c "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\uff0c\u70b9\u51fb\u4e0b\u8f7d\u5b89\u88c5"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 605
    if-nez p1, :cond_2

    .line 606
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$700(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u65b0\u7248\u672c "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\uff0c\u4f46\u672a\u627e\u5230 APK \u9644\u4ef6"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 607
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$600(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    const-string v2, "\u6253\u5f00\u7f51\u9875"

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 608
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    const/4 v2, 0x2

    invoke-static {p1, v2}, Lcom/termux/app/ux/UxUpdateCard;->access$1002(Lcom/termux/app/ux/UxUpdateCard;I)I

    goto :goto_0

    .line 610
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$600(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    const-string v4, "\u4e0b\u8f7d\u5b89\u88c5"

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 611
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1, v2}, Lcom/termux/app/ux/UxUpdateCard;->access$1002(Lcom/termux/app/ux/UxUpdateCard;I)I

    goto :goto_0

    .line 614
    :cond_3
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$700(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    const-string v2, "\u5df2\u662f\u6700\u65b0\u7248\u672c \u2713"

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 615
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$600(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    const-string v2, "\u91cd\u65b0\u68c0\u67e5"

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 616
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxUpdateCard;->access$1002(Lcom/termux/app/ux/UxUpdateCard;I)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 625
    :goto_0
    goto :goto_1

    .line 618
    :catchall_0
    move-exception p1

    .line 619
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$700(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    const-string v2, "\u68c0\u67e5\u5931\u8d25\uff1a\u6570\u636e\u89e3\u6790\u5f02\u5e38"

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 620
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$900(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v2, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v2}, Lcom/termux/app/ux/UxUpdateCard;->access$800(Lcom/termux/app/ux/UxUpdateCard;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 621
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$600(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 622
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxUpdateCard;->access$1002(Lcom/termux/app/ux/UxUpdateCard;I)I

    .line 623
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1, v3}, Lcom/termux/app/ux/UxUpdateCard;->access$1102(Lcom/termux/app/ux/UxUpdateCard;Ljava/lang/String;)Ljava/lang/String;

    .line 624
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1, v3}, Lcom/termux/app/ux/UxUpdateCard;->access$1202(Lcom/termux/app/ux/UxUpdateCard;Ljava/lang/String;)Ljava/lang/String;

    .line 626
    :goto_1
    return-void

    .line 579
    :cond_4
    :goto_2
    if-nez p1, :cond_5

    const-string p1, "\u672a\u77e5\u9519\u8bef"

    goto :goto_3

    :cond_5
    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 580
    :goto_3
    iget-object v2, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v2}, Lcom/termux/app/ux/UxUpdateCard;->access$700(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u68c0\u67e5\u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 581
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$900(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v2, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {v2}, Lcom/termux/app/ux/UxUpdateCard;->access$800(Lcom/termux/app/ux/UxUpdateCard;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 582
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1}, Lcom/termux/app/ux/UxUpdateCard;->access$600(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 583
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxUpdateCard;->access$1002(Lcom/termux/app/ux/UxUpdateCard;I)I

    .line 584
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1, v3}, Lcom/termux/app/ux/UxUpdateCard;->access$1102(Lcom/termux/app/ux/UxUpdateCard;Ljava/lang/String;)Ljava/lang/String;

    .line 585
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->this$0:Lcom/termux/app/ux/UxUpdateCard;

    invoke-static {p1, v3}, Lcom/termux/app/ux/UxUpdateCard;->access$1202(Lcom/termux/app/ux/UxUpdateCard;Ljava/lang/String;)Ljava/lang/String;

    .line 586
    return-void
.end method
