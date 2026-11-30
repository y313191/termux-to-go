.class Lcom/termux/app/ux/UxLinuxActivity$10;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->confirmRebuild()V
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

    .line 656
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 659
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const/4 p2, 0x1

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$3300(Lcom/termux/app/ux/UxLinuxActivity;ZZ)V

    .line 660
    return-void
.end method
