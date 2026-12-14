.class public final synthetic Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoRuntime;

.field public final synthetic f$1:Lorg/mozilla/geckoview/WebNotification;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda7;->f$0:Lorg/mozilla/geckoview/GeckoRuntime;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda7;->f$1:Lorg/mozilla/geckoview/WebNotification;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda7;->f$0:Lorg/mozilla/geckoview/GeckoRuntime;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda7;->f$1:Lorg/mozilla/geckoview/WebNotification;

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoRuntime;->$r8$lambda$adRfuUSBVyxUapOTU_egxaGu88U(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V

    return-void
.end method
