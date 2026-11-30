.class Lcom/termux/app/ux/UxVncPage$1;
.super Ljava/lang/Object;
.source "UxVncPage.java"

# interfaces
.implements Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVncPage;->buildOverlay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVncPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVncPage;)V
    .locals 0
    .param p1, "this$0"    # Lcom/termux/app/ux/UxVncPage;

    .line 179
    iput-object p1, p0, Lcom/termux/app/ux/UxVncPage$1;->this$0:Lcom/termux/app/ux/UxVncPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onConnected$0$com-termux-app-ux-UxVncPage$1()V
    .locals 2

    .line 183
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage$1;->this$0:Lcom/termux/app/ux/UxVncPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVncPage;->access$000(Lcom/termux/app/ux/UxVncPage;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public onConnected(II)V
    .locals 4
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 181
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage$1;->this$0:Lcom/termux/app/ux/UxVncPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVncPage;->access$000(Lcom/termux/app/ux/UxVncPage;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u8fde\u63a5 \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00d7"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u8f7b\u70b9=\u5de6\u952e \u957f\u6309=\u53f3\u952e \u53cc\u6307=\u4e2d\u952e \u6ed1\u52a8=\u79fb\u52a8\u6307\u9488"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage$1;->this$0:Lcom/termux/app/ux/UxVncPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVncPage;->access$000(Lcom/termux/app/ux/UxVncPage;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxVncPage$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxVncPage$1$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/ux/UxVncPage$1;)V

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 184
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage$1;->this$0:Lcom/termux/app/ux/UxVncPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVncPage;->access$100(Lcom/termux/app/ux/UxVncPage;)Lcom/termux/app/ux/vnc/VncSurfaceView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage$1;->this$0:Lcom/termux/app/ux/UxVncPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVncPage;->access$100(Lcom/termux/app/ux/UxVncPage;)Lcom/termux/app/ux/vnc/VncSurfaceView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->requestFocus()Z

    .line 185
    :cond_0
    return-void
.end method

.method public onDisconnected(Ljava/lang/String;)V
    .locals 2
    .param p1, "message"    # Ljava/lang/String;

    .line 187
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage$1;->this$0:Lcom/termux/app/ux/UxVncPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxVncPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "VNC \u5df2\u65ad\u5f00"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 188
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage$1;->this$0:Lcom/termux/app/ux/UxVncPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVncPage;->access$200(Lcom/termux/app/ux/UxVncPage;)V

    .line 189
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 3
    .param p1, "message"    # Ljava/lang/String;

    .line 191
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage$1;->this$0:Lcom/termux/app/ux/UxVncPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVncPage;->access$000(Lcom/termux/app/ux/UxVncPage;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8fde\u63a5\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 192
    iget-object v0, p0, Lcom/termux/app/ux/UxVncPage$1;->this$0:Lcom/termux/app/ux/UxVncPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVncPage;->access$000(Lcom/termux/app/ux/UxVncPage;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 193
    return-void
.end method
