.class Lcom/termux/app/ux/UxAutoClickerPanel$9;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;->toggleOverlay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAutoClickerPanel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V
    .locals 0

    .line 456
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$9;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 459
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$9;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$300(Lcom/termux/app/ux/UxAutoClickerPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->openOverlaySettings(Landroid/content/Context;)V

    .line 460
    return-void
.end method
