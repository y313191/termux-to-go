.class public final Lorg/mozilla/gecko/gfx/PanningPerfAPI;
.super Ljava/lang/Object;
.source "PanningPerfAPI.java"


# static fields
.field private static final EXPECTED_FRAME_COUNT:I = 0x800

.field private static final LOGTAG:Ljava/lang/String; = "GeckoPanningPerfAPI"

.field private static mFrameStartTime:J

.field private static mFrameTimes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static mRecordingFrames:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static initialiseRecordingArrays()V
    .locals 2

    .line 25
    sget-object v0, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mFrameTimes:Ljava/util/List;

    if-nez v0, :cond_0

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x800

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mFrameTimes:Ljava/util/List;

    goto :goto_0

    .line 28
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mFrameTimes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 30
    :goto_0
    return-void
.end method

.method public static recordFrameTime()V
    .locals 5

    .line 53
    sget-boolean v0, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mRecordingFrames:Z

    if-eqz v0, :cond_0

    .line 54
    sget-object v0, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mFrameTimes:Ljava/util/List;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sget-wide v3, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mFrameStartTime:J

    sub-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    :cond_0
    return-void
.end method

.method public static startCheckerboardRecording()V
    .locals 1

    .line 59
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public static startFrameTimeRecording()V
    .locals 2

    .line 33
    sget-boolean v0, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mRecordingFrames:Z

    if-eqz v0, :cond_0

    .line 34
    const-string v0, "GeckoPanningPerfAPI"

    const-string v1, "Error: startFrameTimeRecording() called while already recording!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    return-void

    .line 37
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mRecordingFrames:Z

    .line 38
    invoke-static {}, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->initialiseRecordingArrays()V

    .line 39
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mFrameStartTime:J

    .line 40
    return-void
.end method

.method public static stopCheckerboardRecording()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 63
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public static stopFrameTimeRecording()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 43
    sget-boolean v0, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mRecordingFrames:Z

    if-nez v0, :cond_0

    .line 44
    const-string v0, "GeckoPanningPerfAPI"

    const-string v1, "Error: stopFrameTimeRecording() called when not recording!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    const/4 v0, 0x0

    return-object v0

    .line 47
    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mRecordingFrames:Z

    .line 48
    sget-object v0, Lorg/mozilla/gecko/gfx/PanningPerfAPI;->mFrameTimes:Ljava/util/List;

    return-object v0
.end method
