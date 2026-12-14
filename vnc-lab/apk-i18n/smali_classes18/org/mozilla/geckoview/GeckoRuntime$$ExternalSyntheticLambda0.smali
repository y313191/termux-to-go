.class public final synthetic Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoRuntime;

.field public final synthetic f$1:Landroid/app/PendingIntent;

.field public final synthetic f$2:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoRuntime;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda0;->f$1:Landroid/app/PendingIntent;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda0;->f$2:Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoRuntime;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda0;->f$1:Landroid/app/PendingIntent;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda0;->f$2:Lorg/mozilla/geckoview/GeckoResult;

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoRuntime;->$r8$lambda$xJWGOWpUkMPvO4aE6p-g1-D-E1s(Lorg/mozilla/geckoview/GeckoRuntime;Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method
