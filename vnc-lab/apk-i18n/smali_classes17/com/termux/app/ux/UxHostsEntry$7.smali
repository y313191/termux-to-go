.class Lcom/termux/app/ux/UxHostsEntry$7;
.super Ljava/lang/Object;
.source "UxHostsEntry.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxHostsEntry;->promptEdit(Landroid/app/Activity;Ljava/lang/String;Ljava/util/LinkedHashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dom:Landroid/widget/EditText;

.field final synthetic val$entries:Ljava/util/LinkedHashMap;

.field final synthetic val$ip:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Activity;Ljava/util/LinkedHashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 393
    iput-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$dom:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$ip:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$entries:Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 395
    iget-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$dom:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const-string p2, ""

    if-nez p1, :cond_0

    move-object p1, p2

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$dom:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 396
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$ip:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object p2, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$ip:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 397
    :goto_1
    invoke-static {p1}, Lcom/termux/app/ux/UxHostsEntry;->access$800(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 398
    iget-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$act:Landroid/app/Activity;

    const-string p2, "\u57df\u540d\u683c\u5f0f\u9519\u8bef"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 399
    return-void

    .line 401
    :cond_2
    invoke-static {p2}, Lcom/termux/app/ux/UxHostsEntry;->access$900(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 402
    iget-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$act:Landroid/app/Activity;

    const-string p2, "IP \u683c\u5f0f\u9519\u8bef"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 403
    return-void

    .line 405
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$entries:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    iget-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$entries:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxHostsEntry;->access$1000(Landroid/content/Context;Ljava/util/LinkedHashMap;)V

    .line 407
    iget-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/termux/app/ux/UxHostsEntry$7;->val$entries:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxHostsEntry;->access$700(Landroid/app/Activity;Ljava/util/LinkedHashMap;)V

    .line 408
    return-void
.end method
