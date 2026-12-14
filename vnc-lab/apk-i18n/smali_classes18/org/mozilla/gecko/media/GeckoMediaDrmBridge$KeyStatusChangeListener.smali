.class Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$KeyStatusChangeListener;
.super Ljava/lang/Object;
.source "GeckoMediaDrmBridge.java"

# interfaces
.implements Landroid/media/MediaDrm$OnKeyStatusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "KeyStatusChangeListener"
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

    .line 474
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$KeyStatusChangeListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$KeyStatusChangeListener-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$KeyStatusChangeListener;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;)V

    return-void
.end method


# virtual methods
.method public onKeyStatusChange(Landroid/media/MediaDrm;[BLjava/util/List;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/media/MediaDrm;",
            "[B",
            "Ljava/util/List<",
            "Landroid/media/MediaDrm$KeyStatus;",
            ">;Z)V"
        }
    .end annotation

    .line 482
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 483
    return-void

    .line 485
    :cond_0
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Lorg/mozilla/gecko/media/SessionKeyInfo;

    .line 486
    const/4 p4, 0x0

    :goto_0
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    if-ge p4, v0, :cond_1

    .line 487
    invoke-interface {p3, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaDrm$KeyStatus;

    .line 488
    new-instance v1, Lorg/mozilla/gecko/media/SessionKeyInfo;

    invoke-virtual {v0}, Landroid/media/MediaDrm$KeyStatus;->getKeyId()[B

    move-result-object v2

    invoke-virtual {v0}, Landroid/media/MediaDrm$KeyStatus;->getStatusCode()I

    move-result v0

    invoke-direct {v1, v2, v0}, Lorg/mozilla/gecko/media/SessionKeyInfo;-><init>([BI)V

    aput-object v1, p1, p4

    .line 486
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 490
    :cond_1
    iget-object p3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$KeyStatusChangeListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    monitor-enter p3

    .line 491
    :try_start_0
    iget-object p4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$KeyStatusChangeListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    iget-object p4, p4, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    if-nez p4, :cond_2

    .line 492
    monitor-exit p3

    return-void

    .line 494
    :cond_2
    iget-object p4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$KeyStatusChangeListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-virtual {p4, p2, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V

    .line 495
    monitor-exit p3

    .line 497
    return-void

    .line 495
    :catchall_0
    move-exception p1

    monitor-exit p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
