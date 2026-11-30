.class Lcom/termux/app/ux/UxFilesView$17;
.super Ljava/lang/Object;
.source "UxFilesView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxFilesView;->rename(Lcom/termux/app/ux/UxFilesView$Entry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;

.field final synthetic val$e:Lcom/termux/app/ux/UxFilesView$Entry;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxFilesView;Landroid/widget/EditText;Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1210
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$17;->this$0:Lcom/termux/app/ux/UxFilesView;

    iput-object p2, p0, Lcom/termux/app/ux/UxFilesView$17;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxFilesView$17;->val$e:Lcom/termux/app/ux/UxFilesView$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1212
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$17;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1213
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-eqz p2, :cond_3

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_1

    .line 1217
    :cond_0
    new-instance p2, Ljava/io/File;

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$17;->val$e:Lcom/termux/app/ux/UxFilesView$Entry;

    iget-object v0, v0, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1218
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$17;->val$e:Lcom/termux/app/ux/UxFilesView$Entry;

    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-virtual {p2, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1219
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$17;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string p2, "\u540c\u540d\u6587\u4ef6\u5df2\u5b58\u5728"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1220
    return-void

    .line 1222
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$17;->val$e:Lcom/termux/app/ux/UxFilesView$Entry;

    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-virtual {p1, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1223
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$17;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string p2, "\u5df2\u91cd\u547d\u540d"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1224
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$17;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->access$200(Lcom/termux/app/ux/UxFilesView;)V

    goto :goto_0

    .line 1226
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$17;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string p2, "\u91cd\u547d\u540d\u5931\u8d25"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1228
    :goto_0
    return-void

    .line 1214
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$17;->this$0:Lcom/termux/app/ux/UxFilesView;

    const-string p2, "\u540d\u79f0\u4e0d\u5408\u6cd5"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxFilesView;->access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V

    .line 1215
    return-void
.end method
