.class Lcom/termux/app/ux/UxBrowserPages$25;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->showSettings(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$close:Ljava/lang/Runnable;

.field final synthetic val$p:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 595
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$25;->val$p:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$25;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPages$25;->val$close:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 597
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$25;->val$p:Landroid/content/SharedPreferences;

    const/4 v0, 0x1

    const-string v1, "restore_tabs"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 598
    xor-int/lit8 v0, p1, 0x1

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPages$25;->val$p:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 599
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$25;->val$act:Landroid/app/Activity;

    if-nez p1, :cond_0

    const-string p1, "\u4e0b\u6b21\u542f\u52a8\u5c06\u6062\u590d\u6807\u7b7e\u9875"

    goto :goto_0

    :cond_0
    const-string p1, "\u4e0b\u6b21\u542f\u52a8\u4e0d\u6062\u590d\u6807\u7b7e\u9875"

    :goto_0
    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 600
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 601
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$25;->val$close:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 602
    return-void
.end method
