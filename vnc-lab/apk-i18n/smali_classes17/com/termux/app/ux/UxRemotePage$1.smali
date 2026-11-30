.class Lcom/termux/app/ux/UxRemotePage$1;
.super Ljava/lang/Object;
.source "UxRemotePage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxRemotePage;->addSegments(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxRemotePage;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxRemotePage;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 117
    iput-object p1, p0, Lcom/termux/app/ux/UxRemotePage$1;->this$0:Lcom/termux/app/ux/UxRemotePage;

    iput p2, p0, Lcom/termux/app/ux/UxRemotePage$1;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 119
    iget-object p1, p0, Lcom/termux/app/ux/UxRemotePage$1;->this$0:Lcom/termux/app/ux/UxRemotePage;

    iget v0, p0, Lcom/termux/app/ux/UxRemotePage$1;->val$idx:I

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxRemotePage;->access$000(Lcom/termux/app/ux/UxRemotePage;I)V

    .line 120
    return-void
.end method
