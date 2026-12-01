.class Lcom/termux/app/ux/UxSmartFlow$2;
.super Ljava/lang/Object;
.source "UxSmartFlow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxSmartFlow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSmartFlow;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSmartFlow;)V
    .locals 0

    .line 631
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 634
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$400(Lcom/termux/app/ux/UxSmartFlow;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$500(Lcom/termux/app/ux/UxSmartFlow;)Lcom/termux/app/ux/UxSmartStore$Task;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 637
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$600(Lcom/termux/app/ux/UxSmartFlow;)I

    move-result v0

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v1}, Lcom/termux/app/ux/UxSmartFlow;->access$500(Lcom/termux/app/ux/UxSmartFlow;)Lcom/termux/app/ux/UxSmartStore$Task;

    move-result-object v1

    iget-object v1, v1, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_2

    .line 638
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$708(Lcom/termux/app/ux/UxSmartFlow;)I

    .line 639
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSmartFlow;->access$602(Lcom/termux/app/ux/UxSmartFlow;I)I

    .line 640
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$800(Lcom/termux/app/ux/UxSmartFlow;)I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$700(Lcom/termux/app/ux/UxSmartFlow;)I

    move-result v0

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v1}, Lcom/termux/app/ux/UxSmartFlow;->access$800(Lcom/termux/app/ux/UxSmartFlow;)I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 641
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$500(Lcom/termux/app/ux/UxSmartFlow;)Lcom/termux/app/ux/UxSmartStore$Task;

    move-result-object v0

    iget-object v0, v0, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    .line 642
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxSmartFlow;->stopPlay()V

    .line 643
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u4efb\u52a1\u5b8c\u6210\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxSmartFlow;->access$900(Lcom/termux/app/ux/UxSmartFlow;Ljava/lang/String;)V

    .line 644
    return-void

    .line 646
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7b2c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v2}, Lcom/termux/app/ux/UxSmartFlow;->access$700(Lcom/termux/app/ux/UxSmartFlow;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u8f6e"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSmartFlow;->access$1000(Lcom/termux/app/ux/UxSmartFlow;Ljava/lang/String;)V

    .line 648
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$500(Lcom/termux/app/ux/UxSmartFlow;)Lcom/termux/app/ux/UxSmartStore$Task;

    move-result-object v0

    iget-object v0, v0, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v1}, Lcom/termux/app/ux/UxSmartFlow;->access$600(Lcom/termux/app/ux/UxSmartFlow;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxSmartStore$Step;

    .line 649
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8fd0\u884c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v3}, Lcom/termux/app/ux/UxSmartFlow;->access$600(Lcom/termux/app/ux/UxSmartFlow;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v3}, Lcom/termux/app/ux/UxSmartFlow;->access$500(Lcom/termux/app/ux/UxSmartFlow;)Lcom/termux/app/ux/UxSmartStore$Task;

    move-result-object v3

    iget-object v3, v3, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSmartStore$Step;->describe()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxSmartFlow;->access$1000(Lcom/termux/app/ux/UxSmartFlow;Ljava/lang/String;)V

    .line 650
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-object v4, p0, Lcom/termux/app/ux/UxSmartFlow$2;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v4, v0}, Lcom/termux/app/ux/UxSmartFlow;->access$1100(Lcom/termux/app/ux/UxSmartFlow;Lcom/termux/app/ux/UxSmartStore$Step;)I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v2, v4

    invoke-static {v1, v0, v2, v3}, Lcom/termux/app/ux/UxSmartFlow;->access$1200(Lcom/termux/app/ux/UxSmartFlow;Lcom/termux/app/ux/UxSmartStore$Step;J)V

    .line 651
    return-void

    .line 635
    :cond_3
    :goto_0
    return-void
.end method
