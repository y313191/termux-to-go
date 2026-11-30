.class Lcom/termux/app/ux/UxFilesPage$4;
.super Ljava/lang/Object;
.source "UxFilesPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesPage;->addCrumbs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesPage;)V
    .locals 0

    .line 470
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage$4;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 472
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$4;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$400(Lcom/termux/app/ux/UxFilesPage;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 473
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$4;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$500(Lcom/termux/app/ux/UxFilesPage;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesPage;->access$600(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)V

    return-void

    .line 475
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$4;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const-string v0, "\u5df2\u7ecf\u5728\u6700\u4e0a\u5c42\u4e86"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesPage;->access$700(Lcom/termux/app/ux/UxFilesPage;Ljava/lang/String;)V

    return-void
.end method
