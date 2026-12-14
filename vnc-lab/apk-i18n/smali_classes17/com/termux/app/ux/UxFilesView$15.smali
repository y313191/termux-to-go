.class Lcom/termux/app/ux/UxFilesView$15;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->addList()V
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

    .line 780
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$15;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 782
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$15;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$1800(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/termux/app/ux/UxFilesView$Entry;

    .line 783
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$15;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2}, Lcom/termux/app/ux/UxFilesView;->access$1900(Lcom/termux/app/ux/UxFilesView;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 784
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$15;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxFilesView;->access$2000(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V

    goto :goto_0

    .line 786
    :cond_0
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$15;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxFilesView;->access$2200(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 788
    :goto_0
    const/4 p1, 0x1

    return p1
.end method
