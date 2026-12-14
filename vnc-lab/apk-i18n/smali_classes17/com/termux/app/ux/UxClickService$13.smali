.class Lcom/termux/app/ux/UxClickService$13;
.super Ljava/lang/Object;
.source "UxClickService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickService;->runAfter(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickService;

.field final synthetic val$after:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1596
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$13;->this$0:Lcom/termux/app/ux/UxClickService;

    iput-object p2, p0, Lcom/termux/app/ux/UxClickService$13;->val$after:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1599
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$13;->val$after:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1600
    return-void
.end method
