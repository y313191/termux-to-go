.class Lcom/termux/app/ux/YuanbaoAskPanel$5;
.super Ljava/lang/Object;
.source "YuanbaoAskPanel.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/YuanbaoAskPanel;->sendFollowUp(ILjava/lang/String;)V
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


# instance fields
.field final synthetic val$q:Ljava/lang/String;

.field final synthetic val$seq:I


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 233
    iput p1, p0, Lcom/termux/app/ux/YuanbaoAskPanel$5;->val$seq:I

    iput-object p2, p0, Lcom/termux/app/ux/YuanbaoAskPanel$5;->val$q:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 233
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel$5;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 3

    .line 236
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$200()Landroid/content/Context;

    move-result-object v0

    .line 237
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "followup#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/YuanbaoAskPanel$5;->val$seq:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 238
    if-eqz p1, :cond_0

    const-string v1, "no-editor"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 240
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$402(Z)Z

    .line 242
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$700()Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 244
    goto :goto_0

    .line 243
    :catchall_0
    move-exception p1

    .line 245
    :goto_0
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$702(Landroid/webkit/WebView;)Landroid/webkit/WebView;

    .line 246
    iget-object p1, p0, Lcom/termux/app/ux/YuanbaoAskPanel$5;->val$q:Ljava/lang/String;

    .line 247
    iget v1, p0, Lcom/termux/app/ux/YuanbaoAskPanel$5;->val$seq:I

    invoke-static {v0, p1, v1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$100(Landroid/content/Context;Ljava/lang/String;I)V

    .line 248
    return-void

    .line 250
    :cond_0
    if-eqz p1, :cond_1

    const-string v0, "\"ok\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 252
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$600()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/termux/app/ux/YuanbaoAskPanel$5$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/YuanbaoAskPanel$5$1;-><init>(Lcom/termux/app/ux/YuanbaoAskPanel$5;)V

    const-wide/16 v1, 0x320

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 259
    :cond_1
    iget p1, p0, Lcom/termux/app/ux/YuanbaoAskPanel$5;->val$seq:I

    invoke-static {p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$500(I)V

    .line 261
    :goto_1
    return-void
.end method
