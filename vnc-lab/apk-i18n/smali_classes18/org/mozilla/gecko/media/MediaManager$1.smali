.class Lorg/mozilla/gecko/media/MediaManager$1;
.super Lorg/mozilla/gecko/media/IMediaManager$Stub;
.source "MediaManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/MediaManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/media/MediaManager;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/media/MediaManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 24
    iput-object p1, p0, Lorg/mozilla/gecko/media/MediaManager$1;->this$0:Lorg/mozilla/gecko/media/MediaManager;

    invoke-direct {p0}, Lorg/mozilla/gecko/media/IMediaManager$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public createCodec()Lorg/mozilla/gecko/media/ICodec;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaManager$1;->this$0:Lorg/mozilla/gecko/media/MediaManager;

    invoke-static {v0}, Lorg/mozilla/gecko/media/MediaManager;->-$$Nest$fgetmNumActiveRequests(Lorg/mozilla/gecko/media/MediaManager;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/gecko/media/MediaManager;->-$$Nest$fputmNumActiveRequests(Lorg/mozilla/gecko/media/MediaManager;I)V

    .line 29
    new-instance v0, Lorg/mozilla/gecko/media/Codec;

    invoke-direct {v0}, Lorg/mozilla/gecko/media/Codec;-><init>()V

    return-object v0
.end method

.method public createRemoteMediaDrmBridge(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/gecko/media/IMediaDrmBridge;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 39
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;

    invoke-direct {v0, p1, p2}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    nop

    .line 46
    iget-object p1, p0, Lorg/mozilla/gecko/media/MediaManager$1;->this$0:Lorg/mozilla/gecko/media/MediaManager;

    invoke-static {p1}, Lorg/mozilla/gecko/media/MediaManager;->-$$Nest$fgetmNumActiveRequests(Lorg/mozilla/gecko/media/MediaManager;)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-static {p1, p2}, Lorg/mozilla/gecko/media/MediaManager;->-$$Nest$fputmNumActiveRequests(Lorg/mozilla/gecko/media/MediaManager;I)V

    .line 47
    return-object v0

    .line 40
    :catch_0
    move-exception p1

    .line 43
    const-string p2, "GeckoMediaManager"

    const-string v0, "Cannot create DRM bridge"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 44
    const/4 p1, 0x0

    return-object p1
.end method

.method public endRequest()V
    .locals 3

    .line 53
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaManager$1;->this$0:Lorg/mozilla/gecko/media/MediaManager;

    invoke-static {v0}, Lorg/mozilla/gecko/media/MediaManager;->-$$Nest$fgetmNumActiveRequests(Lorg/mozilla/gecko/media/MediaManager;)I

    move-result v0

    if-lez v0, :cond_0

    .line 54
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaManager$1;->this$0:Lorg/mozilla/gecko/media/MediaManager;

    invoke-static {v0}, Lorg/mozilla/gecko/media/MediaManager;->-$$Nest$fgetmNumActiveRequests(Lorg/mozilla/gecko/media/MediaManager;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Lorg/mozilla/gecko/media/MediaManager;->-$$Nest$fputmNumActiveRequests(Lorg/mozilla/gecko/media/MediaManager;I)V

    goto :goto_0

    .line 56
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "unmatched codec/DRM bridge creation and ending calls!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 58
    const-string v1, "GeckoMediaManager"

    const-string v2, "Error:"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 60
    :goto_0
    return-void
.end method
