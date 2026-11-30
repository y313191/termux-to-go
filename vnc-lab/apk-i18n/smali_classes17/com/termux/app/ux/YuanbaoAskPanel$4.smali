.class Lcom/termux/app/ux/YuanbaoAskPanel$4;
.super Landroid/webkit/WebViewClient;
.source "YuanbaoAskPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/YuanbaoAskPanel;->startEngine(Landroid/content/Context;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$seq:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 178
    iput p1, p0, Lcom/termux/app/ux/YuanbaoAskPanel$4;->val$seq:I

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 181
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$200()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "page-finished "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 183
    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/CookieManager;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    goto :goto_0

    .line 184
    :catchall_0
    move-exception p1

    .line 186
    :goto_0
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$400()Z

    move-result p1

    if-nez p1, :cond_0

    .line 187
    const/4 p1, 0x1

    invoke-static {p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$402(Z)Z

    .line 189
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$600()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/termux/app/ux/YuanbaoAskPanel$4$1;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/YuanbaoAskPanel$4$1;-><init>(Lcom/termux/app/ux/YuanbaoAskPanel$4;)V

    const-wide/16 v0, 0x9c4

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 195
    :cond_0
    return-void
.end method
