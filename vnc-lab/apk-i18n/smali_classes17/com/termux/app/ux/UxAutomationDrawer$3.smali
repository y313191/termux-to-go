.class Lcom/termux/app/ux/UxAutomationDrawer$3;
.super Ljava/lang/Object;
.source "UxAutomationDrawer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutomationDrawer;->reload()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAutomationDrawer;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutomationDrawer;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 182
    iput-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$3;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutomationDrawer$3;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 185
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer$3;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    invoke-static {v0}, Lcom/termux/app/ux/UxAutomationDrawer;->access$200(Lcom/termux/app/ux/UxAutomationDrawer;)Ljava/util/List;

    move-result-object v0

    .line 186
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$3;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    new-instance v2, Lcom/termux/app/ux/UxAutomationDrawer$3$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxAutomationDrawer$3$1;-><init>(Lcom/termux/app/ux/UxAutomationDrawer$3;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->post(Ljava/lang/Runnable;)Z

    .line 192
    return-void
.end method
