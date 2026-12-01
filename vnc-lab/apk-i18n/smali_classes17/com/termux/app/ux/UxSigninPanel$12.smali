.class Lcom/termux/app/ux/UxSigninPanel$12;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel;->confirmInstall()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSigninPanel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel;)V
    .locals 0

    .line 629
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$12;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 632
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$12;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSigninPanel;->access$1600(Lcom/termux/app/ux/UxSigninPanel;)V

    .line 633
    return-void
.end method
