.class public final synthetic Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda10;->f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    iput-wide p2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda10;->f$1:J

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda10;->f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    iget-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda10;->f$1:J

    invoke-static {v0, v1, v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->$r8$lambda$h9E6QttMixeXdj-ZI7DOrohugnA(Lorg/mozilla/gecko/media/GeckoHlsPlayer;J)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
