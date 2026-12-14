.class public final synthetic Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda8;->f$0:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda8;->f$0:Ljava/lang/Throwable;

    check-cast p1, Ljava/lang/Void;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$handleBindError$0(Ljava/lang/Throwable;Ljava/lang/Void;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
