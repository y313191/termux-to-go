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

    .line 270
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iput p2, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 273
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$400(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/Process;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 274
    return-void

    .line 276
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$500(Lcom/termux/app/ux/UxLinuxActivity;)I

    move-result p1

    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->val$index:I

    if-ne p1, v0, :cond_1

    .line 277
    return-void

    .line 279
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->val$index:I

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$502(Lcom/termux/app/ux/UxLinuxActivity;I)I

    .line 280
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v0, "ux_linux"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->val$index:I

    .line 281
    const-string v2, "selected"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 284
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$602(Lcom/termux/app/ux/UxLinuxActivity;I)I

    .line 285
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$700(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 286
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$800(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    if-eqz p1, :cond_2

    .line 287
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$800(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 289
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$902(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 290
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1002(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 291
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$1102(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 292
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1202(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 293
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1300(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 294
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1400(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 295
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1500(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 296
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1600(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 297
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$3;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1700(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 298
    return-void
.end method
