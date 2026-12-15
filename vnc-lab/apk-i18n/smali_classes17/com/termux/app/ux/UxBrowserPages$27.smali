.class Lcom/termux/app/ux/UxBrowserPages$27;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->titleBar(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$close:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 662
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$27;->val$close:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 664
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$27;->val$close:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 665
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$27;->val$close:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 667
    :cond_0
    return-void
.end method
