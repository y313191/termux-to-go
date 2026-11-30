.class public final synthetic Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/termux/shared/termux/interact/TextInputDialogUtils$TextSetListener;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

.field public final synthetic f$1:Lcom/termux/terminal/TerminalSession;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;Lcom/termux/terminal/TerminalSession;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient$$ExternalSyntheticLambda1;->f$0:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    iput-object p2, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient$$ExternalSyntheticLambda1;->f$1:Lcom/termux/terminal/TerminalSession;

    return-void
.end method


# virtual methods
.method public final onTextSet(Ljava/lang/String;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient$$ExternalSyntheticLambda1;->f$0:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient$$ExternalSyntheticLambda1;->f$1:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v0, v1, p1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->lambda$renameSession$0$com-termux-app-terminal-TermuxTerminalSessionActivityClient(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V

    return-void
.end method
