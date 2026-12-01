.class Lcom/termux/app/ux/UxSigninPanel$1;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxSigninPanel;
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

    .line 72
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$1;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 75
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$1;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxSigninPanel;->access$000(Lcom/termux/app/ux/UxSigninPanel;)V

    .line 76
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$1;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxSigninPanel;->access$100(Lcom/termux/app/ux/UxSigninPanel;)Landroid/widget/ScrollView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 77
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$1;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxSigninPanel;->access$100(Lcom/termux/app/ux/UxSigninPanel;)Landroid/widget/ScrollView;

    move-result-object v0

    const-wide/16 v1, 0x1388

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 79
    :cond_0
    return-void
.end method
