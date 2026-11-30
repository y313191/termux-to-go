.class public final synthetic Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/terminal/TermuxTerminalViewClient;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda2;->f$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda2;->f$0:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->lambda$getShowSoftKeyboardRunnable$0$com-termux-app-terminal-TermuxTerminalViewClient()V

    return-void
.end method
