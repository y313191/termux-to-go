.class Lcom/termux/app/ux/UxLinuxActivity$25;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->writeWhenReady(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$attempt:I

.field final synthetic val$text:Ljava/lang/String;

.field final synthetic val$ts:Lcom/termux/terminal/TerminalSession;


# direct methods
.method constructor <init>(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1567
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$25;->val$ts:Lcom/termux/terminal/TerminalSession;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$25;->val$text:Ljava/lang/String;

    iput p3, p0, Lcom/termux/app/ux/UxLinuxActivity$25;->val$attempt:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1570
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$25;->val$ts:Lcom/termux/terminal/TerminalSession;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$25;->val$text:Ljava/lang/String;

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity$25;->val$attempt:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$5600(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    .line 1571
    return-void
.end method
