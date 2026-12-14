.class public final synthetic Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoView;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->$r8$lambda$Kz7UmDq4ypAKOuoUjdK5rjR4GSA(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    return-object v0
.end method
