.class Lcom/termux/app/ux/UxOvpnEditor$1;
.super Ljava/lang/Object;
.source "UxOvpnEditor.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxOvpnEditor;->buildTopBar()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxOvpnEditor;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxOvpnEditor;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor$1;->this$0:Lcom/termux/app/ux/UxOvpnEditor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 116
    iget-object p1, p0, Lcom/termux/app/ux/UxOvpnEditor$1;->this$0:Lcom/termux/app/ux/UxOvpnEditor;

    invoke-static {p1}, Lcom/termux/app/ux/UxOvpnEditor;->access$000(Lcom/termux/app/ux/UxOvpnEditor;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 117
    return-void
.end method
