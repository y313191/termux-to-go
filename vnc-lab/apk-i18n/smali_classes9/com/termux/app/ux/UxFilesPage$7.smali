.class Lcom/termux/app/ux/UxFilesPage$7;
.super Ljava/lang/Object;
.source "UxFilesPage.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesPage;->addList()V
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

    .line 563
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage$7;->this$0:Lcom/termux/app/ux/UxFilesPage;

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

    .line 565
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$7;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$1200(Lcom/termux/app/ux/UxFilesPage;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/termux/app/ux/UxFilesPage$Entry;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesPage;->access$1300(Lcom/termux/app/ux/UxFilesPage;Lcom/termux/app/ux/UxFilesPage$Entry;)V

    return-void
.end method
