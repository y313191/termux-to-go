.class Lcom/termux/app/ux/UxVpnPage$10$1;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage$10;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxVpnPage$10;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage$10;)V
    .locals 0

    .line 570
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$10$1;->this$1:Lcom/termux/app/ux/UxVpnPage$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 573
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$10$1;->this$1:Lcom/termux/app/ux/UxVpnPage$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxVpnPage$10;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnPage;->access$000(Lcom/termux/app/ux/UxVpnPage;)V

    .line 574
    return-void
.end method
