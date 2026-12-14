.class Lcom/termux/app/ux/UxHostsEntry$5$1;
.super Ljava/lang/Object;
.source "UxHostsEntry.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxHostsEntry$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxHostsEntry$5;

.field final synthetic val$ferr:Ljava/lang/String;

.field final synthetic val$fetched:Ljava/util/LinkedHashMap;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxHostsEntry$5;Ljava/lang/String;Ljava/util/LinkedHashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 250
    iput-object p1, p0, Lcom/termux/app/ux/UxHostsEntry$5$1;->this$0:Lcom/termux/app/ux/UxHostsEntry$5;

    iput-object p2, p0, Lcom/termux/app/ux/UxHostsEntry$5$1;->val$ferr:Ljava/lang/String;

    iput-object p3, p0, Lcom/termux/app/ux/UxHostsEntry$5$1;->val$fetched:Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 252
    iget-object v0, p0, Lcom/termux/app/ux/UxHostsEntry$5$1;->this$0:Lcom/termux/app/ux/UxHostsEntry$5;

    iget-object v0, v0, Lcom/termux/app/ux/UxHostsEntry$5;->val$pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 253
    iget-object v0, p0, Lcom/termux/app/ux/UxHostsEntry$5$1;->val$ferr:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 254
    iget-object v0, p0, Lcom/termux/app/ux/UxHostsEntry$5$1;->this$0:Lcom/termux/app/ux/UxHostsEntry$5;

    iget-object v0, v0, Lcom/termux/app/ux/UxHostsEntry$5;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/termux/app/ux/UxHostsEntry$5$1;->val$ferr:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 255
    return-void

    .line 257
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxHostsEntry$5$1;->this$0:Lcom/termux/app/ux/UxHostsEntry$5;

    iget-object v0, v0, Lcom/termux/app/ux/UxHostsEntry$5;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/termux/app/ux/UxHostsEntry$5$1;->val$fetched:Ljava/util/LinkedHashMap;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxHostsEntry;->access$600(Landroid/app/Activity;Ljava/util/LinkedHashMap;)V

    .line 258
    return-void
.end method
