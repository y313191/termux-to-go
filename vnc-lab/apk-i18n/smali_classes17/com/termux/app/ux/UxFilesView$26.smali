.class Lcom/termux/app/ux/UxFilesView$26;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->confirmPaste()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$dir:Ljava/io/File;

.field final synthetic val$move:Z

.field final synthetic val$sources:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;Ljava/io/File;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1506
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$26;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$26;->val$sources:Ljava/util/List;

    iput-object p3, p0, Lcom/termux/app/ux/UxFilesView$26;->val$dir:Ljava/io/File;

    iput-boolean p4, p0, Lcom/termux/app/ux/UxFilesView$26;->val$move:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1508
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$26;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$26;->val$sources:Ljava/util/List;

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$26;->val$dir:Ljava/io/File;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesView$26;->val$move:Z

    invoke-static {p1, p2, v0, v1}, Lcom/termux/app/ux/UxFilesView;->access$4200(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;Ljava/io/File;Z)V

    .line 1509
    return-void
.end method
