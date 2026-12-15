.class Lcom/termux/app/ux/UxBrowserPage$15;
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

    .line 873
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$15;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 875
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$15;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1400(Lcom/termux/app/ux/UxBrowserPage;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 876
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$15;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1500(Lcom/termux/app/ux/UxBrowserPage;)V

    goto :goto_0

    .line 878
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$15;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1600(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 880
    :goto_0
    return-void
.end method
