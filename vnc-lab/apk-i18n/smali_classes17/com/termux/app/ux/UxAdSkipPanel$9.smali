.class Lcom/termux/app/ux/UxAdSkipPanel$9;
.super Ljava/lang/Object;
.source "UxAdSkipPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAdSkipPanel;->toggleSwitch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAdSkipPanel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAdSkipPanel;)V
    .locals 0

    .line 423
    iput-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$9;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 426
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel$9;->this$0:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAdSkipPanel;->access$300(Lcom/termux/app/ux/UxAdSkipPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->openSettings(Landroid/content/Context;)V

    .line 427
    return-void
.end method
