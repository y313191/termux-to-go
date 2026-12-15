.class Lcom/termux/app/ux/UxOvpnEditor$5;
.super Ljava/lang/Object;
.source "UxOvpnEditor.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxOvpnEditor;->buildApps(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxOvpnEditor;

.field final synthetic val$pick:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxOvpnEditor;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 530
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor$5;->this$0:Lcom/termux/app/ux/UxOvpnEditor;

    iput-object p2, p0, Lcom/termux/app/ux/UxOvpnEditor$5;->val$pick:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 533
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor$5;->this$0:Lcom/termux/app/ux/UxOvpnEditor;

    invoke-static {p1}, Lcom/termux/app/ux/UxOvpnEditor;->access$400(Lcom/termux/app/ux/UxOvpnEditor;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    new-instance v0, Lcom/termux/app/ux/UxOvpnEditor$5$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxOvpnEditor$5$1;-><init>(Lcom/termux/app/ux/UxOvpnEditor$5;)V

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxAppPicker;->open(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V

    .line 539
    return-void
.end method
