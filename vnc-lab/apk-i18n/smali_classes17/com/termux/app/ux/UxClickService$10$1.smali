.class Lcom/termux/app/ux/UxClickService$10$1;
.super Ljava/lang/Object;
.source "UxClickService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickService$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxClickService$10;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService$10;)V
    .locals 0

    .line 1348
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$10$1;->this$1:Lcom/termux/app/ux/UxClickService$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1351
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10$1;->this$1:Lcom/termux/app/ux/UxClickService$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$1900(Lcom/termux/app/ux/UxClickService;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1352
    return-void

    .line 1354
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$10$1;->this$1:Lcom/termux/app/ux/UxClickService$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$800(Lcom/termux/app/ux/UxClickService;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$10$1;->this$1:Lcom/termux/app/ux/UxClickService$10;

    iget-object v1, v1, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$2400(Lcom/termux/app/ux/UxClickService;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$10$1;->this$1:Lcom/termux/app/ux/UxClickService$10;

    iget-object v2, v2, Lcom/termux/app/ux/UxClickService$10;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v2}, Lcom/termux/app/ux/UxClickService;->access$2500(Lcom/termux/app/ux/UxClickService;)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1355
    return-void
.end method
