.class public final Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;
.super Ljava/lang/Object;
.source "GeckoHlsPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ComponentListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 260
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioInputFormatChanged(Landroidx/media3/common/Format;)V
    .locals 1

    .line 309
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$misPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$smassertTrue(Z)V

    .line 311
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    monitor-enter p1

    .line 315
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmIsPlayerInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 316
    monitor-exit p1

    return-void

    .line 318
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmTracksInfo(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->onAudioInfoUpdated()V

    .line 319
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$mcheckInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    .line 320
    monitor-exit p1

    .line 321
    return-void

    .line 320
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onDataArrived(I)V
    .locals 2

    .line 265
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$misPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$smassertTrue(Z)V

    .line 267
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    monitor-enter v0

    .line 271
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmIsPlayerInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 272
    monitor-exit v0

    return-void

    .line 275
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmTracksInfo(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->onDataArrived(I)V

    .line 276
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmReleaseStarted(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 277
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmResourceCallbacks(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    move-result-object p1

    invoke-interface {p1}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onDataArrived()V

    .line 279
    :cond_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$mcheckInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    .line 280
    monitor-exit v0

    .line 281
    return-void

    .line 280
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public onVideoInputFormatChanged(Landroidx/media3/common/Format;)V
    .locals 1

    .line 285
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$misPlayerThread(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$smassertTrue(Z)V

    .line 287
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    monitor-enter p1

    .line 299
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmIsPlayerInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 300
    monitor-exit p1

    return-void

    .line 302
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$fgetmTracksInfo(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->onVideoInfoUpdated()V

    .line 303
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentListener;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->-$$Nest$mcheckInitDone(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    .line 304
    monitor-exit p1

    .line 305
    return-void

    .line 304
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
