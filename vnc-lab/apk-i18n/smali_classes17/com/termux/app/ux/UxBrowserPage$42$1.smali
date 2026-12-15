.class Lcom/termux/app/ux/UxBrowserPage$42$1;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$42;->accept(Lorg/mozilla/geckoview/GeckoSession$FinderResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$42;

.field final synthetic val$r:Lorg/mozilla/geckoview/GeckoSession$FinderResult;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$42;Lorg/mozilla/geckoview/GeckoSession$FinderResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2205
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$42;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->val$r:Lorg/mozilla/geckoview/GeckoSession$FinderResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2207
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$42;

    iget v0, v0, Lcom/termux/app/ux/UxBrowserPage$42;->val$seq:I

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$42;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->access$4800(Lcom/termux/app/ux/UxBrowserPage;)I

    move-result v1

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$42;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$4900(Lcom/termux/app/ux/UxBrowserPage;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$42;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$5000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 2210
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->val$r:Lorg/mozilla/geckoview/GeckoSession$FinderResult;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->val$r:Lorg/mozilla/geckoview/GeckoSession$FinderResult;

    iget-boolean v0, v0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->found:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->val$r:Lorg/mozilla/geckoview/GeckoSession$FinderResult;

    iget v0, v0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->total:I

    if-lez v0, :cond_1

    .line 2211
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->val$r:Lorg/mozilla/geckoview/GeckoSession$FinderResult;

    iget v0, v0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->current:I

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->val$r:Lorg/mozilla/geckoview/GeckoSession$FinderResult;

    iget v1, v1, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->total:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 2212
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$42;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->access$5000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->val$r:Lorg/mozilla/geckoview/GeckoSession$FinderResult;

    iget v2, v2, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->total:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2213
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$42;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$5000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$42;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->access$5100(Lcom/termux/app/ux/UxBrowserPage;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2214
    goto :goto_0

    .line 2215
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$42;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$5000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "0/0"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2216
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$42$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$42;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$42;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$5000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/TextView;

    move-result-object v0

    const v1, -0x26acb1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2218
    :goto_0
    return-void

    .line 2208
    :cond_2
    :goto_1
    return-void
.end method
