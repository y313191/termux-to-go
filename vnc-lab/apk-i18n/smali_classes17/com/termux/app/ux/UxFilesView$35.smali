.class Lcom/termux/app/ux/UxFilesView$35;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$asc:[Z

.field final synthetic val$hidden:[Z

.field final synthetic val$key:[I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;[I[Z[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1872
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$35;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$35;->val$key:[I

    iput-object p3, p0, Lcom/termux/app/ux/UxFilesView$35;->val$asc:[Z

    iput-object p4, p0, Lcom/termux/app/ux/UxFilesView$35;->val$hidden:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1874
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$35;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$35;->val$key:[I

    const/4 v0, 0x0

    aget p2, p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$4602(Lcom/termux/app/ux/UxFilesView;I)I

    .line 1875
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$35;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$35;->val$asc:[Z

    aget-boolean p2, p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$4702(Lcom/termux/app/ux/UxFilesView;Z)Z

    .line 1876
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$35;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$35;->val$hidden:[Z

    aget-boolean p2, p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$3302(Lcom/termux/app/ux/UxFilesView;Z)Z

    .line 1877
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$35;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$3400(Lcom/termux/app/ux/UxFilesView;)V

    .line 1878
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$35;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$1600(Lcom/termux/app/ux/UxFilesView;Z)V

    .line 1879
    return-void
.end method
