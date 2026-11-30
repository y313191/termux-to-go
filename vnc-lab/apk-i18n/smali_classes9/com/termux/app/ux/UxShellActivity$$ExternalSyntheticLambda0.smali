.class public final synthetic Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxShellActivity;

.field public final synthetic f$1:Lcom/termux/terminal/TerminalSession;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda0;->f$0:Lcom/termux/app/ux/UxShellActivity;

    iput-object p2, p0, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda0;->f$1:Lcom/termux/terminal/TerminalSession;

    iput-object p3, p0, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda0;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda0;->f$0:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda0;->f$1:Lcom/termux/terminal/TerminalSession;

    iget-object v2, p0, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda0;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/termux/app/ux/UxShellActivity;->lambda$writeWhenReady$1$com-termux-app-ux-UxShellActivity(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    return-void
.end method
