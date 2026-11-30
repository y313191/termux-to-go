.class Lcom/termux/app/ux/UxLinuxActivity$21;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity;

.field final synthetic val$line:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1409
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->val$line:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1412
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$700(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v1, 0x5dc0

    if-le v0, v1, :cond_0

    .line 1413
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$700(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    const/16 v2, 0x1f40

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 1414
    if-lez v0, :cond_0

    .line 1415
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$700(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1418
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$700(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->val$line:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1419
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$608(Lcom/termux/app/ux/UxLinuxActivity;)I

    .line 1420
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$800(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1421
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$800(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$700(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1423
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5300(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1424
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5300(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$21$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$21$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$21;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 1431
    :cond_2
    return-void
.end method
