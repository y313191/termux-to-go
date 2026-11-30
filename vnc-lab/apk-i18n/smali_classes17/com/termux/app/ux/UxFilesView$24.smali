.class Lcom/termux/app/ux/UxFilesView$24;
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

    .line 1400
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$24;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$24;->val$key:[I

    iput-object p3, p0, Lcom/termux/app/ux/UxFilesView$24;->val$asc:[Z

    iput-object p4, p0, Lcom/termux/app/ux/UxFilesView$24;->val$hidden:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1402
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$24;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$24;->val$key:[I

    const/4 v0, 0x0

    aget p2, p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$3402(Lcom/termux/app/ux/UxFilesView;I)I

    .line 1403
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$24;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$24;->val$asc:[Z

    aget-boolean p2, p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$3502(Lcom/termux/app/ux/UxFilesView;Z)Z

    .line 1404
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$24;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$24;->val$hidden:[Z

    aget-boolean p2, p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$2602(Lcom/termux/app/ux/UxFilesView;Z)Z

    .line 1405
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$24;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$2700(Lcom/termux/app/ux/UxFilesView;)V

    .line 1406
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$24;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$1100(Lcom/termux/app/ux/UxFilesView;Z)V

    .line 1407
    return-void
.end method
