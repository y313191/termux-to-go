.class Lcom/termux/app/ux/UxVpnPage$10;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage;->renderProfiles(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnPage;

.field final synthetic val$activeTarget:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 567
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$10;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxVpnPage$10;->val$activeTarget:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 570
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$10;->this$0:Lcom/termux/app/ux/UxVpnPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$10;->val$activeTarget:Ljava/lang/String;

    new-instance v1, Lcom/termux/app/ux/UxVpnPage$10$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxVpnPage$10$1;-><init>(Lcom/termux/app/ux/UxVpnPage$10;)V

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxOvpnEditor;->open(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 576
    return-void
.end method
