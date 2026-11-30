.class Lcom/termux/app/ux/ServicePanelView$18;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView;->openTunnelConfig()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/ServicePanelView;

.field final synthetic val$eHost:Landroid/widget/EditText;

.field final synthetic val$eKeep:Landroid/widget/EditText;

.field final synthetic val$ePort:Landroid/widget/EditText;

.field final synthetic val$eRemote:Landroid/widget/EditText;

.field final synthetic val$eToken:Landroid/widget/EditText;

.field final synthetic val$eUser:Landroid/widget/EditText;

.field final synthetic val$eng:[I

.field final synthetic val$local:[I

.field final synthetic val$preset:[I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView;[ILandroid/widget/EditText;[ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;[ILandroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1001
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iput-object p2, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eng:[I

    iput-object p3, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eKeep:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$preset:[I

    iput-object p5, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eHost:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$ePort:Landroid/widget/EditText;

    iput-object p7, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eToken:Landroid/widget/EditText;

    iput-object p8, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eUser:Landroid/widget/EditText;

    iput-object p9, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$local:[I

    iput-object p10, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eRemote:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 9

    .line 1003
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eng:[I

    const/4 v0, 0x0

    aget p2, p2, v0

    invoke-static {p1, p2}, Lcom/termux/app/ux/ServicePanelView;->access$2100(Lcom/termux/app/ux/ServicePanelView;I)V

    .line 1004
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eng:[I

    aget p1, p1, v0

    if-nez p1, :cond_0

    .line 1005
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {p1}, Lcom/termux/app/ux/ServicePanelView;->access$1500(Lcom/termux/app/ux/ServicePanelView;)Landroid/app/Activity;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eKeep:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v0}, Lcom/termux/app/ux/ServicePanelView;->access$2200(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/BoreTunnel;->setWantedPort(Landroid/content/Context;I)V

    goto :goto_0

    .line 1007
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {p1}, Lcom/termux/app/ux/ServicePanelView;->access$1500(Lcom/termux/app/ux/ServicePanelView;)Landroid/app/Activity;

    move-result-object v1

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$preset:[I

    aget v2, p1, v0

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eHost:Landroid/widget/EditText;

    .line 1008
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$ePort:Landroid/widget/EditText;

    .line 1009
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x1b58

    invoke-static {p1, p2}, Lcom/termux/app/ux/ServicePanelView;->access$2200(Ljava/lang/String;I)I

    move-result v4

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eToken:Landroid/widget/EditText;

    .line 1010
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eUser:Landroid/widget/EditText;

    .line 1011
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$local:[I

    aget v7, p1, v0

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->val$eRemote:Landroid/widget/EditText;

    .line 1013
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/termux/app/ux/ServicePanelView;->access$2200(Ljava/lang/String;I)I

    move-result v8

    .line 1007
    invoke-static/range {v1 .. v8}, Lcom/termux/app/ux/FrpClient;->save(Landroid/content/Context;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;II)V

    .line 1015
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {p1}, Lcom/termux/app/ux/ServicePanelView;->access$2300(Lcom/termux/app/ux/ServicePanelView;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1016
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/termux/app/ux/ServicePanelView$18$1;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/ServicePanelView$18$1;-><init>(Lcom/termux/app/ux/ServicePanelView$18;)V

    const-string v0, "tunnel-restart"

    invoke-direct {p1, p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1036
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 1037
    goto :goto_1

    .line 1038
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView$18;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {p1}, Lcom/termux/app/ux/ServicePanelView;->access$000(Lcom/termux/app/ux/ServicePanelView;)V

    .line 1040
    :goto_1
    return-void
.end method
