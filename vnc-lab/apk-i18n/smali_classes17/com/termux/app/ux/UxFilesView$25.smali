.class Lcom/termux/app/ux/UxFilesView$25;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->overflowMenu()V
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

    .line 1447
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1449
    packed-switch p2, :pswitch_data_0

    .line 1471
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$3000(Lcom/termux/app/ux/UxFilesView;)V

    goto :goto_0

    .line 1459
    :pswitch_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$600(Lcom/termux/app/ux/UxFilesView;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1460
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string p2, "\u5f53\u524d\u6ca1\u6709\u6253\u5f00\u7684\u76ee\u5f55"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    goto :goto_0

    .line 1463
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2}, Lcom/termux/app/ux/UxFilesView;->access$600(Lcom/termux/app/ux/UxFilesView;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxShellActivity;->copyToClipboard(Ljava/lang/String;)V

    .line 1464
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string p2, "\u5df2\u590d\u5236\u8def\u5f84"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1467
    goto :goto_0

    .line 1465
    :catchall_0
    move-exception p1

    .line 1466
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2}, Lcom/termux/app/ux/UxFilesView;->access$600(Lcom/termux/app/ux/UxFilesView;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1469
    goto :goto_0

    .line 1454
    :pswitch_1
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2}, Lcom/termux/app/ux/UxFilesView;->access$2600(Lcom/termux/app/ux/UxFilesView;)Z

    move-result p2

    const/4 v0, 0x1

    xor-int/2addr p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$2602(Lcom/termux/app/ux/UxFilesView;Z)Z

    .line 1455
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$2700(Lcom/termux/app/ux/UxFilesView;)V

    .line 1456
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesView;->access$1100(Lcom/termux/app/ux/UxFilesView;Z)V

    .line 1457
    goto :goto_0

    .line 1451
    :pswitch_2
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$25;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$100(Lcom/termux/app/ux/UxFilesView;)V

    .line 1452
    nop

    .line 1474
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
