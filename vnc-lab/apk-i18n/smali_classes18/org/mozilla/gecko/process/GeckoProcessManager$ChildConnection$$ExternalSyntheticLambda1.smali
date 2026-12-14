.class public final synthetic Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$1:Lorg/mozilla/gecko/process/ServiceAllocator$BindException;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/process/ServiceAllocator$BindException;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection$$ExternalSyntheticLambda1;->f$1:Lorg/mozilla/gecko/process/ServiceAllocator$BindException;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection$$ExternalSyntheticLambda1;->f$1:Lorg/mozilla/gecko/process/ServiceAllocator$BindException;

    check-cast p1, Ljava/lang/Void;

    invoke-static {v0, v1, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->lambda$completeFailedBind$0(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/process/ServiceAllocator$BindException;Ljava/lang/Void;)V

    return-void
.end method
