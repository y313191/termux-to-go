.class Lcom/termux/app/ux/UxFilesView$36;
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

.field final synthetic val$items:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1923
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$36;->val$items:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1925
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->val$items:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1926
    const-string p2, "\u591a\u9009"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    .line 1927
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesView;->access$1300(Lcom/termux/app/ux/UxFilesView;Z)V

    goto/16 :goto_2

    .line 1928
    :cond_0
    const-string p2, "\u6392\u5e8f\u65b9\u5f0f"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1929
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$100(Lcom/termux/app/ux/UxFilesView;)V

    goto/16 :goto_2

    .line 1930
    :cond_1
    const-string p2, "\u9690\u85cf\u9690\u85cf\u6587\u4ef6"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    const-string p2, "\u663e\u793a\u9690\u85cf\u6587\u4ef6"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_1

    .line 1934
    :cond_2
    const-string p2, "\u590d\u5236\u5f53\u524d\u8def\u5f84"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1935
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$600(Lcom/termux/app/ux/UxFilesView;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_3

    .line 1936
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string p2, "\u5f53\u524d\u6ca1\u6709\u6253\u5f00\u7684\u76ee\u5f55"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    goto :goto_2

    .line 1939
    :cond_3
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2}, Lcom/termux/app/ux/UxFilesView;->access$600(Lcom/termux/app/ux/UxFilesView;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxShellActivity;->copyToClipboard(Ljava/lang/String;)V

    .line 1940
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string p2, "\u5df2\u590d\u5236\u8def\u5f84"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1941
    :catchall_0
    move-exception p1

    .line 1942
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2}, Lcom/termux/app/ux/UxFilesView;->access$600(Lcom/termux/app/ux/UxFilesView;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1943
    :goto_0
    goto :goto_2

    .line 1946
    :cond_4
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;)V

    goto :goto_2

    .line 1931
    :cond_5
    :goto_1
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p2}, Lcom/termux/app/ux/UxFilesView;->access$3300(Lcom/termux/app/ux/UxFilesView;)Z

    move-result p2

    xor-int/2addr p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$3302(Lcom/termux/app/ux/UxFilesView;Z)Z

    .line 1932
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$3400(Lcom/termux/app/ux/UxFilesView;)V

    .line 1933
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$36;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxFilesView;->access$1600(Lcom/termux/app/ux/UxFilesView;Z)V

    .line 1948
    :goto_2
    return-void
.end method
