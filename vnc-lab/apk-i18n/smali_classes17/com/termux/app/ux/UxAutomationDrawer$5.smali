.class Lcom/termux/app/ux/UxAutomationDrawer$5;
.super Ljava/lang/Object;
.source "UxAutomationDrawer.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutomationDrawer;->containerRow([Ljava/lang/String;Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAutomationDrawer;

.field final synthetic val$arch:Ljava/lang/String;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$distro:Ljava/lang/String;

.field final synthetic val$suite:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutomationDrawer;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 306
    iput-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$5;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutomationDrawer$5;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/termux/app/ux/UxAutomationDrawer$5;->val$distro:Ljava/lang/String;

    iput-object p4, p0, Lcom/termux/app/ux/UxAutomationDrawer$5;->val$suite:Ljava/lang/String;

    iput-object p5, p0, Lcom/termux/app/ux/UxAutomationDrawer$5;->val$arch:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 309
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$5;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer$5;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$5;->val$distro:Ljava/lang/String;

    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer$5;->val$suite:Ljava/lang/String;

    iget-object v3, p0, Lcom/termux/app/ux/UxAutomationDrawer$5;->val$arch:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->access$400(Lcom/termux/app/ux/UxAutomationDrawer;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    const/4 p1, 0x1

    return p1
.end method
