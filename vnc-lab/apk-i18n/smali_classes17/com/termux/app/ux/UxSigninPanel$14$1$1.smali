.class Lcom/termux/app/ux/UxSigninPanel$14$1$1;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel$14$1;->line(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel$14$1;)V
    .locals 0

    .line 718
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 721
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$token:I

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v1, v1, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v1, v1, Lcom/termux/app/ux/UxSigninPanel$14;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v1}, Lcom/termux/app/ux/UxSigninPanel;->access$1700(Lcom/termux/app/ux/UxSigninPanel;)I

    move-result v1

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$body:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 722
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$body:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v1, v1, Lcom/termux/app/ux/UxSigninPanel$14$1;->val$all:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 723
    nop

    .line 724
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v2, v2, Lcom/termux/app/ux/UxSigninPanel$14$1;->val$all:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 725
    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v2, v2, Lcom/termux/app/ux/UxSigninPanel$14$1;->val$all:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_0

    .line 726
    add-int/lit8 v1, v1, 0x1

    .line 724
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 729
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    const/high16 v2, 0x43a00000    # 320.0f

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxSigninPanel;->access$1800(Lcom/termux/app/ux/UxSigninPanel;F)I

    move-result v0

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v2, v2, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v2, v2, Lcom/termux/app/ux/UxSigninPanel$14;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxSigninPanel;->access$1800(Lcom/termux/app/ux/UxSigninPanel;F)I

    move-result v2

    iget-object v3, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v3, v3, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v3, v3, Lcom/termux/app/ux/UxSigninPanel$14;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxSigninPanel;->access$1800(Lcom/termux/app/ux/UxSigninPanel;F)I

    move-result v3

    mul-int v1, v1, v3

    add-int/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 730
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v1, v1, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v1, v1, Lcom/termux/app/ux/UxSigninPanel$14;->val$slp:Landroid/widget/LinearLayout$LayoutParams;

    iget v1, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    if-eq v1, v0, :cond_2

    .line 731
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v1, v1, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v1, v1, Lcom/termux/app/ux/UxSigninPanel$14;->val$slp:Landroid/widget/LinearLayout$LayoutParams;

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 732
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$bodyScroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v1, v1, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v1, v1, Lcom/termux/app/ux/UxSigninPanel$14;->val$slp:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 734
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$bodyScroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/termux/app/ux/UxSigninPanel$14$1$1$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSigninPanel$14$1$1$1;-><init>(Lcom/termux/app/ux/UxSigninPanel$14$1$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 741
    :cond_3
    return-void
.end method
