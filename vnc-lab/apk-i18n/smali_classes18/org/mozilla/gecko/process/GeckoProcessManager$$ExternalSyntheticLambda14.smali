.class public final synthetic Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda14;->f$0:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda14;->f$0:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->$r8$lambda$fWrsn8ITTUkpUyE-tfTX1sjK2UU(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V

    return-void
.end method
