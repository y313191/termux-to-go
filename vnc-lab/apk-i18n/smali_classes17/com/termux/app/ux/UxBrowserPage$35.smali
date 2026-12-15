.class Lcom/termux/app/ux/UxBrowserPage$35;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->buildTabSheet(Landroid/content/Context;)Landroid/widget/FrameLayout;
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

    .line 1794
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$35;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1796
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$35;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1400(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1797
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$35;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$3200(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    .line 1798
    return-void
.end method
