.class Lcom/termux/app/ux/YuanbaoAskPanel$9;
.super Ljava/lang/Object;
.source "YuanbaoAskPanel.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/YuanbaoAskPanel;->pollOnce()V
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
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 335
    iput-object p1, p0, Lcom/termux/app/ux/YuanbaoAskPanel$9;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 335
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel$9;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 4

    .line 339
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1100()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 340
    iget-object p1, p0, Lcom/termux/app/ux/YuanbaoAskPanel$9;->val$c:Landroid/content/Context;

    invoke-static {p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1200(Landroid/content/Context;)V

    .line 341
    return-void

    .line 343
    :cond_0
    invoke-static {p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1300(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 344
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 348
    :cond_1
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1500()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 349
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1608()I

    goto :goto_0

    .line 351
    :cond_2
    invoke-static {p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1502(Ljava/lang/String;)Ljava/lang/String;

    .line 352
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1602(I)I

    .line 354
    :goto_0
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1600()I

    move-result p1

    const/4 v0, 0x3

    if-lt p1, v0, :cond_3

    .line 355
    iget-object p1, p0, Lcom/termux/app/ux/YuanbaoAskPanel$9;->val$c:Landroid/content/Context;

    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1500()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1700(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 357
    :cond_3
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1400()V

    .line 362
    :goto_1
    goto :goto_3

    .line 345
    :cond_4
    :goto_2
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1400()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 346
    return-void

    .line 359
    :catchall_0
    move-exception p1

    .line 360
    iget-object v0, p0, Lcom/termux/app/ux/YuanbaoAskPanel$9;->val$c:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "poll-cb-failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 361
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->access$1400()V

    .line 363
    :goto_3
    return-void
.end method
