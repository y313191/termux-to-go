.class public final synthetic Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/datasource/DataSource$Factory;


# instance fields
.field public final synthetic f$0:Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$$ExternalSyntheticLambda1;->f$0:Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;

    return-void
.end method


# virtual methods
.method public final createDataSource()Landroidx/media3/datasource/DataSource;
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$$ExternalSyntheticLambda1;->f$0:Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->lambda$new$0(Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;)Landroidx/media3/datasource/DataSource;

    move-result-object v0

    return-object v0
.end method
