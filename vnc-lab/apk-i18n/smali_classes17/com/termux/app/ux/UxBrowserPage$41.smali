.class Lcom/termux/app/ux/UxBrowserPage$41;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->startFind()V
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

    .line 2142
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$41;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2145
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$41;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "input_method"

    .line 2146
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 2147
    if-eqz v0, :cond_0

    .line 2148
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$41;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->access$4700(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2151
    :cond_0
    goto :goto_0

    .line 2150
    :catchall_0
    move-exception v0

    .line 2152
    :goto_0
    return-void
.end method
