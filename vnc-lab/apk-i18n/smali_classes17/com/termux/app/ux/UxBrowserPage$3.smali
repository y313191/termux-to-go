.class Lcom/termux/app/ux/UxBrowserPage$3;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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

    .line 249
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$3;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 251
    const/4 p1, 0x2

    if-eq p2, p1, :cond_1

    if-eqz p3, :cond_0

    .line 252
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 p2, 0x42

    if-ne p1, p2, :cond_0

    goto :goto_0

    .line 256
    :cond_0
    const/4 p1, 0x0

    return p1

    .line 253
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$3;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$400(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 254
    const/4 p1, 0x1

    return p1
.end method
