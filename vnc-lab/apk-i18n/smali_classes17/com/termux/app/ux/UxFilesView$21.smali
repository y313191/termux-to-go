.class Lcom/termux/app/ux/UxFilesView$21;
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

.field final synthetic val$idx:I

.field final synthetic val$kChips:[Landroid/widget/TextView;

.field final synthetic val$key:[I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;[II[Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1343
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$21;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$21;->val$key:[I

    iput p3, p0, Lcom/termux/app/ux/UxFilesView$21;->val$idx:I

    iput-object p4, p0, Lcom/termux/app/ux/UxFilesView$21;->val$kChips:[Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1345
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$21;->val$key:[I

    iget v0, p0, Lcom/termux/app/ux/UxFilesView$21;->val$idx:I

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 1346
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$21;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$21;->val$kChips:[Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView$21;->val$key:[I

    aget v1, v2, v1

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$3300(Lcom/termux/app/ux/UxFilesView;[Landroid/widget/TextView;I)V

    .line 1347
    return-void
.end method
