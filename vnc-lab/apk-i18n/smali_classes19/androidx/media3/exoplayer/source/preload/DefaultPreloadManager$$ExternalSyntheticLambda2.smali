.class public final synthetic Landroidx/media3/exoplayer/source/preload/DefaultPreloadManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/exoplayer/trackselection/TrackSelector$InvalidationListener;


# instance fields
.field public final synthetic f$0:Landroidx/media3/exoplayer/trackselection/TrackSelector;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/exoplayer/trackselection/TrackSelector;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/source/preload/DefaultPreloadManager$$ExternalSyntheticLambda2;->f$0:Landroidx/media3/exoplayer/trackselection/TrackSelector;

    return-void
.end method


# virtual methods
.method public final onTrackSelectionsInvalidated(Landroidx/media3/common/TrackSelectionParameters;)V
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/media3/exoplayer/source/preload/DefaultPreloadManager$$ExternalSyntheticLambda2;->f$0:Landroidx/media3/exoplayer/trackselection/TrackSelector;

    invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/trackselection/TrackSelector;->onParametersActivated(Landroidx/media3/common/TrackSelectionParameters;)V

    return-void
.end method
