.class public final synthetic Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/GeckoThread;

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/gecko/GeckoThread;

    iput-object p2, p0, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/gecko/GeckoThread;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    check-cast p1, Ljava/lang/Void;

    invoke-static {v0, v1, p1}, Lorg/mozilla/gecko/GeckoThread;->$r8$lambda$gar-17I8S1oTE6yv94S41iYCeMc(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;Ljava/lang/Void;)V

    return-void
.end method
