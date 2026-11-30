.class Lcom/termux/app/ux/UxLinuxActivity$15$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$15;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$15;)V
    .locals 0

    .line 854
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$15$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 857
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$15$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$15;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$15;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3102(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 858
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$15$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$15;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$15;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$1300(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 859
    return-void
.end method
