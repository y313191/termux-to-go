.class Lcom/termux/app/ux/UxSigninPanel$14;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel;->startRun([Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSigninPanel;

.field final synthetic val$body:Landroid/widget/TextView;

.field final synthetic val$bodyScroll:Landroid/widget/ScrollView;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$names:[Ljava/lang/String;

.field final synthetic val$single:Z

.field final synthetic val$slp:Landroid/widget/LinearLayout$LayoutParams;

.field final synthetic val$state:Landroid/widget/TextView;

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel;[Ljava/lang/String;ILandroid/widget/TextView;Landroid/widget/LinearLayout$LayoutParams;Landroid/widget/ScrollView;Landroid/widget/TextView;ZLandroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 710
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$14;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$14;->val$names:[Ljava/lang/String;

    iput p3, p0, Lcom/termux/app/ux/UxSigninPanel$14;->val$token:I

    iput-object p4, p0, Lcom/termux/app/ux/UxSigninPanel$14;->val$body:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/termux/app/ux/UxSigninPanel$14;->val$slp:Landroid/widget/LinearLayout$LayoutParams;

    iput-object p6, p0, Lcom/termux/app/ux/UxSigninPanel$14;->val$bodyScroll:Landroid/widget/ScrollView;

    iput-object p7, p0, Lcom/termux/app/ux/UxSigninPanel$14;->val$state:Landroid/widget/TextView;

    iput-boolean p8, p0, Lcom/termux/app/ux/UxSigninPanel$14;->val$single:Z

    iput-object p9, p0, Lcom/termux/app/ux/UxSigninPanel$14;->val$dlg:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 713
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 714
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$14;->val$names:[Ljava/lang/String;

    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$14$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxSigninPanel$14$1;-><init>(Lcom/termux/app/ux/UxSigninPanel$14;Ljava/lang/StringBuilder;)V

    const-wide/32 v3, 0x927c0

    invoke-static {v1, v2, v3, v4}, Lcom/termux/app/ux/UxSigninStore;->run([Ljava/lang/String;Lcom/termux/app/ux/UxSigninStore$Sink;J)I

    move-result v0

    .line 745
    nop

    .line 746
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$14;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v1}, Lcom/termux/app/ux/UxSigninPanel;->access$1200(Lcom/termux/app/ux/UxSigninPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$14$2;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxSigninPanel$14$2;-><init>(Lcom/termux/app/ux/UxSigninPanel$14;I)V

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 763
    return-void
.end method
