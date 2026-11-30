.class Lcom/termux/app/ux/UxAutoClickerPanel$18;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;->openSingleSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

.field final synthetic val$count:Landroid/widget/EditText;

.field final synthetic val$forever:[Z

.field final synthetic val$interval:Landroid/widget/EditText;

.field final synthetic val$useMs:[Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutoClickerPanel;Landroid/widget/EditText;[ZLandroid/widget/EditText;[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 661
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->val$interval:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->val$useMs:[Z

    iput-object p4, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->val$count:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->val$forever:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    .line 664
    nop

    .line 666
    const-wide/high16 p1, 0x3ff0000000000000L    # 1.0

    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->val$interval:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 668
    goto :goto_0

    .line 667
    :catchall_0
    move-exception v0

    move-wide v0, p1

    .line 669
    :goto_0
    const-wide/16 v2, 0x0

    cmpg-double v4, v0, v2

    if-gtz v4, :cond_0

    .line 670
    goto :goto_1

    .line 669
    :cond_0
    move-wide p1, v0

    .line 672
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->val$useMs:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_1

    goto :goto_2

    :cond_1
    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double p1, p1, v2

    :goto_2
    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    .line 673
    const-wide/16 v2, 0xa

    cmp-long v0, p1, v2

    if-gez v0, :cond_2

    .line 674
    move-wide p1, v2

    .line 676
    :cond_2
    const-wide/32 v2, 0x36ee80

    cmp-long v0, p1, v2

    if-lez v0, :cond_3

    .line 677
    move-wide p1, v2

    .line 679
    :cond_3
    nop

    .line 681
    const/4 v0, 0x1

    :try_start_1
    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->val$count:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 683
    goto :goto_3

    .line 682
    :catchall_1
    move-exception v2

    const/4 v2, 0x1

    .line 684
    :goto_3
    if-gtz v2, :cond_4

    .line 685
    goto :goto_4

    .line 684
    :cond_4
    move v0, v2

    .line 687
    :goto_4
    const v2, 0x1869f

    if-le v0, v2, :cond_5

    .line 688
    const v0, 0x1869f

    .line 690
    :cond_5
    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$800(Lcom/termux/app/ux/UxAutoClickerPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v2

    .line 691
    iput-wide p1, v2, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    .line 692
    iget-object v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->val$useMs:[Z

    aget-boolean v3, v3, v1

    iput-boolean v3, v2, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    .line 693
    iget-object v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->val$forever:[Z

    aget-boolean v3, v3, v1

    iput-boolean v3, v2, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    .line 694
    iput v0, v2, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    .line 695
    iget-object v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$800(Lcom/termux/app/ux/UxAutoClickerPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 696
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v2

    .line 697
    if-eqz v2, :cond_6

    .line 698
    iget-object v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->val$useMs:[Z

    aget-boolean v3, v3, v1

    invoke-virtual {v2, p1, p2, v3}, Lcom/termux/app/ux/UxClickService;->applyInterval(JZ)V

    .line 699
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->val$forever:[Z

    aget-boolean p1, p1, v1

    invoke-virtual {v2, p1, v0}, Lcom/termux/app/ux/UxClickService;->applySingleLoop(ZI)V

    .line 701
    :cond_6
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$18;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$000(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    .line 702
    return-void
.end method
