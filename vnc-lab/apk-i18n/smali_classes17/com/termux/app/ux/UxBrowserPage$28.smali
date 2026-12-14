.class Lcom/termux/app/ux/UxBrowserPage$28;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->showMoreMenu(Landroid/view/View;)V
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

    .line 1188
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$28;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1190
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$28;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$28;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->access$000(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$1000(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    .line 1191
    return-void
.end method
