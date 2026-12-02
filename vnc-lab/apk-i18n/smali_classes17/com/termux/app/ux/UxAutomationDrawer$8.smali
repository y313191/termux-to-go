.class Lcom/termux/app/ux/UxAutomationDrawer$8;
.super Ljava/lang/Object;
.source "UxAutomationDrawer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutomationDrawer;->probeQinglong()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAutomationDrawer;

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutomationDrawer;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 426
    iput-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$8;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    iput p2, p0, Lcom/termux/app/ux/UxAutomationDrawer$8;->val$token:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 428
    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->httpAlive()Z

    move-result v0

    .line 429
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$8;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    new-instance v2, Lcom/termux/app/ux/UxAutomationDrawer$8$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxAutomationDrawer$8$1;-><init>(Lcom/termux/app/ux/UxAutomationDrawer$8;Z)V

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->post(Ljava/lang/Runnable;)Z

    .line 439
    return-void
.end method
