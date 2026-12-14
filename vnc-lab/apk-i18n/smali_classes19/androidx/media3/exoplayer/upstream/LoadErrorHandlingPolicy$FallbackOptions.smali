.class public final Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;
.super Ljava/lang/Object;
.source "LoadErrorHandlingPolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FallbackOptions"
.end annotation


# instance fields
.field public final locationSteeringActive:Z

.field public final numberOfExcludedLocations:I

.field public final numberOfExcludedTracks:I

.field public final numberOfLocations:I

.field public final numberOfTracks:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 6
    .param p1, "numberOfLocations"    # I
    .param p2, "numberOfExcludedLocations"    # I
    .param p3, "numberOfTracks"    # I
    .param p4, "numberOfExcludedTracks"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 129
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;-><init>(IIIIZ)V

    .line 135
    return-void
.end method

.method public constructor <init>(IIIIZ)V
    .locals 0
    .param p1, "numberOfLocations"    # I
    .param p2, "numberOfExcludedLocations"    # I
    .param p3, "numberOfTracks"    # I
    .param p4, "numberOfExcludedTracks"    # I
    .param p5, "locationSteeringActive"    # Z

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    iput p1, p0, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;->numberOfLocations:I

    .line 145
    iput p2, p0, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;->numberOfExcludedLocations:I

    .line 146
    iput p3, p0, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;->numberOfTracks:I

    .line 147
    iput p4, p0, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;->numberOfExcludedTracks:I

    .line 148
    iput-boolean p5, p0, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;->locationSteeringActive:Z

    .line 149
    return-void
.end method


# virtual methods
.method public isFallbackAvailable(I)Z
    .locals 4
    .param p1, "type"    # I

    .line 153
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 154
    iget v2, p0, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;->numberOfLocations:I

    iget v3, p0, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;->numberOfExcludedLocations:I

    sub-int/2addr v2, v3

    if-le v2, v1, :cond_1

    move v0, v1

    goto :goto_0

    .line 155
    :cond_0
    iget v2, p0, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;->numberOfTracks:I

    iget v3, p0, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;->numberOfExcludedTracks:I

    sub-int/2addr v2, v3

    if-le v2, v1, :cond_1

    move v0, v1

    .line 153
    :cond_1
    :goto_0
    return v0
.end method
