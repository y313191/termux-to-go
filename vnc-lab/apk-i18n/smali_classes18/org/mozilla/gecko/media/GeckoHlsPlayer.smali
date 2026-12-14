.class public Lorg/mozilla/gecko/media/GeckoHlsPlayer;
.super Ljava/lang/Object;
.source "GeckoHlsPlayer.java"

# interfaces
.implements Lorg/mozilla/gecko/media/BaseHlsPlayer;
.implements Landroidx/media3/common/Player$Listener;
.implements Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;,
        Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;,
        Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;,
        Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;,
        Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DEFAULT_MAX_BUFFER_MS:I = 0x2710

.field private static final DEFAULT_MIN_BUFFER_MS:I = 0x1388

.field private static final LOGTAG:Ljava/lang/String; = "GeckoHlsPlayer"

.field private static final MAX_TIMELINE_ITEM_LINES:I = 0x3

.field private static final sPlayerId:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

.field private mComponentEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

.field private mComponentListener:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

.field private mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

.field private mDurationUs:J

.field private mExoplayerSuspended:Z

.field private mIsDemuxerInitDone:Z

.field private mIsPlayerInitDone:Z

.field private volatile mIsTimelineStatic:Z

.field private mMainHandler:Landroid/os/Handler;

.field private mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

.field private mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

.field private final mPlayerId:I

.field private mReleaseStarted:Z

.field private final mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

.field private mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

.field private mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

.field private mThread:Landroid/os/HandlerThread;

.field private mTrackSelector:Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

.field private final mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

.field private mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;


