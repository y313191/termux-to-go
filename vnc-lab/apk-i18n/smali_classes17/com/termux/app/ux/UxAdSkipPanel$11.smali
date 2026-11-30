.class Lcom/termux/app/ux/UxAdSkipPanel$11;
.super Ljava/lang/Object;
.source "UxAdSkipPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAdSkipPanel;->editInterval()V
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

    .line 470
    iput-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$11;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxAdSkipPanel$11;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 474
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$11;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 475
    iget-object p2, p0, Lcom/termux/app/ux/UxAdSkipPanel$11;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {p2}, Lcom/termux/app/ux/UxAdSkipPanel;->access$800(Lcom/termux/app/ux/UxAdSkipPanel;)Lcom/termux/app/ux/UxAdSkipStore$Config;

    move-result-object p2

    const/16 v0, 0xbb8

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v0, 0x96

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p2, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanIntervalMs:I

    .line 476
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$11;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAdSkipPanel;->access$900(Lcom/termux/app/ux/UxAdSkipPanel;)V

    .line 477
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$11;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAdSkipPanel;->access$000(Lcom/termux/app/ux/UxAdSkipPanel;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 479
    goto :goto_0

    .line 478
    :catch_0
    move-exception p1

    .line 480
    :goto_0
    return-void
.end method
