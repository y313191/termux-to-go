.class Lcom/termux/app/ux/UxLocalProxy$2;
.super Ljava/lang/Object;
.source "UxLocalProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLocalProxy;->acceptLoop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLocalProxy;

.field final synthetic val$client:Ljava/net/Socket;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLocalProxy;Ljava/net/Socket;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 217
    iput-object p1, p0, Lcom/termux/app/ux/UxLocalProxy$2;->this$0:Lcom/termux/app/ux/UxLocalProxy;

    iput-object p2, p0, Lcom/termux/app/ux/UxLocalProxy$2;->val$client:Ljava/net/Socket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 220
    iget-object v0, p0, Lcom/termux/app/ux/UxLocalProxy$2;->this$0:Lcom/termux/app/ux/UxLocalProxy;

    iget-object v1, p0, Lcom/termux/app/ux/UxLocalProxy$2;->val$client:Ljava/net/Socket;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLocalProxy;->access$100(Lcom/termux/app/ux/UxLocalProxy;Ljava/net/Socket;)V

    .line 221
    return-void
.end method