# direct methods
.method public static synthetic $r8$lambda$0zv1Mn4hBJZ66ATrvyCTG-s1YVc(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$play$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$3mlsio1A7dT9QSz8DIiLrAo0t2M(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$init$0(Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9auqgyOIOLQ2hfYddHmuasCildU(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$release$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$DGohKsSBCiYLQTqMjhqW1zKZzZQ(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Ljava/lang/Long;
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$getDuration$0()Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Go5cSnfHlBaFqVA6L_gF6HfAOes(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$resume$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$JXhGtUForf6sOdo2IBQwiEWTzzg(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$suspend$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$MxNBWvTlEDeWFUOUBG5wuWqxVsg(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/text/TextOutput;Landroidx/media3/exoplayer/metadata/MetadataOutput;)[Landroidx/media3/exoplayer/Renderer;
    .locals 0

    invoke-direct/range {p0 .. p5}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$createExoPlayer$0(Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/text/TextOutput;Landroidx/media3/exoplayer/metadata/MetadataOutput;)[Landroidx/media3/exoplayer/Renderer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Y33yyst3Qln6IAO3lj-cN8XbukM(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$pause$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$h9E6QttMixeXdj-ZI7DOrohugnA(Lorg/mozilla/gecko/media/GeckoHlsPlayer;J)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$seek$0(J)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vh17KXATuzlsO664E_IXzrrH_Lc(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Ljava/lang/Long;
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->lambda$getBufferedPosition$0()Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmComponentListener(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentListener:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsPlayerInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmReleaseStarted(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleaseStarted:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmResourceCallbacks(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTracksInfo(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheckInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->checkInitDone()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrunOnPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smassertTrue(Z)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 59
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->sPlayerId:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 349
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 84
    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PREPARING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    .line 94
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsTimelineStatic:Z

    .line 97
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    .line 98
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    .line 119
    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;-><init>(ZZ)V

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    .line 190
    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-direct {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;-><init>()V

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    .line 193
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 194
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    .line 199
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleaseStarted:Z

    .line 350
    sget-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->sPlayerId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    iput v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayerId:I

    .line 354
    return-void
.end method

.method private static assertTrue(Z)V
    .locals 0

    .line 205
    return-void
.end method

.method private awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1144
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 1147
    :try_start_0
    new-instance v0, Ljava/util/concurrent/FutureTask;

    invoke-direct {v0, p1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 1148
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1149
    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 1150
    :catch_0
    move-exception p1

    .line 1151
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private buildDataSourceFactory(Landroid/content/Context;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;
    .locals 4

    .line 325
    new-instance v0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    new-instance v1, Landroidx/media3/datasource/DefaultDataSource$Factory;

    new-instance v2, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;

    invoke-direct {v2, p0}, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;-><init>(Lorg/mozilla/gecko/media/HttpChannelDataSource$ChannelProvider;)V

    .line 329
    invoke-static {}, Lorg/mozilla/geckoview/GeckoSession;->getDefaultUserAgent()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;->setUserAgent(Ljava/lang/String;)Lorg/mozilla/gecko/media/HttpChannelDataSource$Factory;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Landroidx/media3/datasource/DefaultDataSource$Factory;-><init>(Landroid/content/Context;Landroidx/media3/datasource/DataSource$Factory;)V

    invoke-direct {v0, v1}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;-><init>(Landroidx/media3/datasource/DataSource$Factory;)V

    .line 325
    return-object v0
.end method

.method private declared-synchronized checkInitDone()V
    .locals 3

    monitor-enter p0

    .line 208
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleaseStarted:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->videoReady()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->audioReady()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 225
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasAudio()Z

    move-result v1

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasVideo()Z

    move-result v2

    invoke-interface {v0, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onInitialized(ZZ)V

    .line 226
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 228
    :cond_1
    monitor-exit p0

    return-void

    .line 209
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    .line 207
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private createExoPlayer(Ljava/lang/String;)V
    .locals 9

    .line 729
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 731
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 732
    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentListener:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;

    .line 733
    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    .line 734
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    .line 736
    new-instance v1, Landroidx/media3/exoplayer/upstream/DefaultBandwidthMeter$Builder;

    invoke-direct {v1, v0}, Landroidx/media3/exoplayer/upstream/DefaultBandwidthMeter$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Landroidx/media3/exoplayer/upstream/DefaultBandwidthMeter$Builder;->build()Landroidx/media3/exoplayer/upstream/DefaultBandwidthMeter;

    move-result-object v1

    .line 739
    new-instance v2, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    new-instance v3, Landroidx/media3/exoplayer/trackselection/AdaptiveTrackSelection$Factory;

    invoke-direct {v3}, Landroidx/media3/exoplayer/trackselection/AdaptiveTrackSelection$Factory;-><init>()V

    invoke-direct {v2, v0, v3}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;-><init>(Landroid/content/Context;Landroidx/media3/exoplayer/trackselection/ExoTrackSelection$Factory;)V

    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTrackSelector:Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    .line 742
    const/4 v2, 0x2

    new-array v2, v2, [Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    .line 743
    new-instance v2, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-direct {v2, v3}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V

    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    .line 744
    new-instance v2, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-direct {v2, v3}, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V

    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    .line 745
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 746
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    .line 748
    new-instance v2, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    invoke-direct {v2}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;-><init>()V

    new-instance v3, Landroidx/media3/exoplayer/upstream/DefaultAllocator;

    const/high16 v6, 0x10000

    invoke-direct {v3, v5, v6}, Landroidx/media3/exoplayer/upstream/DefaultAllocator;-><init>(ZI)V

    .line 750
    invoke-virtual {v2, v3}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->setAllocator(Landroidx/media3/exoplayer/upstream/DefaultAllocator;)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    move-result-object v2

    .line 751
    const/16 v3, 0x1388

    const/16 v6, 0x2710

    const/16 v7, 0x3e8

    const/16 v8, 0x7d0

    invoke-virtual {v2, v3, v6, v7, v8}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->setBufferDurationsMs(IIII)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    move-result-object v2

    .line 756
    invoke-virtual {v2}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->build()Landroidx/media3/exoplayer/DefaultLoadControl;

    move-result-object v2

    .line 758
    new-instance v3, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    .line 764
    new-instance v6, Landroidx/media3/exoplayer/ExoPlayer$Builder;

    invoke-direct {v6, v0}, Landroidx/media3/exoplayer/ExoPlayer$Builder;-><init>(Landroid/content/Context;)V

    .line 766
    invoke-virtual {v6, v3}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setRenderersFactory(Landroidx/media3/exoplayer/RenderersFactory;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v3

    iget-object v6, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTrackSelector:Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    .line 767
    invoke-virtual {v3, v6}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setTrackSelector(Landroidx/media3/exoplayer/trackselection/TrackSelector;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v3

    .line 768
    invoke-virtual {v3, v2}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setLoadControl(Landroidx/media3/exoplayer/LoadControl;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v2

    .line 769
    invoke-virtual {v2, v1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setBandwidthMeter(Landroidx/media3/exoplayer/upstream/BandwidthMeter;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v1

    .line 770
    invoke-virtual {v1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->build()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    .line 771
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1, p0}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 773
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 774
    nop

    .line 775
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->buildDataSourceFactory(Landroid/content/Context;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object v0

    invoke-static {p1}, Landroidx/media3/common/MediaItem;->fromUri(Landroid/net/Uri;)Landroidx/media3/common/MediaItem;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->createMediaSource(Landroidx/media3/common/MediaItem;)Landroidx/media3/exoplayer/hls/HlsMediaSource;

    move-result-object p1

    .line 779
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0, v4}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 780
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0, p1}, Landroidx/media3/exoplayer/ExoPlayer;->setMediaSource(Landroidx/media3/exoplayer/source/MediaSource;)V

    .line 781
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->prepare()V

    .line 782
    iput-boolean v5, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 783
    return-void
.end method

.method private static getAdaptiveSupportString(II)Ljava/lang/String;
    .locals 1

    .line 701
    const/4 v0, 0x2

    if-ge p0, v0, :cond_0

    .line 702
    const-string p0, "N/A"

    return-object p0

    .line 704
    :cond_0
    sparse-switch p1, :sswitch_data_0

    .line 708
    const-string p0, "?"

    goto :goto_0

    .line 705
    :sswitch_0
    const-string p0, "YES"

    goto :goto_0

    .line 706
    :sswitch_1
    const-string p0, "YES_NOT_SEAMLESS"

    goto :goto_0

    .line 707
    :sswitch_2
    const-string p0, "NO"

    .line 704
    :goto_0
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_2
        0x8 -> :sswitch_1
        0x10 -> :sswitch_0
    .end sparse-switch
.end method

.method private getDuration()J
    .locals 2

    .line 333
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method private static getFormatSupportString(I)Ljava/lang/String;
    .locals 0

    .line 689
    packed-switch p0, :pswitch_data_0

    .line 695
    const-string p0, "?"

    goto :goto_0

    .line 690
    :pswitch_0
    const-string p0, "YES"

    goto :goto_0

    .line 691
    :pswitch_1
    const-string p0, "NO_EXCEEDS_CAPABILITIES"

    goto :goto_0

    .line 692
    :pswitch_2
    const-string p0, "NO_UNSUPPORTED_DRM"

    goto :goto_0

    .line 693
    :pswitch_3
    const-string p0, "NO_UNSUPPORTED_TYPE"

    goto :goto_0

    .line 694
    :pswitch_4
    const-string p0, "NO"

    .line 689
    :goto_0
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getStateString(I)Ljava/lang/String;
    .locals 0

    .line 679
    packed-switch p0, :pswitch_data_0

    .line 684
    const-string p0, "?"

    goto :goto_0

    .line 681
    :pswitch_0
    const-string p0, "E"

    goto :goto_0

    .line 683
    :pswitch_1
    const-string p0, "R"

    goto :goto_0

    .line 680
    :pswitch_2
    const-string p0, "B"

    goto :goto_0

    .line 682
    :pswitch_3
    const-string p0, "I"

    .line 679
    :goto_0
    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getTrackStatusString(Ljava/util/List;Landroidx/media3/common/TrackGroup;I)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/Tracks$Group;",
            ">;",
            "Landroidx/media3/common/TrackGroup;",
            "I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 715
    if-eqz p0, :cond_0

    .line 717
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 718
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda9;

    invoke-direct {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda9;-><init>(Landroidx/media3/common/TrackGroup;I)V

    .line 719
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 715
    :goto_0
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getTrackStatusString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getTrackStatusString(Z)Ljava/lang/String;
    .locals 0

    .line 724
    if-eqz p0, :cond_0

    const-string p0, "[X]"

    goto :goto_0

    :cond_0
    const-string p0, "[ ]"

    :goto_0
    return-object p0
.end method

.method private static getTrackTypeString(I)Ljava/lang/String;
    .locals 0

    .line 665
    packed-switch p0, :pswitch_data_0

    .line 674
    const-string p0, "?"

    goto :goto_0

    .line 673
    :pswitch_0
    const-string p0, "C"

    goto :goto_0

    .line 672
    :pswitch_1
    const-string p0, "M"

    goto :goto_0

    .line 671
    :pswitch_2
    const-string p0, "I"

    goto :goto_0

    .line 670
    :pswitch_3
    const-string p0, "T"

    goto :goto_0

    .line 669
    :pswitch_4
    const-string p0, "V"

    goto :goto_0

    .line 668
    :pswitch_5
    const-string p0, "A"

    goto :goto_0

    .line 667
    :pswitch_6
    const-string p0, "D"

    goto :goto_0

    .line 666
    :pswitch_7
    const-string p0, "U"

    .line 665
    :goto_0
    return-object p0

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private hasMappedTrack(Landroidx/media3/common/Tracks;)Z
    .locals 1

    .line 514
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTrackSelector:Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    invoke-virtual {p1}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;->getCurrentMappedTrackInfo()Landroidx/media3/exoplayer/trackselection/MappingTrackSelector$MappedTrackInfo;

    move-result-object p1

    .line 515
    if-nez p1, :cond_0

    .line 516
    const-string p1, "GeckoHlsPlayer"

    const-string v0, "No mapped track"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    const/4 p1, 0x0

    return p1

    .line 578
    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private isPlayerThread()Z
    .locals 2

    .line 1140
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private synthetic lambda$createExoPlayer$0(Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/text/TextOutput;Landroidx/media3/exoplayer/metadata/MetadataOutput;)[Landroidx/media3/exoplayer/Renderer;
    .locals 0

    .line 763
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    return-object p1
.end method

.method private synthetic lambda$getBufferedPosition$0()Ljava/lang/Long;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 846
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getBufferedPosition()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 850
    :goto_0
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$getDuration$0()Ljava/lang/Long;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 335
    nop

    .line 337
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isLiveStream()Z

    move-result v0

    if-nez v0, :cond_0

    .line 338
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 343
    :cond_0
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$getTrackStatusString$0(Landroidx/media3/common/TrackGroup;ILandroidx/media3/common/Tracks$Group;)Z
    .locals 1

    .line 720
    invoke-virtual {p2}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/media3/common/TrackGroup;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p2, p1}, Landroidx/media3/common/Tracks$Group;->isTrackSelected(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private synthetic lambda$init$0(Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V
    .locals 1

    .line 803
    monitor-enter p0

    .line 804
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleaseStarted:Z

    if-eqz v0, :cond_0

    .line 805
    monitor-exit p0

    return-void

    .line 807
    :cond_0
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 808
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->createExoPlayer(Ljava/lang/String;)V

    .line 809
    monitor-exit p0

    .line 810
    return-void

    .line 809
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private synthetic lambda$pause$0()V
    .locals 2

    .line 1057
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-eq v0, v1, :cond_0

    .line 1058
    return-void

    .line 1063
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PAUSED:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    .line 1064
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->suspendExoplayer()V

    .line 1065
    return-void
.end method

.method private synthetic lambda$play$0()V
    .locals 2

    .line 1041
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-ne v0, v1, :cond_0

    .line 1042
    return-void

    .line 1047
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    .line 1048
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V

    .line 1049
    return-void
.end method

.method private synthetic lambda$release$0()V
    .locals 2

    .line 1113
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1114
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0, p0}, Landroidx/media3/exoplayer/ExoPlayer;->removeListener(Landroidx/media3/common/Player$Listener;)V

    .line 1115
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->stop()V

    .line 1116
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->release()V

    .line 1117
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    .line 1118
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    .line 1119
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    .line 1121
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_1

    .line 1122
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 1123
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    .line 1125
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 1126
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    .line 1127
    return-void
.end method

.method private synthetic lambda$resume$0()V
    .locals 2

    .line 1024
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    if-nez v0, :cond_0

    .line 1025
    return-void

    .line 1027
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-ne v0, v1, :cond_1

    .line 1031
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V

    .line 1033
    :cond_1
    return-void
.end method

.method private synthetic lambda$seek$0(J)Ljava/lang/Boolean;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 949
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    if-eqz v0, :cond_0

    .line 950
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V

    .line 960
    :cond_0
    nop

    .line 961
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRenderers:[Lorg/mozilla/gecko/media/GeckoHlsRendererBase;

    array-length v2, v1

    const-wide v3, 0x7fffffffffffffffL

    move v5, v0

    move-wide v6, v3

    :goto_0
    if-ge v5, v2, :cond_4

    aget-object v8, v1, v5

    .line 962
    iget-object v9, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    if-ne v8, v9, :cond_1

    iget-object v9, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    .line 963
    invoke-virtual {v9}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->isVideoRendererEnabled()Z

    move-result v9

    if-eqz v9, :cond_1

    iget-object v9, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    .line 964
    invoke-virtual {v9}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasVideo()Z

    move-result v9

    if-nez v9, :cond_2

    :cond_1
    iget-object v9, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    if-ne v8, v9, :cond_3

    iget-object v9, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    .line 966
    invoke-virtual {v9}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->isAudioRendererEnabled()Z

    move-result v9

    if-eqz v9, :cond_3

    iget-object v9, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    .line 967
    invoke-virtual {v9}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasAudio()Z

    move-result v9

    if-eqz v9, :cond_3

    .line 969
    :cond_2
    invoke-virtual {v8}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->getFirstSamplePTS()J

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    .line 961
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 981
    :cond_4
    cmp-long v1, v6, v3

    const/4 v2, 0x1

    if-eqz v1, :cond_5

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v1, v6, v3

    if-eqz v1, :cond_5

    move v1, v2

    goto :goto_1

    :cond_5
    move v1, v0

    :goto_1
    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 982
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    const-wide/16 v3, 0x3e8

    div-long/2addr p1, v3

    div-long/2addr v6, v3

    sub-long/2addr p1, v6

    invoke-interface {v1, p1, p2}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 991
    nop

    .line 992
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 983
    :catch_0
    move-exception p1

    .line 984
    monitor-enter p0

    .line 985
    :try_start_1
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleaseStarted:Z

    if-eqz p1, :cond_6

    .line 986
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    monitor-exit p0

    return-object p1

    .line 988
    :cond_6
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    sget-object p2, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->UNKNOWN:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    invoke-virtual {p2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->code()I

    move-result p2

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onError(I)V

    .line 989
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 990
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 989
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private synthetic lambda$suspend$0()V
    .locals 2

    .line 1007
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    if-eqz v0, :cond_0

    .line 1008
    return-void

    .line 1010
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-eq v0, v1, :cond_1

    .line 1014
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->suspendExoplayer()V

    .line 1016
    :cond_1
    return-void
.end method

.method private static printTracks(Landroidx/media3/common/Tracks;)V
    .locals 8

    .line 629
    invoke-virtual {p0}, Landroidx/media3/common/Tracks;->isEmpty()Z

    move-result v0

    const-string v1, "GeckoHlsPlayer"

    if-eqz v0, :cond_0

    .line 630
    const-string p0, "onTracksChanged : No tracks:"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    return-void

    .line 633
    :cond_0
    const-string v0, "onTracksChanged : Tracks: ["

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 634
    nop

    .line 635
    invoke-virtual {p0}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object p0

    const/4 v0, 0x0

    move v2, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/Tracks$Group;

    .line 636
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  Group#"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " type="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 641
    invoke-virtual {v3}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v4

    invoke-static {v4}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getTrackTypeString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", selected="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 643
    invoke-virtual {v3}, Landroidx/media3/common/Tracks$Group;->isSelected()Z

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", supported="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 645
    invoke-virtual {v3}, Landroidx/media3/common/Tracks$Group;->isSupported()Z

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 636
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 646
    move v2, v0

    :goto_1
    iget v6, v3, Landroidx/media3/common/Tracks$Group;->length:I

    if-ge v2, v6, :cond_1

    .line 647
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "    Track#"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "selected="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 652
    invoke-virtual {v3, v2}, Landroidx/media3/common/Tracks$Group;->isTrackSelected(I)Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 654
    invoke-virtual {v3, v2}, Landroidx/media3/common/Tracks$Group;->isTrackSupported(I)Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", format="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 656
    invoke-virtual {v3, v2}, Landroidx/media3/common/Tracks$Group;->getTrackFormat(I)Landroidx/media3/common/Format;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", support="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 658
    invoke-virtual {v3, v2}, Landroidx/media3/common/Tracks$Group;->getTrackSupport(I)I

    move-result v7

    invoke-static {v7}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getFormatSupportString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 647
    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 646
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 660
    :cond_1
    move v2, v5

    goto/16 :goto_0

    .line 661
    :cond_2
    const-string p0, "]"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    return-void
.end method

.method private resumeExoplayer()V
    .locals 2

    .line 1082
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 1084
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v0, :cond_0

    .line 1085
    return-void

    .line 1087
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 1091
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 1092
    return-void
.end method

.method private runOnPlayerThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 1131
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 1132
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1133
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 1135
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1137
    :goto_1
    return-void
.end method

.method private suspendExoplayer()V
    .locals 2

    .line 1069
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 1071
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v0, :cond_0

    .line 1072
    return-void

    .line 1074
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    .line 1078
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    .line 1079
    return-void
.end method


# virtual methods
.method public declared-synchronized addDemuxerWrapperCallbackListener(Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;)V
    .locals 0

    monitor-enter p0

    .line 372
    :try_start_0
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 373
    monitor-exit p0

    return-void

    .line 371
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getAudioInfo(I)Lorg/mozilla/gecko/media/GeckoAudioInfo;
    .locals 11

    .line 905
    monitor-enter p0

    .line 909
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 910
    const-string v0, "GeckoHlsPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no render to get audio info from. Index : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 911
    monitor-exit p0

    return-object v1

    .line 913
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasAudio()Z

    move-result v0

    if-nez v0, :cond_1

    .line 914
    monitor-exit p0

    return-object v1

    .line 916
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object p1

    .line 917
    if-nez p1, :cond_2

    .line 918
    monitor-exit p0

    return-object v1

    .line 920
    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 927
    const-string v0, "audio/raw"

    iget-object v2, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 929
    iget-object v0, p1, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    iget-object v0, p1, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, [B

    :goto_0
    move-object v10, v1

    .line 930
    new-instance v0, Lorg/mozilla/gecko/media/GeckoAudioInfo;

    iget v3, p1, Landroidx/media3/common/Format;->sampleRate:I

    iget v4, p1, Landroidx/media3/common/Format;->channelCount:I

    .line 931
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getDuration()J

    move-result-wide v7

    iget-object v9, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    const/16 v5, 0x10

    const/4 v6, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v10}, Lorg/mozilla/gecko/media/GeckoAudioInfo;-><init>(IIIIJLjava/lang/String;[B)V

    .line 930
    return-object v0

    .line 920
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public getBufferedPosition()J
    .locals 2

    .line 842
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getId()I
    .locals 1

    .line 362
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayerId:I

    return v0
.end method

.method public declared-synchronized getNextKeyFrameTime()J
    .locals 2

    monitor-enter p0

    .line 999
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getNextKeyFrameTime()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const-wide v0, 0x7fffffffffffffffL

    :goto_0
    monitor-exit p0

    return-wide v0

    .line 999
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getNumberOfTracks(Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;)I
    .locals 1

    monitor-enter p0

    .line 860
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->VIDEO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    if-ne p1, v0, :cond_0

    .line 861
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->getNumOfVideoTracks()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    .line 862
    :cond_0
    :try_start_1
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->AUDIO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    if-ne p1, v0, :cond_1

    .line 863
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->getNumOfAudioTracks()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    .line 865
    :cond_1
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 859
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getSamples(Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;I)Ljava/util/concurrent/ConcurrentLinkedQueue;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;",
            "I)",
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/gecko/media/GeckoHLSSample;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 826
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->VIDEO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    if-ne p1, v0, :cond_1

    .line 827
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    if-eqz p1, :cond_0

    .line 828
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getQueuedSamples(I)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    goto :goto_0

    .line 829
    :cond_0
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 827
    :goto_0
    monitor-exit p0

    return-object p1

    .line 830
    :cond_1
    :try_start_1
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->AUDIO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    if-ne p1, v0, :cond_3

    .line 831
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    if-eqz p1, :cond_2

    .line 832
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mARenderer:Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;

    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->getQueuedSamples(I)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    goto :goto_1

    .line 833
    :cond_2
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 831
    :goto_1
    monitor-exit p0

    return-object p1

    .line 835
    :cond_3
    :try_start_2
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    .line 825
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getVideoInfo(I)Lorg/mozilla/gecko/media/GeckoVideoInfo;
    .locals 13

    .line 872
    monitor-enter p0

    .line 876
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 877
    const-string v0, "GeckoHlsPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no render to get video info from. Index : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 878
    monitor-exit p0

    return-object v1

    .line 880
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasVideo()Z

    move-result v0

    if-nez v0, :cond_1

    .line 881
    monitor-exit p0

    return-object v1

    .line 883
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mVRenderer:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object p1

    .line 884
    if-nez p1, :cond_2

    .line 885
    monitor-exit p0

    return-object v1

    .line 887
    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 888
    new-instance v12, Lorg/mozilla/gecko/media/GeckoVideoInfo;

    iget v1, p1, Landroidx/media3/common/Format;->width:I

    iget v2, p1, Landroidx/media3/common/Format;->height:I

    iget v3, p1, Landroidx/media3/common/Format;->width:I

    iget v4, p1, Landroidx/media3/common/Format;->height:I

    iget v5, p1, Landroidx/media3/common/Format;->rotationDegrees:I

    iget v6, p1, Landroidx/media3/common/Format;->stereoMode:I

    .line 895
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getDuration()J

    move-result-wide v7

    iget-object v9, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v0, v12

    invoke-direct/range {v0 .. v11}, Lorg/mozilla/gecko/media/GeckoVideoInfo;-><init>(IIIIIIJLjava/lang/String;[B[B)V

    .line 888
    return-object v12

    .line 887
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized init(Ljava/lang/String;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;)V
    .locals 3

    monitor-enter p0

    .line 794
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    :try_start_0
    invoke-static {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 795
    iget-boolean v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 797
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "GeckoHlsPlayerThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    .line 798
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 799
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    .line 801
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 811
    monitor-exit p0

    return-void

    .line 793
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public isLiveStream()Z
    .locals 1

    .line 816
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsTimelineStatic:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public declared-synchronized onIsLoadingChanged(Z)V
    .locals 2

    monitor-enter p0

    .line 378
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 383
    if-nez p1, :cond_4

    .line 384
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-eq p1, v0, :cond_0

    .line 385
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->suspendExoplayer()V

    .line 391
    :cond_0
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsDemuxerInitDone:Z

    const/4 v0, 0x0

    if-nez p1, :cond_3

    .line 392
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isLiveStream()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    .line 394
    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    .line 395
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 396
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleaseStarted:Z

    if-nez p1, :cond_2

    .line 397
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    if-eqz p1, :cond_1

    .line 398
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->UNSUPPORTED:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->code()I

    move-result v0

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onError(I)V

    .line 400
    :cond_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    if-eqz p1, :cond_2

    .line 401
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->UNSUPPORTED:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->code()I

    move-result v0

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onError(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 404
    :cond_2
    monitor-exit p0

    return-void

    .line 407
    :cond_3
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mComponentEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->onDataArrived(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 409
    :cond_4
    monitor-exit p0

    return-void

    .line 377
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onPlaybackParametersChanged(Landroidx/media3/common/PlaybackParameters;)V
    .locals 0

    .line 449
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 458
    return-void
.end method

.method public declared-synchronized onPlaybackStateChanged(I)V
    .locals 1

    monitor-enter p0

    .line 414
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 419
    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mExoplayerSuspended:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mMediaDecoderPlayState:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    sget-object v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;->PLAY_STATE_PLAYING:Lorg/mozilla/gecko/media/GeckoHlsPlayer$MediaDecoderPlayState;

    if-ne p1, v0, :cond_0

    .line 422
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->resumeExoplayer()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 424
    :cond_0
    monitor-exit p0

    return-void

    .line 413
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onPlayerError(Landroidx/media3/common/PlaybackException;)V
    .locals 1

    monitor-enter p0

    .line 463
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 468
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsPlayerInitDone:Z

    .line 469
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleaseStarted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    .line 470
    monitor-exit p0

    return-void

    .line 472
    :cond_0
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    if-eqz p1, :cond_1

    .line 473
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->PLAYER:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->code()I

    move-result v0

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onError(I)V

    .line 475
    :cond_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    if-eqz p1, :cond_2

    .line 476
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->PLAYER:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->code()I

    move-result v0

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onError(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 478
    :cond_2
    monitor-exit p0

    return-void

    .line 462
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onPositionDiscontinuity(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;I)V
    .locals 0

    .line 432
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 444
    return-void
.end method

.method public declared-synchronized onTimelineChanged(Landroidx/media3/common/Timeline;I)V
    .locals 9

    monitor-enter p0

    .line 585
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result p2

    invoke-static {p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 592
    new-instance p2, Landroidx/media3/common/Timeline$Window;

    invoke-direct {p2}, Landroidx/media3/common/Timeline$Window;-><init>()V

    .line 593
    nop

    .line 594
    invoke-virtual {p1}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroidx/media3/common/Timeline;->getWindowCount()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    invoke-virtual {p1, v0, p2}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object v0

    iget-boolean v0, v0, Landroidx/media3/common/Timeline$Window;->isDynamic:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iput-boolean v2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mIsTimelineStatic:Z

    .line 596
    invoke-virtual {p1}, Landroidx/media3/common/Timeline;->getPeriodCount()I

    move-result v0

    .line 597
    invoke-virtual {p1}, Landroidx/media3/common/Timeline;->getWindowCount()I

    move-result v2

    .line 601
    new-instance v3, Landroidx/media3/common/Timeline$Period;

    invoke-direct {v3}, Landroidx/media3/common/Timeline$Period;-><init>()V

    .line 602
    move v4, v1

    :goto_1
    const/4 v5, 0x3

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ge v4, v6, :cond_2

    .line 603
    invoke-virtual {p1, v4, v3}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;

    .line 604
    iget-wide v5, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    invoke-virtual {v3}, Landroidx/media3/common/Timeline$Period;->getDurationUs()J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-gez v5, :cond_1

    .line 605
    invoke-virtual {v3}, Landroidx/media3/common/Timeline$Period;->getDurationUs()J

    move-result-wide v5

    iput-wide v5, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    .line 602
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 608
    :cond_2
    nop

    :goto_2
    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge v1, v0, :cond_4

    .line 609
    invoke-virtual {p1, v1, p2}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    .line 610
    iget-wide v3, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J

    invoke-virtual {p2}, Landroidx/media3/common/Timeline$Window;->getDurationUs()J

    move-result-wide v6

    cmp-long v0, v3, v6

    if-gez v0, :cond_3

    .line 611
    invoke-virtual {p2}, Landroidx/media3/common/Timeline$Window;->getDurationUs()J

    move-result-wide v3

    iput-wide v3, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDurationUs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 608
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 626
    :cond_4
    monitor-exit p0

    return-void

    .line 584
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onTracksChanged(Landroidx/media3/common/Tracks;)V
    .locals 8

    monitor-enter p0

    .line 483
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isPlayerThread()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->assertTrue(Z)V

    .line 492
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->reset()V

    .line 493
    nop

    .line 494
    nop

    .line 495
    invoke-virtual {p1}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/Tracks$Group;

    .line 496
    move v4, v0

    :goto_1
    iget v5, v3, Landroidx/media3/common/Tracks$Group;->length:I

    if-ge v4, v5, :cond_2

    .line 497
    invoke-virtual {v3, v4}, Landroidx/media3/common/Tracks$Group;->getTrackFormat(I)Landroidx/media3/common/Format;

    move-result-object v5

    .line 498
    iget-object v6, v5, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    if-eqz v6, :cond_1

    .line 499
    iget-object v6, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    invoke-virtual {v6}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->isVideoRendererEnabled()Z

    move-result v6

    if-eqz v6, :cond_0

    iget-object v6, v5, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    const-string v7, "video"

    .line 500
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 501
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 502
    :cond_0
    iget-object v6, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mRendererController:Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;

    invoke-virtual {v6}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->isAudioRendererEnabled()Z

    move-result v6

    if-eqz v6, :cond_1

    iget-object v5, v5, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    const-string v6, "audio"

    .line 503
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 504
    add-int/lit8 v2, v2, 0x1

    .line 496
    :cond_1
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 508
    :cond_2
    goto :goto_0

    .line 509
    :cond_3
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->updateNumOfVideoTracks(I)V

    .line 510
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mTracksInfo:Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->updateNumOfAudioTracks(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 511
    monitor-exit p0

    return-void

    .line 482
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized openChannel(Lorg/mozilla/geckoview/WebRequest;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebRequest;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 1161
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleaseStarted:Z

    if-eqz v0, :cond_0

    .line 1162
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "HLS player release has started"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 1164
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onOpenChannel(Lorg/mozilla/geckoview/WebRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 1160
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized pause()V
    .locals 1

    monitor-enter p0

    .line 1055
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1066
    monitor-exit p0

    return-void

    .line 1054
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized play()V
    .locals 1

    monitor-enter p0

    .line 1039
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1050
    monitor-exit p0

    return-void

    .line 1038
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public release()V
    .locals 1

    .line 1101
    monitor-enter p0

    .line 1102
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleaseStarted:Z

    if-eqz v0, :cond_0

    .line 1103
    monitor-exit p0

    return-void

    .line 1105
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mReleaseStarted:Z

    .line 1106
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mDemuxerCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;

    .line 1107
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mResourceCallbacks:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 1109
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1111
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V

    .line 1128
    return-void

    .line 1109
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized resume()V
    .locals 1

    monitor-enter p0

    .line 1022
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1034
    monitor-exit p0

    return-void

    .line 1021
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public seek(J)Z
    .locals 1

    .line 937
    monitor-enter p0

    .line 938
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->mPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v0, :cond_0

    .line 939
    const-string p1, "GeckoHlsPlayer"

    const-string p2, "Seek operation won\'t be performed as no player exists!"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 940
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 942
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 943
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda10;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;J)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->awaitPlayerThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    .line 942
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized suspend()V
    .locals 1

    monitor-enter p0

    .line 1005
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->runOnPlayerThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1017
    monitor-exit p0

    return-void

    .line 1004
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
