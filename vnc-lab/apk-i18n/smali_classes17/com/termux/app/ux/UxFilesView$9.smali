.class Lcom/termux/app/ux/UxFilesView$9;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->addSelectionBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 667
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$9;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 669
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$9;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesView;->access$1100(Lcom/termux/app/ux/UxFilesView;Z)V

    .line 670
    return-void
.end method
