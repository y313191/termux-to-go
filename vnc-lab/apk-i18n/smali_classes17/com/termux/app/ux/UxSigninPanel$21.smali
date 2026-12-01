.class Lcom/termux/app/ux/UxSigninPanel$21;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel;->showScheduleDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSigninPanel;

.field final synthetic val$et:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1016
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$21;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$21;->val$et:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1019
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$21;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\\s+"

    const-string v0, " "

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1020
    invoke-static {p1}, Lcom/termux/app/ux/UxSigninStore;->validCron(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 1021
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$21;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    const-string p2, "\u683c\u5f0f\u4e0d\u5bf9\uff0c\u8981 5 \u6bb5\uff1a\u5206 \u65f6 \u65e5 \u6708 \u5468"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSigninPanel;->access$800(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V

    .line 1022
    return-void

    .line 1024
    :cond_0
    iget-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$21;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxSigninPanel;->access$2200(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V

    .line 1025
    return-void
.end method
