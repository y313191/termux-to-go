.class Lcom/termux/app/ux/UxAppPicker$1;
.super Ljava/lang/Object;
.source "UxAppPicker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAppPicker;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAppPicker;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAppPicker;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/termux/app/ux/UxAppPicker$1;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 75
    iget-object p1, p0, Lcom/termux/app/ux/UxAppPicker$1;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-static {p1}, Lcom/termux/app/ux/UxAppPicker;->access$000(Lcom/termux/app/ux/UxAppPicker;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker$1;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-static {v0}, Lcom/termux/app/ux/UxAppPicker;->access$100(Lcom/termux/app/ux/UxAppPicker;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxVpnAppStore;->setApps(Landroid/content/Context;Ljava/util/Set;)V

    .line 76
    iget-object p1, p0, Lcom/termux/app/ux/UxAppPicker$1;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-static {p1}, Lcom/termux/app/ux/UxAppPicker;->access$200(Lcom/termux/app/ux/UxAppPicker;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 77
    iget-object p1, p0, Lcom/termux/app/ux/UxAppPicker$1;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-static {p1}, Lcom/termux/app/ux/UxAppPicker;->access$300(Lcom/termux/app/ux/UxAppPicker;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 78
    iget-object p1, p0, Lcom/termux/app/ux/UxAppPicker$1;->this$0:Lcom/termux/app/ux/UxAppPicker;

    invoke-static {p1}, Lcom/termux/app/ux/UxAppPicker;->access$300(Lcom/termux/app/ux/UxAppPicker;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 80
    :cond_0
    return-void
.end method
