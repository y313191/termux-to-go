.class Lcom/termux/app/ux/UxBrowserPage$32;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lcom/termux/app/ux/UxDialog$RowClick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->showTabs()V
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

    .line 1515
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$32;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/app/Dialog;I)V
    .locals 0

    .line 1517
    if-ltz p2, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$32;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2300(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p2, p1, :cond_0

    .line 1518
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$32;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$3200(Lcom/termux/app/ux/UxBrowserPage;I)V

    .line 1520
    :cond_0
    return-void
.end method
