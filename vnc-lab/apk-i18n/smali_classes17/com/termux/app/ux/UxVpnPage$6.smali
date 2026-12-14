.class Lcom/termux/app/ux/UxVpnPage$6;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage;->onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 274
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$6;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 277
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$6;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxVpnState;->clearLogs(Landroid/content/Context;)V

    .line 278
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$6;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxVpnPage;->access$000(Lcom/termux/app/ux/UxVpnPage;)V

    .line 279
    return-void
.end method
