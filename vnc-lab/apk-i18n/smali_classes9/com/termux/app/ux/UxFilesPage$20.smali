.class Lcom/termux/app/ux/UxFilesPage$20;
.super Ljava/lang/Object;
.source "UxFilesPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesPage;->sortDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesPage;

.field final synthetic val$aChips:[Landroid/widget/TextView;

.field final synthetic val$asc:[Z

.field final synthetic val$value:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesPage;[ZZ[Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1239
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage$20;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesPage$20;->val$asc:[Z

    iput-boolean p3, p0, Lcom/termux/app/ux/UxFilesPage$20;->val$value:Z

    iput-object p4, p0, Lcom/termux/app/ux/UxFilesPage$20;->val$aChips:[Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1241
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$20;->val$asc:[Z

    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesPage$20;->val$value:Z

    const/4 v1, 0x0

    aput-boolean v0, p1, v1

    .line 1242
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$20;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage$20;->val$aChips:[Landroid/widget/TextView;

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v1, v0}, Lcom/termux/app/ux/UxFilesPage;->access$3000(Lcom/termux/app/ux/UxFilesPage;[Landroid/widget/TextView;I)V

    return-void
.end method
