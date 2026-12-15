.class Lcom/termux/app/ux/UxBrowserPages$11;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->fillHistory(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$close:Ljava/lang/Runnable;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 278
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$11;->val$url:Ljava/lang/String;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$11;->val$close:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 280
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$11;->val$url:Ljava/lang/String;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->requestOpenUrl(Ljava/lang/String;)V

    .line 281
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$11;->val$close:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 282
    return-void
.end method
