.class Lcom/termux/app/ux/UxSshView$8;
.super Ljava/lang/Object;
.source "UxSshView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSshView;->hostCard(Lcom/termux/app/ux/UxSshView$Host;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSshView;

.field final synthetic val$h:Lcom/termux/app/ux/UxSshView$Host;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 424
    iput-object p1, p0, Lcom/termux/app/ux/UxSshView$8;->this$0:Lcom/termux/app/ux/UxSshView;

    iput-object p2, p0, Lcom/termux/app/ux/UxSshView$8;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 426
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView$8;->this$0:Lcom/termux/app/ux/UxSshView;

    iget-object v0, p0, Lcom/termux/app/ux/UxSshView$8;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxSshView;->access$700(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    .line 427
    const/4 p1, 0x1

    return p1
.end method
