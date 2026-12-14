.class public final Lorg/mozilla/gecko/media/GeckoPlayerFactory;
.super Ljava/lang/Object;
.source "GeckoPlayerFactory.java"


# static fields
.field public static final sPlayerList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/gecko/media/BaseHlsPlayer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/media/GeckoPlayerFactory;->sPlayerList:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized getPlayer()Lorg/mozilla/gecko/media/BaseHlsPlayer;
    .locals 4

    const-class v0, Lorg/mozilla/gecko/media/GeckoPlayerFactory;

    monitor-enter v0

    .line 16
    :try_start_0
    const-string v1, "org.mozilla.gecko.media.GeckoHlsPlayer"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 17
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/BaseHlsPlayer;

    .line 18
    sget-object v2, Lorg/mozilla/gecko/media/GeckoPlayerFactory;->sPlayerList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    monitor-exit v0

    return-object v1

    .line 15
    :catchall_0
    move-exception v1

    goto :goto_0

    .line 20
    :catch_0
    move-exception v1

    .line 21
    :try_start_1
    const-string v2, "GeckoPlayerFactory"

    const-string v3, "Class GeckoHlsPlayer not found or failed to create"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 23
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 15
    :goto_0
    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized getPlayer(I)Lorg/mozilla/gecko/media/BaseHlsPlayer;
    .locals 4

    const-class v0, Lorg/mozilla/gecko/media/GeckoPlayerFactory;

    monitor-enter v0

    .line 27
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/media/GeckoPlayerFactory;->sPlayerList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/media/BaseHlsPlayer;

    .line 28
    invoke-interface {v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer;->getId()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v3, p0, :cond_0

    .line 29
    monitor-exit v0

    return-object v2

    .line 31
    :cond_0
    goto :goto_0

    .line 32
    :cond_1
    :try_start_1
    const-string v1, "GeckoPlayerFactory"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No player found with id : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 33
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 26
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized removePlayer(Lorg/mozilla/gecko/media/BaseHlsPlayer;)V
    .locals 4

    const-class v0, Lorg/mozilla/gecko/media/GeckoPlayerFactory;

    monitor-enter v0

    .line 37
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/media/GeckoPlayerFactory;->sPlayerList:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 38
    if-ltz v1, :cond_0

    .line 39
    sget-object v1, Lorg/mozilla/gecko/media/GeckoPlayerFactory;->sPlayerList:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 40
    const-string v1, "GeckoPlayerFactory"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HlsPlayer with id("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p0}, Lorg/mozilla/gecko/media/BaseHlsPlayer;->getId()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ") is removed."

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    :cond_0
    monitor-exit v0

    return-void

    .line 36
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
