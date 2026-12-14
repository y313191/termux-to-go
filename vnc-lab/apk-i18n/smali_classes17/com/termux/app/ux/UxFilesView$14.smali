.class Lcom/termux/app/ux/UxFilesView$14;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 770
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$14;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 772
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$14;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$1800(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/termux/app/ux/UxFilesView$Entry;

    .line 773
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$14;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2}, Lcom/termux/app/ux/UxFilesView;->access$1900(Lcom/termux/app/ux/UxFilesView;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 774
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$14;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxFilesView;->access$2000(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V

    goto :goto_0

    .line 776
    :cond_0
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$14;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxFilesView;->access$2100(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 778
    :goto_0
    return-void
.end method
