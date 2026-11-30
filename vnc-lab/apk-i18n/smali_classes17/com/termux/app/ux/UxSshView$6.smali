.class Lcom/termux/app/ux/UxSshView$6;
.super Ljava/lang/Object;
.source "UxSshView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSshView;->openForm(Lcom/termux/app/ux/UxSshView$Host;)V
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

    .line 302
    iput-object p1, p0, Lcom/termux/app/ux/UxSshView$6;->this$0:Lcom/termux/app/ux/UxSshView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 304
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView$6;->this$0:Lcom/termux/app/ux/UxSshView;

    invoke-static {v0}, Lcom/termux/app/ux/UxSshView;->access$500(Lcom/termux/app/ux/UxSshView;)Landroid/widget/ScrollView;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView$6;->this$0:Lcom/termux/app/ux/UxSshView;

    invoke-static {v1}, Lcom/termux/app/ux/UxSshView;->access$400(Lcom/termux/app/ux/UxSshView;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getTop()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    .line 305
    return-void
.end method
