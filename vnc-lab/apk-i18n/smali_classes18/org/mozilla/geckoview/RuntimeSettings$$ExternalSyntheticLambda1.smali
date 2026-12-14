.class public final synthetic Lorg/mozilla/geckoview/RuntimeSettings$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Landroidx/collection/ArrayMap;


# direct methods
.method public synthetic constructor <init>(Landroidx/collection/ArrayMap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings$$ExternalSyntheticLambda1;->f$0:Landroidx/collection/ArrayMap;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$$ExternalSyntheticLambda1;->f$0:Landroidx/collection/ArrayMap;

    check-cast p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->lambda$getPrefsMap$0(Landroidx/collection/ArrayMap;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V

    return-void
.end method
