.class Lcom/termux/app/ux/UxSigninPanel$20;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$expr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel;Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 994
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$20;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$20;->val$et:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxSigninPanel$20;->val$expr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 997
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$20;->val$et:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$20;->val$expr:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 998
    return-void
.end method
