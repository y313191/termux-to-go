.class Lcom/termux/app/ux/UxClickOverlay$20;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickOverlay;->requestKeyboard(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickOverlay;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 1683
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$20;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1686
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$20;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->access$2502(Lcom/termux/app/ux/UxClickOverlay;Z)Z

    .line 1687
    return-void
.end method
