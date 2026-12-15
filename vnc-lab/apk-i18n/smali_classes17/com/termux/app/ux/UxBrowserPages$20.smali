.class Lcom/termux/app/ux/UxBrowserPages$20;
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
.method constructor <init>(Landroid/content/SharedPreferences;Ljava/lang/Runnable;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 451
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$p:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$close:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 453
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$p:Landroid/content/SharedPreferences;

    const-string v0, "incognito"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 454
    xor-int/lit8 v2, p1, 0x1

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$p:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 455
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$close:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 456
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    if-nez p1, :cond_0

    const-string p1, "\u5df2\u5f00\u542f\u65e0\u75d5"

    goto :goto_0

    :cond_0
    const-string p1, "\u5df2\u5173\u95ed\u65e0\u75d5"

    :goto_0
    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 457
    return-void
.end method
