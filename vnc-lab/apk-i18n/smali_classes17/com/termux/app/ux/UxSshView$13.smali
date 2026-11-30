.class Lcom/termux/app/ux/UxSshView$13;
.super Ljava/lang/Object;
.source "UxSshView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSshView;->unreachable(Lcom/termux/app/ux/UxSshView$Host;ILjava/lang/String;)V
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

    .line 549
    iput-object p1, p0, Lcom/termux/app/ux/UxSshView$13;->this$0:Lcom/termux/app/ux/UxSshView;

    iput-object p2, p0, Lcom/termux/app/ux/UxSshView$13;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 551
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView$13;->this$0:Lcom/termux/app/ux/UxSshView;

    iget-object p2, p0, Lcom/termux/app/ux/UxSshView$13;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSshView;->access$1400(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    .line 552
    return-void
.end method
