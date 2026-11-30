.class Lcom/termux/app/ux/UxAdSkipEngine$1;
.super Ljava/lang/Object;
.source "UxAdSkipEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxAdSkipEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAdSkipEngine;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAdSkipEngine;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/termux/app/ux/UxAdSkipEngine$1;->this$0:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 85
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine$1;->this$0:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-static {v0}, Lcom/termux/app/ux/UxAdSkipEngine;->access$000(Lcom/termux/app/ux/UxAdSkipEngine;)V

    .line 89
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine$1;->this$0:Lcom/termux/app/ux/UxAdSkipEngine;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipEngine$1;->this$0:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-static {v1}, Lcom/termux/app/ux/UxAdSkipEngine;->access$100(Lcom/termux/app/ux/UxAdSkipEngine;)Lcom/termux/app/ux/UxAdSkipStore$Config;

    move-result-object v1

    iget v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanIntervalMs:I

    int-to-long v1, v1

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/termux/app/ux/UxAdSkipEngine;->access$200(Lcom/termux/app/ux/UxAdSkipEngine;JZ)V

    .line 90
    return-void
.end method
