.class Lcom/termux/app/ux/UxLinuxActivity$20$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$20;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$20;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$20;)V
    .locals 0

    .line 1350
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$20$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$20;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1353
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$20$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$20;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$20;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5200(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    .line 1354
    return-void
.end method
