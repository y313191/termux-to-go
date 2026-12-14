.class public final synthetic Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/process/GeckoProcessManager;

.field public final synthetic f$1:Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

.field public final synthetic f$2:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;->f$0:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iput-object p2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;->f$1:Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    iput-object p3, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;->f$2:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;->f$0:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;->f$1:Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    iget-object v2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;->f$2:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

    check-cast p1, Lorg/mozilla/gecko/process/IChildProcess;

    invoke-static {v0, v1, v2, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->$r8$lambda$S9gnY5T9awxcsiZy_AR_s5dYSwU(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/IChildProcess;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
