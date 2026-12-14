.class Lcom/termux/app/ux/UxDownloader$2;
.super Ljava/lang/Object;
.source "UxDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxDownloader;->fireProgress(Lcom/termux/app/ux/UxDownloader$Task;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$task:Lcom/termux/app/ux/UxDownloader$Task;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 315
    iput-object p1, p0, Lcom/termux/app/ux/UxDownloader$2;->val$task:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 318
    invoke-static {}, Lcom/termux/app/ux/UxDownloader;->access$100()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxDownloader$Listener;

    .line 319
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxDownloader$2;->val$task:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-interface {v1, v2}, Lcom/termux/app/ux/UxDownloader$Listener;->onProgress(Lcom/termux/app/ux/UxDownloader$Task;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 320
    :goto_1
    goto :goto_0

    .line 321
    :cond_0
    return-void
.end method
