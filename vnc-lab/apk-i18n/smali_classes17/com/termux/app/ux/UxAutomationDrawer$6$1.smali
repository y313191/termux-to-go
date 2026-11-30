.class Lcom/termux/app/ux/UxAutomationDrawer$6$1;
.super Ljava/lang/Object;
.source "UxAutomationDrawer.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutomationDrawer$6;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxAutomationDrawer$6;

.field final synthetic val$dir:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutomationDrawer$6;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 337
    iput-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$6$1;->this$1:Lcom/termux/app/ux/UxAutomationDrawer$6;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutomationDrawer$6$1;->val$dir:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 340
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$6$1;->this$1:Lcom/termux/app/ux/UxAutomationDrawer$6;

    iget-object p1, p1, Lcom/termux/app/ux/UxAutomationDrawer$6;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    iget-object p2, p0, Lcom/termux/app/ux/UxAutomationDrawer$6$1;->val$dir:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxAutomationDrawer;->access$600(Lcom/termux/app/ux/UxAutomationDrawer;Ljava/io/File;)V

    .line 341
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$6$1;->this$1:Lcom/termux/app/ux/UxAutomationDrawer$6;

    iget-object p1, p1, Lcom/termux/app/ux/UxAutomationDrawer$6;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    invoke-static {p1}, Lcom/termux/app/ux/UxAutomationDrawer;->access$000(Lcom/termux/app/ux/UxAutomationDrawer;)V

    .line 342
    return-void
.end method
