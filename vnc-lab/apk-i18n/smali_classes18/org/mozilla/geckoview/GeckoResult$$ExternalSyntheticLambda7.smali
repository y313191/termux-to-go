.class public final synthetic Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$2:Lorg/mozilla/geckoview/GeckoResult$OnValueListener;

.field public final synthetic f$3:Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda7;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda7;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda7;->f$2:Lorg/mozilla/geckoview/GeckoResult$OnValueListener;

    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda7;->f$3:Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda7;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda7;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda7;->f$2:Lorg/mozilla/geckoview/GeckoResult$OnValueListener;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda7;->f$3:Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/geckoview/GeckoResult;->$r8$lambda$RSMFUiF1WOSdRYzVpkHVi_6SBnU(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)V

    return-void
.end method
