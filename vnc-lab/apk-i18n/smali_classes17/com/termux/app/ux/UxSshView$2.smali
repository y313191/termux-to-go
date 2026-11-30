.class Lcom/termux/app/ux/UxSshView$2;
.super Ljava/lang/Object;
.source "UxSshView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSshView;->buildForm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSshView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSshView;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lcom/termux/app/ux/UxSshView$2;->this$0:Lcom/termux/app/ux/UxSshView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 233
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView$2;->this$0:Lcom/termux/app/ux/UxSshView;

    const-string v0, "pwd"

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxSshView;->access$100(Lcom/termux/app/ux/UxSshView;Ljava/lang/String;)V

    .line 234
    return-void
.end method
