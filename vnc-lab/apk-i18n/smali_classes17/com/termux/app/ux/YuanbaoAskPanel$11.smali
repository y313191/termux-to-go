.class Lcom/termux/app/ux/YuanbaoAskPanel$11;
.super Ljava/lang/Object;
.source "YuanbaoAskPanel.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/YuanbaoAskPanel;->checkAutoSent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 402
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 402
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel$11;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 3

    .line 405
    invoke-static {p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1300(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 406
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$200()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "autoSend-check "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 408
    if-eqz p1, :cond_0

    const-string v0, "md=0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ed=0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 409
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$200()Landroid/content/Context;

    move-result-object p1

    const-string v0, "prompt stuck in editor; clicking send"

    invoke-static {p1, v0}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 410
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$800()V

    .line 412
    :cond_0
    return-void
.end method
