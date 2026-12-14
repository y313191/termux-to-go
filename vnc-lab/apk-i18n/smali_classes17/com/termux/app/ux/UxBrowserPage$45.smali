.class Lcom/termux/app/ux/UxBrowserPage$45;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->showDownloadsLegacy()V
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

    .line 1939
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$45;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1942
    invoke-static {}, Lcom/termux/app/ux/UxDownloader;->clearFinished()V

    .line 1943
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$45;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string p2, "\u5df2\u6e05\u7a7a"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1944
    return-void
.end method
