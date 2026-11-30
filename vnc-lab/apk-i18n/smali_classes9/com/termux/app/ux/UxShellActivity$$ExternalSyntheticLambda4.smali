.class public final synthetic Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxShellActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda4;->f$0:Lcom/termux/app/ux/UxShellActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda4;->f$0:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->lambda$refreshSessionsAfterClose$5$com-termux-app-ux-UxShellActivity()V

    return-void
.end method
