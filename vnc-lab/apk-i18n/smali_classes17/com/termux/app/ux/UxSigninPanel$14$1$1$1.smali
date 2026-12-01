.class Lcom/termux/app/ux/UxSigninPanel$14$1$1$1;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel$14$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/termux/app/ux/UxSigninPanel$14$1$1;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel$14$1$1;)V
    .locals 0

    .line 734
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1$1;->this$3:Lcom/termux/app/ux/UxSigninPanel$14$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 737
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$1$1$1;->this$3:Lcom/termux/app/ux/UxSigninPanel$14$1$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;->this$2:Lcom/termux/app/ux/UxSigninPanel$14$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$bodyScroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    .line 738
    return-void
.end method
