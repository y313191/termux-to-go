.class Lcom/termux/app/ux/UxBrowserPages$16;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->showDownloads(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$live:Lcom/termux/app/ux/UxDownloader$Listener;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxDownloader$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 370
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$16;->val$live:Lcom/termux/app/ux/UxDownloader$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 372
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 375
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$16;->val$live:Lcom/termux/app/ux/UxDownloader$Listener;

    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->removeListener(Lcom/termux/app/ux/UxDownloader$Listener;)V

    .line 376
    return-void
.end method
