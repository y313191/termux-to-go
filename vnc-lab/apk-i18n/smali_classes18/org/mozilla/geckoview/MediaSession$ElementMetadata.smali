.class public Lorg/mozilla/geckoview/MediaSession$ElementMetadata;
.super Ljava/lang/Object;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ElementMetadata"
.end annotation


# instance fields
.field public final audioTrackCount:I

.field public final duration:D

.field public final height:J

.field public final source:Ljava/lang/String;

.field public final videoTrackCount:I

.field public final width:J


# direct methods
.method public constructor <init>(Ljava/lang/String;DJJII)V
    .locals 0

    .line 373
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 374
    iput-object p1, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->source:Ljava/lang/String;

    .line 375
    iput-wide p2, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->duration:D

    .line 376
    iput-wide p4, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->width:J

    .line 377
    iput-wide p6, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->height:J

    .line 378
    iput p8, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->audioTrackCount:I

    .line 379
    iput p9, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->videoTrackCount:I

    .line 380
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$ElementMetadata;
    .locals 12

    .line 384
    new-instance v10, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    .line 385
    const-string v0, "src"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 386
    const-string v0, "duration"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v0, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v2

    .line 387
    const-string v0, "width"

    const-wide/16 v4, 0x0

    invoke-virtual {p0, v0, v4, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 388
    const-string v0, "height"

    invoke-virtual {p0, v0, v4, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 389
    const-string v0, "audioTrackCount"

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 390
    const-string v0, "videoTrackCount"

    invoke-virtual {p0, v0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    move-object v0, v10

    move-wide v4, v6

    move-wide v6, v8

    move v8, v11

    move v9, p0

    invoke-direct/range {v0 .. v9}, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;-><init>(Ljava/lang/String;DJJII)V

    .line 384
    return-object v10
.end method
