.class Lcom/termux/app/ux/UxSiteIcon$2;
.super Ljava/lang/Object;
.source "UxSiteIcon.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSiteIcon;->load(Landroid/content/Context;Ljava/lang/String;Lcom/termux/app/ux/UxSiteIcon$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$pageUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 122
    iput-object p1, p0, Lcom/termux/app/ux/UxSiteIcon$2;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/termux/app/ux/UxSiteIcon$2;->val$host:Ljava/lang/String;

    iput-object p3, p0, Lcom/termux/app/ux/UxSiteIcon$2;->val$pageUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 124
    nop

    .line 126
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSiteIcon$2;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lcom/termux/app/ux/UxSiteIcon$2;->val$host:Ljava/lang/String;

    iget-object v2, p0, Lcom/termux/app/ux/UxSiteIcon$2;->val$pageUrl:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxSiteIcon;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    goto :goto_0

    .line 127
    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    .line 129
    :goto_0
    if-eqz v0, :cond_0

    .line 130
    invoke-static {}, Lcom/termux/app/ux/UxSiteIcon;->access$100()Landroid/util/LruCache;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxSiteIcon$2;->val$host:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 132
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/UxSiteIcon;->access$200()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    const/16 v2, 0x100

    if-le v1, v2, :cond_1

    .line 133
    invoke-static {}, Lcom/termux/app/ux/UxSiteIcon;->access$200()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 135
    :cond_1
    invoke-static {}, Lcom/termux/app/ux/UxSiteIcon;->access$200()Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxSiteIcon$2;->val$host:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 138
    :goto_1
    invoke-static {}, Lcom/termux/app/ux/UxSiteIcon;->access$300()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 139
    :try_start_1
    invoke-static {}, Lcom/termux/app/ux/UxSiteIcon;->access$400()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxSiteIcon$2;->val$host:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 140
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 141
    if-eqz v2, :cond_2

    .line 142
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxSiteIcon$Callback;

    .line 143
    invoke-static {v2, v0}, Lcom/termux/app/ux/UxSiteIcon;->access$500(Lcom/termux/app/ux/UxSiteIcon$Callback;Landroid/graphics/Bitmap;)V

    .line 144
    goto :goto_2

    .line 146
    :cond_2
    return-void

    .line 140
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method
