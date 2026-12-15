.class Lcom/termux/app/ux/UxBrowserPage$47;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->refreshTabSheet()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2606
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput p2, p0, Lcom/termux/app/ux/UxBrowserPage$47;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2608
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1600(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 2609
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage$47;->val$idx:I

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$5700(Lcom/termux/app/ux/UxBrowserPage;I)V

    .line 2610
    return-void
.end method
