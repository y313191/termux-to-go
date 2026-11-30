.class Lcom/termux/app/ux/UxAdSkipPanel$12;
.super Ljava/lang/Object;
.source "UxAdSkipPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAdSkipPanel;->editBlacklist()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAdSkipPanel;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAdSkipPanel;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 494
    iput-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$12;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxAdSkipPanel$12;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 497
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$12;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAdSkipPanel;->access$800(Lcom/termux/app/ux/UxAdSkipPanel;)Lcom/termux/app/ux/UxAdSkipStore$Config;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxAdSkipPanel$12;->val$input:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/termux/app/ux/UxAdSkipStore$Config;->blacklist:Ljava/lang/String;

    .line 498
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$12;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAdSkipPanel;->access$900(Lcom/termux/app/ux/UxAdSkipPanel;)V

    .line 499
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$12;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAdSkipPanel;->access$000(Lcom/termux/app/ux/UxAdSkipPanel;)V

    .line 500
    return-void
.end method
