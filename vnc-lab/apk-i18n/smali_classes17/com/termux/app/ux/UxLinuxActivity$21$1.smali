.class Lcom/termux/app/ux/UxLinuxActivity$21$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$21;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$21;)V
    .locals 0

    .line 1420
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1423
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5300(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    .line 1424
    return-void
.end method
