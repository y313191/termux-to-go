.class Lcom/termux/app/ux/UxFilesView$Adapter$1;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView$Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxFilesView$Adapter;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView$Adapter;)V
    .locals 0

    .line 2042
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$Adapter$1;->this$1:Lcom/termux/app/ux/UxFilesView$Adapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2044
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    .line 2045
    instance-of v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;

    if-eqz v0, :cond_0

    .line 2046
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$Adapter$1;->this$1:Lcom/termux/app/ux/UxFilesView$Adapter;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    check-cast p1, Lcom/termux/app/ux/UxFilesView$Entry;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxFilesView;->access$2200(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 2048
    :cond_0
    return-void
.end method
