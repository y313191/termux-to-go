.class public final synthetic Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/process/GeckoProcessManager;

.field public final synthetic f$1:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;->f$0:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iput-object p2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;->f$1:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

    iput-object p3, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;->f$0:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;->f$1:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

    iget-object v2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;->f$2:Ljava/util/List;

    invoke-static {v0, v1, v2, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->$r8$lambda$ykElu-YM5ecT_e_WuoIjKbzAH98(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
