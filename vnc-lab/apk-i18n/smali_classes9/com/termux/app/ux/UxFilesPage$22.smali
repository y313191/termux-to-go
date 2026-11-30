.class Lcom/termux/app/ux/UxFilesPage$22;
.super Ljava/lang/Object;
.source "UxFilesPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$asc:[Z

.field final synthetic val$hidden:[Z

.field final synthetic val$key:[I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesPage;[I[Z[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1274
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage$22;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesPage$22;->val$key:[I

    iput-object p3, p0, Lcom/termux/app/ux/UxFilesPage$22;->val$asc:[Z

    iput-object p4, p0, Lcom/termux/app/ux/UxFilesPage$22;->val$hidden:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1276
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$22;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage$22;->val$key:[I

    const/4 v0, 0x0

    aget p2, p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesPage;->access$3102(Lcom/termux/app/ux/UxFilesPage;I)I

    .line 1277
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$22;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage$22;->val$asc:[Z

    aget-boolean p2, p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesPage;->access$3202(Lcom/termux/app/ux/UxFilesPage;Z)Z

    .line 1278
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$22;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage$22;->val$hidden:[Z

    aget-boolean p2, p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesPage;->access$3302(Lcom/termux/app/ux/UxFilesPage;Z)Z

    .line 1279
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$22;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->access$3400(Lcom/termux/app/ux/UxFilesPage;)V

    .line 1280
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$22;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesPage;->access$1000(Lcom/termux/app/ux/UxFilesPage;Z)V

    return-void
.end method
