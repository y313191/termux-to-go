.class Lcom/termux/app/ux/UxAutomationDrawer$4;
.super Ljava/lang/Object;
.source "UxAutomationDrawer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$ready:Z

.field final synthetic val$suite:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutomationDrawer;ZLandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 297
    iput-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    iput-boolean p2, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->val$ready:Z

    iput-object p3, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->val$ctx:Landroid/content/Context;

    iput-object p4, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->val$distro:Ljava/lang/String;

    iput-object p5, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->val$suite:Ljava/lang/String;

    iput-object p6, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->val$arch:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 300
    iget-boolean p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->val$ready:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->val$distro:Ljava/lang/String;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->val$suite:Ljava/lang/String;

    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->val$arch:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->enterContainer(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 301
    return-void

    .line 303
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$4;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    invoke-static {p1}, Lcom/termux/app/ux/UxAutomationDrawer;->access$100(Lcom/termux/app/ux/UxAutomationDrawer;)V

    .line 304
    return-void
.end method
