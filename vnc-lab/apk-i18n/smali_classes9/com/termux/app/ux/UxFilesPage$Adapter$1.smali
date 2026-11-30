.class Lcom/termux/app/ux/UxFilesPage$Adapter$1;
.super Ljava/lang/Object;
.source "UxFilesPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesPage$Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxFilesPage$Adapter;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesPage$Adapter;)V
    .locals 0

    .line 1441
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage$Adapter$1;->this$1:Lcom/termux/app/ux/UxFilesPage$Adapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1443
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    .line 1444
    instance-of v0, p1, Lcom/termux/app/ux/UxFilesPage$Entry;

    if-eqz v0, :cond_0

    .line 1445
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$Adapter$1;->this$1:Lcom/termux/app/ux/UxFilesPage$Adapter;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    check-cast p1, Lcom/termux/app/ux/UxFilesPage$Entry;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxFilesPage;->access$1400(Lcom/termux/app/ux/UxFilesPage;Lcom/termux/app/ux/UxFilesPage$Entry;)V

    :cond_0
    return-void
.end method
