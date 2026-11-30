.class Lcom/termux/app/ux/UxAutomationDrawer$6;
.super Ljava/lang/Object;
.source "UxAutomationDrawer.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutomationDrawer;->showRowMenu(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAutomationDrawer;

.field final synthetic val$arch:Ljava/lang/String;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$distro:Ljava/lang/String;

.field final synthetic val$suite:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutomationDrawer;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 324
    iput-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$distro:Ljava/lang/String;

    iput-object p4, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$suite:Ljava/lang/String;

    iput-object p5, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$arch:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 327
    if-nez p2, :cond_0

    .line 328
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$distro:Ljava/lang/String;

    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$suite:Ljava/lang/String;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$arch:Ljava/lang/String;

    invoke-static {p1, p2, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->enterContainer(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    goto/16 :goto_0

    .line 329
    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 330
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    invoke-static {p1}, Lcom/termux/app/ux/UxAutomationDrawer;->access$100(Lcom/termux/app/ux/UxAutomationDrawer;)V

    goto/16 :goto_0

    .line 332
    :cond_1
    new-instance p1, Ljava/io/File;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    invoke-static {v0}, Lcom/termux/app/ux/UxAutomationDrawer;->access$500(Lcom/termux/app/ux/UxAutomationDrawer;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ".suroot"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$distro:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$suite:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$arch:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer$6;->val$ctx:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 335
    const-string v0, "\u5220\u9664\u5bb9\u5668\uff1f"

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4f1a\u5220\u9664 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 336
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e0b\u7684\u5168\u90e8\u5185\u5bb9\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/termux/app/ux/UxAutomationDrawer$6$1;

    invoke-direct {v0, p0, p1}, Lcom/termux/app/ux/UxAutomationDrawer$6$1;-><init>(Lcom/termux/app/ux/UxAutomationDrawer$6;Ljava/io/File;)V

    .line 337
    const-string p1, "\u5220\u9664"

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 344
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 345
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 347
    :goto_0
    return-void
.end method
