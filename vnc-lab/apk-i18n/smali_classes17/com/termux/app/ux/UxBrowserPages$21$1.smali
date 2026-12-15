.class Lcom/termux/app/ux/UxBrowserPages$21$1;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages$21;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPages$21;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPages$21;)V
    .locals 0

    .line 467
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$21$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 469
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$21$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$21;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$21;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPages;->access$1200(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "items"

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 470
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$21$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$21;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$21;->val$act:Landroid/app/Activity;

    const-string p2, "\u5df2\u6e05\u9664\u5386\u53f2\u8bb0\u5f55"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 471
    return-void
.end method
