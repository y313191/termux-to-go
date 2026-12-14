.class Lcom/termux/app/ux/UxBrowserPage$7;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 264
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$7;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 266
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$7;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$7;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$800(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$900(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    .line 267
    return-void
.end method
