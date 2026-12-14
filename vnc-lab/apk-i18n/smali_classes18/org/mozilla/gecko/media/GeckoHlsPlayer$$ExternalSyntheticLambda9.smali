.class public final synthetic Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroidx/media3/common/TrackGroup;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/common/TrackGroup;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda9;->f$0:Landroidx/media3/common/TrackGroup;

    iput p2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda9;->f$1:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda9;->f$0:Landroidx/media3/common/TrackGroup;

    iget v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda9;->f$1:I

    check-cast p1, Landroidx/media3/common/Tracks$Group;

    invoke-static {v0, v1, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$getTrackStatusString$0(Landroidx/media3/common/TrackGroup;ILandroidx/media3/common/Tracks$Group;)Z

    move-result p1

    return p1
.end method
