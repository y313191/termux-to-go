.class Lcom/termux/app/ux/UxFilesView$21;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$onAction:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1126
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$21;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$21;->val$onAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1128
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$21;->val$onAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 1129
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$21;->val$onAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 1130
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$21;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$3500(Lcom/termux/app/ux/UxFilesView;)I

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$21;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$3600(Lcom/termux/app/ux/UxFilesView;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1131
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$21;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;)V

    goto :goto_0

    .line 1133
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$21;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$200(Lcom/termux/app/ux/UxFilesView;)V

    .line 1135
    :goto_0
    return-void
.end method
