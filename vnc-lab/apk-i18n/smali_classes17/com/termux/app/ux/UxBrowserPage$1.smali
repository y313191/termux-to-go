.class Lcom/termux/app/ux/UxBrowserPage$1;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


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

    .line 209
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$1;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    .line 211
    if-eqz p2, :cond_1

    .line 212
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$1;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$000(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;

    move-result-object p1

    .line 213
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    const-string p2, "about:blank"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 214
    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$1;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->access$100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 215
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$1;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->selectAll()V

    goto :goto_0

    .line 217
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$1;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 219
    :goto_0
    goto :goto_1

    .line 220
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$1;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$200(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 222
    :goto_1
    return-void
.end method
