.class Lcom/termux/app/ux/UxAskAi$1;
.super Ljava/lang/Object;
.source "UxAskAi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAskAi;->showPromptDialog(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$preset:[Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/EditText;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 208
    iput-object p1, p0, Lcom/termux/app/ux/UxAskAi$1;->val$input:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/termux/app/ux/UxAskAi$1;->val$preset:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 210
    iget-object p1, p0, Lcom/termux/app/ux/UxAskAi$1;->val$input:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/termux/app/ux/UxAskAi$1;->val$preset:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 211
    iget-object p1, p0, Lcom/termux/app/ux/UxAskAi$1;->val$input:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/termux/app/ux/UxAskAi$1;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 212
    return-void
.end method
