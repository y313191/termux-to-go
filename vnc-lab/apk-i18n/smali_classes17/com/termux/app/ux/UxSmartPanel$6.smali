.class Lcom/termux/app/ux/UxSmartPanel$6;
.super Ljava/lang/Object;
.source "UxSmartPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartPanel;->taskMenu(Lcom/termux/app/ux/UxSmartStore$Task;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSmartPanel;

.field final synthetic val$t:Lcom/termux/app/ux/UxSmartStore$Task;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 334
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 337
    const/4 p1, 0x1

    packed-switch p2, :pswitch_data_0

    .line 363
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSmartPanel;->access$1000(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V

    goto/16 :goto_1

    .line 357
    :pswitch_0
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxSmartStore$Task;->fallbackCoord:Z

    xor-int/2addr p1, v0

    iput-boolean p1, p2, Lcom/termux/app/ux/UxSmartStore$Task;->fallbackCoord:Z

    .line 358
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartPanel;->access$300(Lcom/termux/app/ux/UxSmartPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSmartStore;->update(Landroid/content/Context;Lcom/termux/app/ux/UxSmartStore$Task;)V

    .line 359
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    iget-boolean p2, p2, Lcom/termux/app/ux/UxSmartStore$Task;->fallbackCoord:Z

    if-eqz p2, :cond_0

    const-string p2, "\u627e\u4e0d\u5230\u63a7\u4ef6\u65f6\u6309\u5750\u6807\u70b9\u51fb"

    goto :goto_0

    :cond_0
    const-string p2, "\u627e\u4e0d\u5230\u63a7\u4ef6\u5c31\u505c\u6b62"

    :goto_0
    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSmartPanel;->access$900(Lcom/termux/app/ux/UxSmartPanel;Ljava/lang/String;)V

    .line 360
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxSmartPanel;->reload()V

    .line 361
    goto :goto_1

    .line 351
    :pswitch_1
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    iget v0, v0, Lcom/termux/app/ux/UxSmartStore$Task;->timeout:I

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxSmartPanel;->access$800(Lcom/termux/app/ux/UxSmartPanel;I)I

    move-result p2

    iput p2, p1, Lcom/termux/app/ux/UxSmartStore$Task;->timeout:I

    .line 352
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartPanel;->access$300(Lcom/termux/app/ux/UxSmartPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSmartStore;->update(Landroid/content/Context;Lcom/termux/app/ux/UxSmartStore$Task;)V

    .line 353
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u7b49\u5f85\u8d85\u65f6\u6539\u4e3a "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    iget v0, v0, Lcom/termux/app/ux/UxSmartStore$Task;->timeout:I

    int-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "s"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSmartPanel;->access$900(Lcom/termux/app/ux/UxSmartPanel;Ljava/lang/String;)V

    .line 354
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxSmartPanel;->reload()V

    .line 355
    goto :goto_1

    .line 348
    :pswitch_2
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSmartPanel;->access$700(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V

    .line 349
    goto :goto_1

    .line 345
    :pswitch_3
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSmartPanel;->access$600(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V

    .line 346
    goto :goto_1

    .line 342
    :pswitch_4
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-static {p2, v0, p1}, Lcom/termux/app/ux/UxSmartPanel;->access$500(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;Z)V

    .line 343
    goto :goto_1

    .line 339
    :pswitch_5
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$6;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$6;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/termux/app/ux/UxSmartPanel;->access$500(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;Z)V

    .line 340
    nop

    .line 366
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
