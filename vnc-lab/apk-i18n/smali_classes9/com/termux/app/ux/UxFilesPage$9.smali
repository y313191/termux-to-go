.class Lcom/termux/app/ux/UxFilesPage$9;
.super Ljava/lang/Object;
.source "UxFilesPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesPage;->renderCrumbs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesPage;

.field final synthetic val$target:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 672
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage$9;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesPage$9;->val$target:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 674
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage$9;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$9;->val$target:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesPage;->access$600(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)V

    return-void
.end method
