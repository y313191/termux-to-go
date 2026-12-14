.class Lcom/termux/app/ux/UxAskAi$2;
.super Ljava/lang/Object;
.source "UxAskAi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAskAi;->showPromptDialog(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/termux/app/TermuxActivity;

.field final synthetic val$cont:Landroid/widget/CheckBox;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$files:Landroid/widget/EditText;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$selection:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;Landroid/widget/CheckBox;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 233
    iput-object p1, p0, Lcom/termux/app/ux/UxAskAi$2;->val$input:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/termux/app/ux/UxAskAi$2;->val$activity:Lcom/termux/app/TermuxActivity;

    iput-object p3, p0, Lcom/termux/app/ux/UxAskAi$2;->val$context:Landroid/content/Context;

    iput-object p4, p0, Lcom/termux/app/ux/UxAskAi$2;->val$selection:Ljava/lang/String;

    iput-object p5, p0, Lcom/termux/app/ux/UxAskAi$2;->val$cont:Landroid/widget/CheckBox;

    iput-object p6, p0, Lcom/termux/app/ux/UxAskAi$2;->val$files:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 235
    iget-object p1, p0, Lcom/termux/app/ux/UxAskAi$2;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 236
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 237
    const-string p1, "\u89e3\u91ca\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\uff1b\u5982\u679c\u662f\u4ee3\u7801\uff0c\u8bf4\u660e\u5b83\u7684\u4f5c\u7528\u3001\u5173\u952e\u70b9\u548c\u53ef\u80fd\u7684\u95ee\u9898\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002"

    move-object v3, p1

    goto :goto_0

    .line 236
    :cond_0
    move-object v3, p1

    .line 239
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAskAi$2;->val$activity:Lcom/termux/app/TermuxActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxAskAi$2;->val$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/termux/app/ux/UxAskAi$2;->val$selection:Ljava/lang/String;

    iget-object p1, p0, Lcom/termux/app/ux/UxAskAi$2;->val$cont:Landroid/widget/CheckBox;

    .line 240
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v4

    iget-object p1, p0, Lcom/termux/app/ux/UxAskAi$2;->val$files:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 239
    invoke-static/range {v0 .. v5}, Lcom/termux/app/ux/UxAskAi;->access$000(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    .line 241
    return-void
.end method
