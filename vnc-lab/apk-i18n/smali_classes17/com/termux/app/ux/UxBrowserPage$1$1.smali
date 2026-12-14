.class Lcom/termux/app/ux/UxBrowserPage$1$1;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$1;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$1;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$1;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$1$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 158
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$1$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$1;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$1$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$1;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 159
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$1$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$1;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->selectAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 162
    :cond_0
    goto :goto_0

    .line 161
    :catchall_0
    move-exception v0

    .line 163
    :goto_0
    return-void
.end method
