.class Lcom/termux/app/ux/UxLinuxActivity$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->onBackPressed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 178
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$000(Lcom/termux/app/ux/UxLinuxActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 179
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxLinuxActivity;->access$100(Lcom/termux/app/ux/UxLinuxActivity;Z)V

    .line 181
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$200(Lcom/termux/app/ux/UxLinuxActivity;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 182
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->access$300(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 184
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxLinuxActivity;->finish()V

    .line 185
    return-void
.end method
