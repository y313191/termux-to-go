.class Lcom/termux/app/ux/UxLocalProxy$1;
.super Ljava/lang/Object;
.source "UxLocalProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLocalProxy;->start(Landroid/content/Context;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLocalProxy;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLocalProxy;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/termux/app/ux/UxLocalProxy$1;->this$0:Lcom/termux/app/ux/UxLocalProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/termux/app/ux/UxLocalProxy$1;->this$0:Lcom/termux/app/ux/UxLocalProxy;

    invoke-static {v0}, Lcom/termux/app/ux/UxLocalProxy;->access$000(Lcom/termux/app/ux/UxLocalProxy;)V

    .line 91
    return-void
.end method
