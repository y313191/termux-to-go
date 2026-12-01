.class Lcom/termux/app/ux/UxSmartPanel$3;
.super Ljava/lang/Object;
.source "UxSmartPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartPanel;->permissionCard()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSmartPanel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSmartPanel;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$3;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 209
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$3;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartPanel;->access$300(Lcom/termux/app/ux/UxSmartPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->openSettings(Landroid/content/Context;)V

    .line 210
    return-void
.end method
