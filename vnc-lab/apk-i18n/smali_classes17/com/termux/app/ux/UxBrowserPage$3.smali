.class Lcom/termux/app/ux/UxBrowserPage$3;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 471
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$3;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 473
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$3;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$200(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 474
    return v0

    .line 476
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_1

    .line 477
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$3;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$3;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->access$200(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/EditText;->hasFocus()Z

    move-result p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$402(Lcom/termux/app/ux/UxBrowserPage;Z)Z

    .line 478
    return v0

    .line 484
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_3

    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$3;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$400(Lcom/termux/app/ux/UxBrowserPage;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 485
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$3;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$100(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;

    move-result-object p1

    .line 486
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "about:blank"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 487
    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$3;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->access$200(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 488
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$3;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$200(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->selectAll()V

    goto :goto_0

    .line 490
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$3;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$200(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 493
    :cond_3
    :goto_0
    return v0
.end method
