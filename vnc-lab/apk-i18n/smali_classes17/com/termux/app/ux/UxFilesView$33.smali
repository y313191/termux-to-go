.class Lcom/termux/app/ux/UxFilesView$33;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->sortDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$aChips:[Landroid/widget/TextView;

.field final synthetic val$asc:[Z

.field final synthetic val$value:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;[ZZ[Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1837
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$33;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$33;->val$asc:[Z

    iput-boolean p3, p0, Lcom/termux/app/ux/UxFilesView$33;->val$value:Z

    iput-object p4, p0, Lcom/termux/app/ux/UxFilesView$33;->val$aChips:[Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1839
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$33;->val$asc:[Z

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesView$33;->val$value:Z

    aput-boolean v1, p1, v0

    .line 1840
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$33;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$33;->val$aChips:[Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesView$33;->val$value:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$4500(Lcom/termux/app/ux/UxFilesView;[Landroid/widget/TextView;I)V

    .line 1841
    return-void
.end method
