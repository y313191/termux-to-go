.class Lcom/termux/app/ux/UxClickService$2;
.super Ljava/lang/Object;
.source "UxClickService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxClickService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickService;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 493
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 496
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$500(Lcom/termux/app/ux/UxClickService;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 502
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 506
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    .line 507
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v1

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 510
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v2}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 511
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v2}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object v2

    invoke-virtual {v2}, Lcom/termux/app/ux/UxClickOverlay;->getMarkerX()I

    move-result v2

    .line 512
    iget-object v3, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v3}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object v3

    invoke-virtual {v3}, Lcom/termux/app/ux/UxClickOverlay;->getMarkerY()I

    move-result v3

    .line 513
    if-ltz v2, :cond_2

    if-ltz v3, :cond_2

    .line 514
    nop

    .line 515
    move v0, v2

    move v1, v3

    .line 518
    :cond_2
    if-ltz v0, :cond_5

    if-gez v1, :cond_3

    goto :goto_0

    .line 522
    :cond_3
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    const/4 v3, 0x0

    invoke-static {v2, v0, v1, v3}, Lcom/termux/app/ux/UxClickService;->access$100(Lcom/termux/app/ux/UxClickService;IILjava/lang/Runnable;)Z

    .line 523
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$608(Lcom/termux/app/ux/UxClickService;)I

    .line 524
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iget-boolean v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$600(Lcom/termux/app/ux/UxClickService;)I

    move-result v0

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v1

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    if-lt v0, v1, :cond_4

    .line 525
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 526
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6267\u884c\u5b8c\u6210\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v2}, Lcom/termux/app/ux/UxClickService;->access$600(Lcom/termux/app/ux/UxClickService;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6b21"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxClickService;->access$700(Lcom/termux/app/ux/UxClickService;Ljava/lang/String;)V

    .line 527
    return-void

    .line 529
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$800(Lcom/termux/app/ux/UxClickService;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v1

    iget-wide v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    const-wide/16 v3, 0x32

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 530
    return-void

    .line 519
    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 520
    return-void

    .line 503
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$2;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 504
    return-void

    .line 497
    :cond_7
    :goto_2
    return-void
.end method
