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

    .line 133
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 136
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxLinuxActivity;->access$000(Lcom/termux/app/ux/UxLinuxActivity;Z)V

    .line 137
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxLinuxActivity;->finish()V

    .line 138
    return-void
.end method
