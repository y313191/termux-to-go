.class Lcom/termux/app/ux/UxBrowserPage$2$1;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$2;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$2;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$2$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 151
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$2$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$2;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$2;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->selectAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 153
    goto :goto_0

    .line 152
    :catchall_0
    move-exception v0

    .line 154
    :goto_0
    return-void
.end method
