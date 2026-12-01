.class Lcom/termux/app/ux/UxSmartFlow$1;
.super Ljava/lang/Object;
.source "UxSmartFlow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartFlow;->scheduleSnapshot()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSmartFlow;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSmartFlow;)V
    .locals 0

    .line 262
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$1;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 265
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$1;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSmartFlow;->access$002(Lcom/termux/app/ux/UxSmartFlow;Z)Z

    .line 266
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$1;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$100(Lcom/termux/app/ux/UxSmartFlow;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 267
    return-void

    .line 269
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$1;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->access$200(Lcom/termux/app/ux/UxSmartFlow;)V

    .line 270
    return-void
.end method
