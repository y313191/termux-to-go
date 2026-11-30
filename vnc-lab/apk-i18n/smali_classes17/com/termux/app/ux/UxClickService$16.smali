.class Lcom/termux/app/ux/UxClickService$16;
.super Ljava/lang/Object;
.source "UxClickService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickService;->tap(II)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickService;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 1641
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$16;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1644
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$16;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1645
    return-void

    .line 1649
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$16;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$3300(Lcom/termux/app/ux/UxClickService;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$16;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$500(Lcom/termux/app/ux/UxClickService;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 1650
    :goto_1
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$16;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxClickOverlay;->setMarkerTouchThrough(Z)V

    .line 1651
    return-void
.end method
