.class Lcom/termux/app/ux/UxDownloader$1;
.super Ljava/lang/Object;
.source "UxDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$task:Lcom/termux/app/ux/UxDownloader$Task;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lcom/termux/app/ux/UxDownloader$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/termux/app/ux/UxDownloader$1;->val$task:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/termux/app/ux/UxDownloader$1;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/termux/app/ux/UxDownloader$1;->val$task:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxDownloader;->access$000(Landroid/content/Context;Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 155
    return-void
.end method
