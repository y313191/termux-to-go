.class Lcom/termux/app/ux/UxWebDebug$6;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug;->dispatch(Lcom/termux/app/ux/UxWebDebug$Channel;Lcom/termux/app/ux/UxWebDebug$Entry;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ch:Lcom/termux/app/ux/UxWebDebug$Channel;

.field final synthetic val$e:Lcom/termux/app/ux/UxWebDebug$Entry;

.field final synthetic val$stateChanged:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Channel;Lcom/termux/app/ux/UxWebDebug$Entry;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 355
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$6;->val$ch:Lcom/termux/app/ux/UxWebDebug$Channel;

    iput-object p2, p0, Lcom/termux/app/ux/UxWebDebug$6;->val$e:Lcom/termux/app/ux/UxWebDebug$Entry;

    iput-boolean p3, p0, Lcom/termux/app/ux/UxWebDebug$6;->val$stateChanged:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 358
    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->access$500()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 359
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->access$700()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 360
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 361
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxWebDebug$Panel;

    .line 362
    iget-object v2, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$6;->val$ch:Lcom/termux/app/ux/UxWebDebug$Channel;

    iget-object v3, v3, Lcom/termux/app/ux/UxWebDebug$Channel;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-ne v2, v3, :cond_0

    .line 363
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$6;->val$e:Lcom/termux/app/ux/UxWebDebug$Entry;

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->onEntry(Lcom/termux/app/ux/UxWebDebug$Entry;)V

    .line 364
    iget-boolean v2, p0, Lcom/termux/app/ux/UxWebDebug$6;->val$stateChanged:Z

    if-eqz v2, :cond_0

    .line 365
    invoke-virtual {v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->onState()V

    .line 368
    :cond_0
    goto :goto_0

    .line 369
    :cond_1
    return-void

    .line 360
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
