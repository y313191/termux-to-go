.class Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;
.super Ljava/lang/Object;
.source "GeckoMediaDrmBridge.java"

# interfaces
.implements Landroid/media/MediaDrm$OnEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MediaDrmListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 405
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;)V

    return-void
.end method


# virtual methods
.method public onEvent(Landroid/media/MediaDrm;[BII[B)V
    .locals 2

    .line 414
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    monitor-enter p1

    .line 415
    if-nez p2, :cond_0

    .line 417
    :try_start_0
    monitor-exit p1

    return-void

    .line 419
    :cond_0
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p4

    .line 420
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-virtual {v0, p4}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->sessionExists(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 422
    monitor-exit p1

    return-void

    .line 426
    :cond_1
    packed-switch p3, :pswitch_data_0

    .line 468
    monitor-exit p1

    goto :goto_1

    .line 465
    :pswitch_0
    goto :goto_0

    .line 458
    :pswitch_1
    goto :goto_0

    .line 452
    :pswitch_2
    goto :goto_0

    .line 435
    :pswitch_3
    iget-object p3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-static {p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->-$$Nest$fgetmSessionMIMETypes(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;)Ljava/util/HashMap;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 436
    nop

    .line 438
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-static {v0, p4, p5, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->-$$Nest$mgetKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;

    move-result-object p3
    :try_end_1
    .catch Landroid/media/NotProvisionedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 444
    nop

    .line 445
    :try_start_2
    iget-object p4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-static {p4, p2, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->-$$Nest$mrequestLicense(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;[BLandroid/media/MediaDrm$KeyRequest;)V

    .line 446
    goto :goto_0

    .line 439
    :catch_0
    move-exception p2

    .line 440
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    iget-object v0, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->LOGTAG:Ljava/lang/String;

    const-string v1, "MediaDrm.EVENT_KEY_REQUIRED, Device not provisioned."

    invoke-static {v0, v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 441
    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    const v0, 0x7fffffff

    invoke-static {p2, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->-$$Nest$mstartProvisioning(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;I)V

    .line 442
    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    new-instance v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;

    const/4 v1, 0x0

    invoke-direct {v0, p4, p5, p3, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;-><init>(Ljava/nio/ByteBuffer;[BLjava/lang/String;Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest-IA;)V

    invoke-static {p2, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->-$$Nest$fputmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;)V

    .line 443
    monitor-exit p1

    return-void

    .line 429
    :pswitch_4
    nop

    .line 470
    :goto_0
    monitor-exit p1

    .line 471
    return-void

    .line 468
    :goto_1
    return-void

    .line 470
    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
