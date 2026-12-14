.class Lcom/termux/app/ux/UxFilesView$5;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->addCrumbs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 597
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$5;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 599
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$5;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$500(Lcom/termux/app/ux/UxFilesView;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 600
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$5;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$5;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$600(Lcom/termux/app/ux/UxFilesView;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesView;->access$700(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)V

    goto :goto_0

    .line 602
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$5;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string v0, "\u5df2\u7ecf\u5728\u6700\u4e0a\u5c42\u4e86"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 604
    :goto_0
    return-void
.end method
