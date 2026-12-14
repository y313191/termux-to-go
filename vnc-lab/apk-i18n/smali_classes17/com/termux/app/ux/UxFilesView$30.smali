.class Lcom/termux/app/ux/UxFilesView$30;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->details(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$f:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1757
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$30;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$30;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1760
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$30;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$30;->val$f:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxShellActivity;->copyToClipboard(Ljava/lang/String;)V

    .line 1761
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$30;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string p2, "\u5df2\u590d\u5236\u8def\u5f84"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1763
    goto :goto_0

    .line 1762
    :catchall_0
    move-exception p1

    .line 1764
    :goto_0
    return-void
.end method
