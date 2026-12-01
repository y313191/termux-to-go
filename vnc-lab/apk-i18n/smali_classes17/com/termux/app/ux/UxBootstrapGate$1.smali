.class Lcom/termux/app/ux/UxBootstrapGate$1;
.super Ljava/lang/Object;
.source "UxBootstrapGate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBootstrapGate;->ensure(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lcom/termux/app/ux/UxBootstrapGate$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 48
    const-string v0, "/data/data/com.termux/files/usr-staging"

    invoke-static {v0}, Lcom/termux/app/ux/UxBootstrapGate;->wipe(Ljava/lang/String;)I

    move-result v1

    const-string v2, "/data/data/com.termux/files/usr"

    invoke-static {v2}, Lcom/termux/app/ux/UxBootstrapGate;->wipe(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v1, v3

    .line 49
    invoke-static {v2}, Lcom/termux/app/ux/UxBootstrapGate;->lexists(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v0}, Lcom/termux/app/ux/UxBootstrapGate;->lexists(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 50
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "wiped "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " entries, prefix removed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UxBootstrapGate"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    iget-object v0, p0, Lcom/termux/app/ux/UxBootstrapGate$1;->val$act:Landroid/app/Activity;

    new-instance v1, Lcom/termux/app/ux/UxBootstrapGate$1$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBootstrapGate$1$1;-><init>(Lcom/termux/app/ux/UxBootstrapGate$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 56
    return-void
.end method
