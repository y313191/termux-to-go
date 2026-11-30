.class Lcom/termux/app/ux/UxAutomationDrawer$3$1;
.super Ljava/lang/Object;
.source "UxAutomationDrawer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutomationDrawer$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxAutomationDrawer$3;

.field final synthetic val$found:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutomationDrawer$3;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 186
    iput-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$3$1;->this$1:Lcom/termux/app/ux/UxAutomationDrawer$3;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutomationDrawer$3$1;->val$found:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 189
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer$3$1;->this$1:Lcom/termux/app/ux/UxAutomationDrawer$3;

    iget-object v0, v0, Lcom/termux/app/ux/UxAutomationDrawer$3;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$3$1;->val$found:Ljava/util/List;

    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer$3$1;->this$1:Lcom/termux/app/ux/UxAutomationDrawer$3;

    iget-object v2, v2, Lcom/termux/app/ux/UxAutomationDrawer$3;->val$ctx:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->access$300(Lcom/termux/app/ux/UxAutomationDrawer;Ljava/util/List;Landroid/content/Context;)V

    .line 190
    return-void
.end method
