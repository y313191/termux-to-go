.class public final synthetic Lcom/termux/app/TermuxInstaller$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/ProgressDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/app/ProgressDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/TermuxInstaller$1$$ExternalSyntheticLambda0;->f$0:Landroid/app/ProgressDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/termux/app/TermuxInstaller$1$$ExternalSyntheticLambda0;->f$0:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/termux/app/TermuxInstaller$1;->lambda$run$0(Landroid/app/ProgressDialog;)V

    return-void
.end method
