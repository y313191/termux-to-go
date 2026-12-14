.class public Lorg/mozilla/geckoview/MediaSession$PositionState;
.super Ljava/lang/Object;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PositionState"
.end annotation


# instance fields
.field public final duration:D

.field public final playbackRate:D

.field public final position:D


# direct methods
.method protected constructor <init>(DDD)V
    .locals 0

    .line 523
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 524
    iput-wide p1, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->duration:D

    .line 525
    iput-wide p3, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->position:D

    .line 526
    iput-wide p5, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->playbackRate:D

    .line 527
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$PositionState;
    .locals 8

    .line 530
    new-instance v7, Lorg/mozilla/geckoview/MediaSession$PositionState;

    .line 531
    const-string v0, "duration"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 532
    const-string v0, "position"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    .line 533
    const-string v0, "playbackRate"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/geckoview/MediaSession$PositionState;-><init>(DDD)V

    .line 530
    return-object v7
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 4

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PositionState {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 539
    nop

    .line 540
    const-string v1, "duration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->duration:D

    .line 541
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 542
    const-string v2, ", position="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->position:D

    .line 543
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 544
    const-string v2, ", playbackRate="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->playbackRate:D

    .line 545
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 546
    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 547
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
