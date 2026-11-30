.class Lcom/termux/app/ux/UxLinuxActivity$3;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 223
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iput p2, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 226
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$100(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/Process;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 227
    return-void

    .line 229
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$200(Lcom/termux/app/ux/UxLinuxActivity;)I

    move-result p1

    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->val$index:I

    if-ne p1, v0, :cond_1

    .line 230
    return-void

    .line 232
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->val$index:I

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$202(Lcom/termux/app/ux/UxLinuxActivity;I)I

    .line 233
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v0, "ux_linux"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->val$index:I

    .line 234
    const-string v2, "selected"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 237
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$302(Lcom/termux/app/ux/UxLinuxActivity;I)I

    .line 238
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$400(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 239
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 240
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 242
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$600(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 243
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$700(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 244
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$800(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 245
    return-void
.end method
