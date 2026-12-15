.class Lcom/termux/app/ux/UxBrowserPages$18;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->showSettings(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$closed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$host:Lcom/termux/app/ux/UxBrowserPages$Host;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/termux/app/ux/UxBrowserPages$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 421
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$18;->val$closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$18;->val$host:Lcom/termux/app/ux/UxBrowserPages$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 423
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$18;->val$closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 424
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$18;->val$host:Lcom/termux/app/ux/UxBrowserPages$Host;

    invoke-interface {v0}, Lcom/termux/app/ux/UxBrowserPages$Host;->closePage()V

    .line 426
    :cond_0
    return-void
.end method
