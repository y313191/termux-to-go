.class Lcom/termux/app/ux/UxLinuxActivity$11$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$11;

.field final synthetic val$code:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$11;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 667
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$11;

    iput p2, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->val$code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 670
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$11;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity$11$1;->val$code:I

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3300(Lcom/termux/app/ux/UxLinuxActivity;I)V

    .line 671
    return-void
.end method
