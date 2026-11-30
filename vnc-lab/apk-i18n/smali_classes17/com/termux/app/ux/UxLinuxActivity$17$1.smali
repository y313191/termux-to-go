.class Lcom/termux/app/ux/UxLinuxActivity$17$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$17;

.field final synthetic val$code:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$17;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1042
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$17$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$17;

    iput p2, p0, Lcom/termux/app/ux/UxLinuxActivity$17$1;->val$code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1045
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$17$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$17;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$17;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity$17$1;->val$code:I

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$4800(Lcom/termux/app/ux/UxLinuxActivity;I)V

    .line 1046
    return-void
.end method
