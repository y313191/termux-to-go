.class Lcom/termux/app/ux/UxDarkModeHelper$1$1;
.super Ljava/lang/Object;
.source "UxDarkModeHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxDarkModeHelper$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxDarkModeHelper$1;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxDarkModeHelper$1;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/termux/app/ux/UxDarkModeHelper$1$1;->this$0:Lcom/termux/app/ux/UxDarkModeHelper$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 166
    iget-object v0, p0, Lcom/termux/app/ux/UxDarkModeHelper$1$1;->this$0:Lcom/termux/app/ux/UxDarkModeHelper$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxDarkModeHelper$1;->val$pill:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxDarkModeHelper$1$1;->this$0:Lcom/termux/app/ux/UxDarkModeHelper$1;

    iget-object v1, v1, Lcom/termux/app/ux/UxDarkModeHelper$1;->val$act:Landroid/app/Activity;

    invoke-static {v1}, Lcom/termux/app/ux/UxDarkModeHelper;->access$000(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    iget-object v0, p0, Lcom/termux/app/ux/UxDarkModeHelper$1$1;->this$0:Lcom/termux/app/ux/UxDarkModeHelper$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxDarkModeHelper$1;->val$desc:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxDarkModeHelper;->access$100()[Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxDarkModeHelper$1$1;->this$0:Lcom/termux/app/ux/UxDarkModeHelper$1;

    iget-object v2, v2, Lcom/termux/app/ux/UxDarkModeHelper$1;->val$act:Landroid/app/Activity;

    invoke-static {v2}, Lcom/termux/app/ux/UxDarkModeHelper;->access$200(Landroid/content/Context;)I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    iget-object v0, p0, Lcom/termux/app/ux/UxDarkModeHelper$1$1;->this$0:Lcom/termux/app/ux/UxDarkModeHelper$1;

    iget-object v0, v0, Lcom/termux/app/ux/UxDarkModeHelper$1;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/UxDarkModeHelper;->access$300(Landroid/app/Activity;)V

    .line 169
    return-void
.end method
