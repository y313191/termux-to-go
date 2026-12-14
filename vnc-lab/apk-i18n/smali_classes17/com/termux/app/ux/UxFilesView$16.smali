.class Lcom/termux/app/ux/UxFilesView$16;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->renderCrumbs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$target:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 891
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$16;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$16;->val$target:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 893
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$16;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$16;->val$target:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesView;->access$700(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)V

    .line 894
    return-void
.end method
