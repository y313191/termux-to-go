.class Lcom/termux/app/ux/UxDrawerHandle$2;
.super Ljava/lang/Object;
.source "UxDrawerHandle.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxDrawerHandle;->onConfigurationChanged(Landroid/content/res/Configuration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxDrawerHandle;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxDrawerHandle;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle$2;->this$0:Lcom/termux/app/ux/UxDrawerHandle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle$2;->this$0:Lcom/termux/app/ux/UxDrawerHandle;

    invoke-static {v0}, Lcom/termux/app/ux/UxDrawerHandle;->access$000(Lcom/termux/app/ux/UxDrawerHandle;)V

    .line 123
    return-void
.end method
