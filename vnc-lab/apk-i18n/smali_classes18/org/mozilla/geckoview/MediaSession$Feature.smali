.class public Lorg/mozilla/geckoview/MediaSession$Feature;
.super Ljava/lang/Object;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Feature"
.end annotation


# static fields
.field public static final FOCUS:J = 0x200L

.field public static final NEXT_TRACK:J = 0x80L

.field public static final NONE:J = 0x0L

.field public static final PAUSE:J = 0x2L

.field public static final PLAY:J = 0x1L

.field public static final PREVIOUS_TRACK:J = 0x100L

.field public static final SEEK_BACKWARD:J = 0x20L

.field public static final SEEK_FORWARD:J = 0x10L

.field public static final SEEK_TO:J = 0x8L

.field public static final SKIP_AD:J = 0x40L

.field public static final STOP:J = 0x4L


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 573
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)J
    .locals 7

    .line 615
    nop

    .line 616
    const-string v0, "play"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    const-wide/16 v3, 0x1

    goto :goto_0

    :cond_0
    move-wide v3, v1

    :goto_0
    or-long/2addr v3, v1

    .line 617
    const-string v0, "pause"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/16 v5, 0x2

    goto :goto_1

    :cond_1
    move-wide v5, v1

    :goto_1
    or-long/2addr v3, v5

    .line 618
    const-string v0, "stop"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide/16 v5, 0x4

    goto :goto_2

    :cond_2
    move-wide v5, v1

    :goto_2
    or-long/2addr v3, v5

    .line 619
    const-string v0, "seekto"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-wide/16 v5, 0x8

    goto :goto_3

    :cond_3
    move-wide v5, v1

    :goto_3
    or-long/2addr v3, v5

    .line 620
    const-string v0, "seekforward"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-wide/16 v5, 0x10

    goto :goto_4

    :cond_4
    move-wide v5, v1

    :goto_4
    or-long/2addr v3, v5

    .line 621
    const-string v0, "seekbackward"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-wide/16 v5, 0x20

    goto :goto_5

    :cond_5
    move-wide v5, v1

    :goto_5
    or-long/2addr v3, v5

    .line 622
    const-string v0, "nexttrack"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-wide/16 v5, 0x80

    goto :goto_6

    :cond_6
    move-wide v5, v1

    :goto_6
    or-long/2addr v3, v5

    .line 623
    const-string v0, "previoustrack"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-wide/16 v5, 0x100

    goto :goto_7

    :cond_7
    move-wide v5, v1

    :goto_7
    or-long/2addr v3, v5

    .line 624
    const-string v0, "skipad"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-wide/16 v5, 0x40

    goto :goto_8

    :cond_8
    move-wide v5, v1

    :goto_8
    or-long/2addr v3, v5

    .line 625
    const-string v0, "focus"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    const-wide/16 v1, 0x200

    :cond_9
    or-long v0, v3, v1

    .line 615
    return-wide v0
.end method
