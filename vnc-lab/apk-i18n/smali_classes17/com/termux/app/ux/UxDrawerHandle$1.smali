.class Lcom/termux/app/ux/UxDrawerHandle$1;
.super Ljava/lang/Object;
.source "UxDrawerHandle.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxDrawerHandle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxDrawerHandle;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxDrawerHandle;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle$1;->this$0:Lcom/termux/app/ux/UxDrawerHandle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 54
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle$1;->this$0:Lcom/termux/app/ux/UxDrawerHandle;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxDrawerHandle;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x140

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 55
    return-void
.end method
