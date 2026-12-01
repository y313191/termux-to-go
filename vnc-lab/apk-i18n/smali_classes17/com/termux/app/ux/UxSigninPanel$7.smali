.class Lcom/termux/app/ux/UxSigninPanel$7;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel;->buildScheduleCard()Landroid/view/View;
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

    .line 328
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$7;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 331
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$7;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSigninPanel;->access$700(Lcom/termux/app/ux/UxSigninPanel;)Lcom/termux/app/ux/UxSigninStore$Snap;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$7;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSigninPanel;->access$700(Lcom/termux/app/ux/UxSigninPanel;)Lcom/termux/app/ux/UxSigninStore$Snap;

    move-result-object p1

    iget-boolean p1, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->installed:Z

    if-nez p1, :cond_0

    .line 332
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$7;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    const-string v0, "\u5148\u5b89\u88c5\u7b7e\u5230\u6846\u67b6"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxSigninPanel;->access$800(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V

    .line 333
    return-void

    .line 335
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$7;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSigninPanel;->access$900(Lcom/termux/app/ux/UxSigninPanel;)V

    .line 336
    return-void
.end method
