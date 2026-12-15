.class Lcom/termux/app/ux/UxBrowserPage$16;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->tabCounter()Landroid/view/View;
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

    .line 894
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 896
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1500(Lcom/termux/app/ux/UxBrowserPage;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 897
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1600(Lcom/termux/app/ux/UxBrowserPage;)V

    goto :goto_0

    .line 899
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1700(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 901
    :goto_0
    return-void
.end method
