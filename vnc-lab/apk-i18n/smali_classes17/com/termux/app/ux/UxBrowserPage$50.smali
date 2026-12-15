.class Lcom/termux/app/ux/UxBrowserPage$50;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;

.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$dlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2218
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$50;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$50;->val$dlg:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$50;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 2221
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$50;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2223
    goto :goto_0

    .line 2222
    :catchall_0
    move-exception p1

    .line 2225
    :goto_0
    :try_start_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$50;->val$action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2227
    goto :goto_1

    .line 2226
    :catchall_1
    move-exception p1

    .line 2228
    :goto_1
    return-void
.end method
