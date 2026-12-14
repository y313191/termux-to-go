.class Lcom/termux/app/ux/UxBrowserPages$3$1;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPages$3;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPages$3;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$3$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 162
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$3$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$3;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$3;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPages;->access$400(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "items"

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 163
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$3$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$3;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$3;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$3$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$3;

    iget-object p2, p2, Lcom/termux/app/ux/UxBrowserPages$3;->val$listHost:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$3$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$3;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPages$3;->val$close:Ljava/lang/Runnable;

    const-string v1, ""

    invoke-static {p1, p2, v0, v1}, Lcom/termux/app/ux/UxBrowserPages;->access$100(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 164
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$3$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$3;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$3;->val$act:Landroid/app/Activity;

    const-string p2, "\u5df2\u6e05\u7a7a\u4e66\u7b7e"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 165
    return-void
.end method
