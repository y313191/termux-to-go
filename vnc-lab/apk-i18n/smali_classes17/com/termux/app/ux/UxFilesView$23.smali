.class Lcom/termux/app/ux/UxFilesView$23;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->confirmDeleteSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$picked:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1392
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$23;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$23;->val$picked:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1394
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$23;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$23;->val$picked:Ljava/util/List;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$3900(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;)V

    .line 1395
    return-void
.end method
