.class Lcom/termux/app/ux/UxFilesView$20;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->permissions(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$f:Ljava/io/File;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Landroid/widget/EditText;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1308
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$20;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxFilesView$20;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1311
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$20;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x8

    invoke-static {p1, p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    .line 1312
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView$20;->val$f:Ljava/io/File;

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxPermissions;->apply(Ljava/io/File;I)Z

    move-result p2

    .line 1313
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u5e94\u7528 "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->octal(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "\u5e94\u7528\u5931\u8d25\uff08\u53ef\u80fd\u6ca1\u6709\u6743\u9650\uff09"

    :goto_0
    invoke-static {v0, p1}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1314
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$200(Lcom/termux/app/ux/UxFilesView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1317
    goto :goto_1

    .line 1315
    :catchall_0
    move-exception p1

    .line 1316
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$20;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string p2, "\u8bf7\u8f93\u5165\u5408\u6cd5\u7684\u516b\u8fdb\u5236\u6570\u5b57"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1318
    :goto_1
    return-void
.end method
