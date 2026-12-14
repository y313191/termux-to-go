.class Lcom/termux/app/ux/UxClickService$3;
.super Ljava/lang/Object;
.source "UxClickService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickService;->countdown(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickService;

.field final synthetic val$left:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 639
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$3;->this$0:Lcom/termux/app/ux/UxClickService;

    iput p2, p0, Lcom/termux/app/ux/UxClickService$3;->val$left:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 642
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$3;->this$0:Lcom/termux/app/ux/UxClickService;

    iget v1, p0, Lcom/termux/app/ux/UxClickService$3;->val$left:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxClickService;->access$900(Lcom/termux/app/ux/UxClickService;I)V

    .line 643
    return-void
.end method
