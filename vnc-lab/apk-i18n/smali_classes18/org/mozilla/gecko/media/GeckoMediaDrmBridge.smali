.class public Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;
.super Ljava/lang/Object;
.source "GeckoMediaDrmBridge.java"

# interfaces
.implements Lorg/mozilla/gecko/media/GeckoMediaDrm;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;,
        Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$KeyStatusChangeListener;,
        Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;,
        Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;,
        Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final INVALID_SESSION_ID:Ljava/lang/String; = "Invalid"

.field public static final LICENSE_REQUEST_INITIAL:I = 0x0

.field public static final LICENSE_REQUEST_RELEASE:I = 0x2

.field public static final LICENSE_REQUEST_RENEWAL:I = 0x1

.field static final MAX_PROMISE_ID:I = 0x7fffffff

.field public static final UTF_8:Ljava/nio/charset/Charset;

.field private static final WIDEVINE_KEY_SYSTEM:Ljava/lang/String; = "com.widevine.alpha"

.field private static final WIDEVINE_SCHEME_UUID:Ljava/util/UUID;


# instance fields
.field protected final LOGTAG:Ljava/lang/String;

.field private mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

.field private mCrypto:Landroid/media/MediaCrypto;

.field private mCryptoSessionId:Ljava/nio/ByteBuffer;

.field protected mDrm:Landroid/media/MediaDrm;

.field private mHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;",
            ">;"
        }
    .end annotation
.end field

.field private mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;

.field mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;

.field private mProvisioningPromiseId:I

.field private mSchemeUUID:Ljava/util/UUID;

.field private mSessionIds:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mSessionMIMETypes:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/nio/ByteBuffer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$pXnYj0CWo00Y3-sgPjgmnkNNdKI(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->runPendingOperations()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmSessionMIMETypes(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionMIMETypes:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;)V
    .locals 0

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetCDMUserAgent(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->getCDMUserAgent()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->getKeyRequest(Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monProvisionResponse(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;I[B)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onProvisionResponse(I[B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrequestLicense(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;[BLandroid/media/MediaDrm$KeyRequest;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->requestLicense([BLandroid/media/MediaDrm$KeyRequest;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartProvisioning(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;I)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->startProvisioning(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 37
    new-instance v0, Ljava/util/UUID;

    const-wide v1, -0x121074568629b532L    # -3.563403477674908E221

    const-wide v3, -0x5c37d8232ae2de13L

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/util/UUID;-><init>(JJ)V

    sput-object v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->WIDEVINE_SCHEME_UUID:Ljava/util/UUID;

    .line 41
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->UTF_8:Ljava/nio/charset/Charset;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->LOGTAG:Ljava/lang/String;

    .line 116
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisioningPromiseId:I

    .line 117
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionIds:Ljava/util/HashSet;

    .line 118
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionMIMETypes:Ljava/util/HashMap;

    .line 119
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    .line 121
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->convertKeySystemToSchemeUUID(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSchemeUUID:Ljava/util/UUID;

    .line 122
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    .line 128
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSchemeUUID:Ljava/util/UUID;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->createMediaDrm(Ljava/util/UUID;)Landroid/media/MediaDrm;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    .line 129
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->configureVendorSpecificProperty()V

    .line 130
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    new-instance v1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$MediaDrmListener-IA;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaDrm;->setOnEventListener(Landroid/media/MediaDrm$OnEventListener;)V

    .line 131
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    new-instance v1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$KeyStatusChangeListener;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$KeyStatusChangeListener;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$KeyStatusChangeListener-IA;)V

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaDrm;->setOnKeyStatusChangeListener(Landroid/media/MediaDrm$OnKeyStatusChangeListener;Landroid/os/Handler;)V

    .line 135
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->ensureMediaCryptoCreated()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 143
    goto :goto_0

    .line 137
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->release()V

    .line 138
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot create MediaCrypto"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 140
    :catch_0
    move-exception p1

    .line 142
    const p1, 0x7fffffff

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->startProvisioning(I)V

    .line 144
    :goto_0
    return-void
.end method

.method private static assertTrue(Z)V
    .locals 0

    .line 96
    return-void
.end method

.method private configureVendorSpecificProperty()V
    .locals 3

    .line 99
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->assertTrue(Z)V

    .line 100
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    if-nez v0, :cond_1

    .line 101
    return-void

    .line 104
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    const-string v1, "securityLevel"

    const-string v2, "L3"

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSchemeUUID:Ljava/util/UUID;

    sget-object v1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->WIDEVINE_SCHEME_UUID:Ljava/util/UUID;

    invoke-virtual {v0, v1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 107
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    const-string v1, "privacyMode"

    const-string v2, "enable"

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    const-string v1, "sessionSharing"

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    :cond_2
    return-void
.end method

.method private convertKeySystemToSchemeUUID(Ljava/lang/String;)Ljava/util/UUID;
    .locals 2

    .line 798
    const-string v0, "com.widevine.alpha"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 799
    sget-object p1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->WIDEVINE_SCHEME_UUID:Ljava/util/UUID;

    return-object p1

    .line 802
    :cond_0
    new-instance p1, Ljava/util/UUID;

    const-wide/16 v0, 0x0

    invoke-direct {p1, v0, v1, v0, v1}, Ljava/util/UUID;-><init>(JJ)V

    return-object p1
.end method

.method private ensureMediaCryptoCreated()Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/NotProvisionedException;
        }
    .end annotation

    .line 760
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCrypto:Landroid/media/MediaCrypto;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 761
    return v1

    .line 764
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->openSession()Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    .line 765
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    if-nez v2, :cond_1

    .line 767
    return v0

    .line 770
    :cond_1
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSchemeUUID:Ljava/util/UUID;

    invoke-static {v2}, Landroid/media/MediaCrypto;->isCryptoSchemeSupported(Ljava/util/UUID;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 771
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    .line 772
    new-instance v3, Landroid/media/MediaCrypto;

    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSchemeUUID:Ljava/util/UUID;

    invoke-direct {v3, v4, v2}, Landroid/media/MediaCrypto;-><init>(Ljava/util/UUID;[B)V

    iput-object v3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCrypto:Landroid/media/MediaCrypto;

    .line 773
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionIds:Ljava/util/HashSet;

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/media/MediaCryptoException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 781
    return v1

    .line 784
    :cond_2
    return v0

    .line 790
    :catch_0
    move-exception v0

    .line 793
    throw v0

    .line 786
    :catch_1
    move-exception v1

    .line 788
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->release()V

    .line 789
    return v0
.end method

.method private getCDMUserAgent()Ljava/lang/String;
    .locals 1

    .line 808
    const-string v0, "Widevine CDM v1.0"

    return-object v0
.end method

.method private getHandler()Landroid/os/Handler;
    .locals 2

    .line 665
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 666
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "PendingSessionOpsThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mHandlerThread:Landroid/os/HandlerThread;

    .line 667
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 668
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mHandler:Landroid/os/Handler;

    .line 670
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method private getKeyRequest(Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/NotProvisionedException;
        }
    .end annotation

    .line 390
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisioningPromiseId:I

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 392
    return-object v1

    .line 396
    :cond_0
    :try_start_0
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 397
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    .line 398
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    .line 397
    const/4 v6, 0x1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaDrm;->getKeyRequest([B[BLjava/lang/String;ILjava/util/HashMap;)Landroid/media/MediaDrm$KeyRequest;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 399
    :catch_0
    move-exception p1

    .line 400
    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->LOGTAG:Ljava/lang/String;

    const-string p3, "Got exception during MediaDrm.getKeyRequest"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 402
    return-object v1
.end method

.method private onProvisionResponse(I[B)V
    .locals 1

    .line 734
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;

    .line 735
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisioningPromiseId:I

    .line 736
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->provideProvisionResponse([B)Z

    move-result p2

    .line 737
    if-eqz p2, :cond_0

    .line 740
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->resumePendingOperations()V

    goto :goto_0

    .line 742
    :cond_0
    const-string p2, "Failed to provide provision response."

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->rejectPendingOperations(ILjava/lang/String;)V

    .line 744
    :goto_0
    return-void
.end method

.method private openSession()Ljava/nio/ByteBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/NotProvisionedException;
        }
    .end annotation

    .line 502
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v1}, Landroid/media/MediaDrm;->openSession()[B

    move-result-object v1

    .line 505
    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/media/MediaDrmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 513
    :catch_0
    move-exception v1

    .line 516
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->release()V

    .line 517
    return-object v0

    .line 509
    :catch_1
    move-exception v1

    .line 511
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->release()V

    .line 512
    return-object v0

    .line 506
    :catch_2
    move-exception v0

    .line 508
    throw v0
.end method

.method private processPendingCreateSessionData()V
    .locals 4

    .line 638
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisioningPromiseId:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->assertTrue(Z)V

    .line 640
    :goto_1
    :try_start_0
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisioningPromiseId:I

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 641
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;

    .line 642
    if-nez v0, :cond_1

    .line 643
    return-void

    .line 648
    :cond_1
    iget v1, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;->mToken:I

    iget v2, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;->mPromiseId:I

    iget-object v3, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;->mMimeType:Ljava/lang/String;

    iget-object v0, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;->mInitData:[B

    invoke-virtual {p0, v1, v2, v3, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->createSession(IILjava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 653
    goto :goto_1

    .line 656
    :cond_2
    goto :goto_2

    .line 654
    :catch_0
    move-exception v0

    .line 655
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->LOGTAG:Ljava/lang/String;

    const-string v2, "Got exception during processPendingCreateSessionData ..."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 657
    :goto_2
    return-void
.end method

.method private provideProvisionResponse([B)Z
    .locals 2

    .line 612
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    array-length v1, p1

    if-nez v1, :cond_0

    goto :goto_1

    .line 618
    :cond_0
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v1, p1}, Landroid/media/MediaDrm;->provideProvisionResponse([B)V
    :try_end_0
    .catch Landroid/media/DeniedByServerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 619
    const/4 p1, 0x1

    return p1

    .line 622
    :catch_0
    move-exception p1

    goto :goto_0

    .line 620
    :catch_1
    move-exception p1

    .line 624
    nop

    .line 625
    :goto_0
    return v0

    .line 614
    :cond_1
    :goto_1
    return v0
.end method

.method private rejectPendingOperations(ILjava/lang/String;)V
    .locals 2

    .line 747
    if-lez p1, :cond_0

    .line 748
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onRejectPromise(ILjava/lang/String;)V

    .line 750
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;

    .line 752
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;

    if-eqz v0, :cond_2

    .line 753
    iget v1, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;->mPromiseId:I

    if-eq v1, p1, :cond_1

    .line 754
    iget v0, v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;->mPromiseId:I

    invoke-virtual {p0, v0, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onRejectPromise(ILjava/lang/String;)V

    goto :goto_0

    .line 757
    :cond_2
    return-void
.end method

.method private requestLicense([BLandroid/media/MediaDrm$KeyRequest;)V
    .locals 1

    .line 703
    if-nez p2, :cond_0

    .line 704
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->LOGTAG:Ljava/lang/String;

    const-string p2, "null key request when requesting license"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 705
    return-void

    .line 709
    :cond_0
    nop

    .line 710
    invoke-virtual {p2}, Landroid/media/MediaDrm$KeyRequest;->getRequestType()I

    move-result v0

    .line 711
    invoke-virtual {p2}, Landroid/media/MediaDrm$KeyRequest;->getData()[B

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onSessionMessage([BI[B)V

    .line 712
    return-void
.end method

.method private resumePendingOperations()V
    .locals 2

    .line 674
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 675
    return-void
.end method

.method private declared-synchronized runPendingOperations()V
    .locals 4

    monitor-enter p0

    .line 678
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 679
    monitor-exit p0

    return-void

    .line 681
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 682
    nop

    .line 684
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;

    iget-object v1, v1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;->mSession:Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;

    iget-object v2, v2, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;->mData:[B

    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;

    iget-object v3, v3, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;->mMimeType:Ljava/lang/String;

    .line 685
    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->getKeyRequest(Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;

    move-result-object v1
    :try_end_2
    .catch Landroid/media/NotProvisionedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 693
    nop

    .line 694
    :try_start_3
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;

    iget-object v2, v2, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;->mSession:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    .line 695
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;

    .line 696
    invoke-direct {p0, v2, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->requestLicense([BLandroid/media/MediaDrm$KeyRequest;)V

    .line 697
    goto :goto_0

    .line 689
    :catch_0
    move-exception v1

    .line 690
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->LOGTAG:Ljava/lang/String;

    const-string v2, "Cannot get key request after provisioning!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingKeyRequest:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingKeyRequest;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 692
    monitor-exit p0

    return-void

    .line 698
    :cond_1
    :try_start_4
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->processPendingCreateSessionData()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 700
    :goto_0
    monitor-exit p0

    return-void

    .line 677
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private savePendingCreateSessionData(II[BLjava/lang/String;)V
    .locals 8

    .line 631
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    new-instance v7, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;

    const/4 v6, 0x0

    move-object v1, v7

    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;-><init>(II[BLjava/lang/String;Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData-IA;)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    .line 633
    return-void
.end method

.method private startProvisioning(I)V
    .locals 3

    .line 717
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisioningPromiseId:I

    if-lez v0, :cond_0

    .line 719
    return-void

    .line 722
    :cond_0
    :try_start_0
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisioningPromiseId:I

    .line 723
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v0}, Landroid/media/MediaDrm;->getProvisionRequest()Landroid/media/MediaDrm$ProvisionRequest;

    move-result-object v0

    .line 724
    new-instance v1, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;

    invoke-virtual {v0}, Landroid/media/MediaDrm$ProvisionRequest;->getDefaultUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/media/MediaDrm$ProvisionRequest;->getData()[B

    move-result-object v0

    invoke-direct {v1, p0, p1, v2, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;ILjava/lang/String;[B)V

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;

    .line 725
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 729
    goto :goto_0

    .line 726
    :catch_0
    move-exception v0

    .line 727
    const-string v0, "Exception happened in startProvisioning !"

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onRejectPromise(ILjava/lang/String;)V

    .line 728
    const/4 p1, 0x0

    iput p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisioningPromiseId:I

    .line 730
    :goto_0
    return-void
.end method


# virtual methods
.method public declared-synchronized closeSession(ILjava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 257
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    if-nez v0, :cond_0

    .line 258
    const-string p2, "MediaDrm instance doesn\'t exist !!"

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onRejectPromise(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 259
    monitor-exit p0

    return-void

    .line 262
    :cond_0
    :try_start_1
    sget-object v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 263
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionIds:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 264
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 265
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onSessionClosed(I[B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 266
    monitor-exit p0

    return-void

    .line 256
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method createMediaDrm(Ljava/util/UUID;)Landroid/media/MediaDrm;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/UnsupportedSchemeException;
        }
    .end annotation

    .line 148
    new-instance v0, Landroid/media/MediaDrm;

    invoke-direct {v0, p1}, Landroid/media/MediaDrm;-><init>(Ljava/util/UUID;)V

    return-object v0
.end method

.method public declared-synchronized createSession(IILjava/lang/String;[B)V
    .locals 4

    monitor-enter p0

    .line 164
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    if-nez v0, :cond_0

    .line 165
    const-string p1, "MediaDrm instance doesn\'t exist !!"

    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onRejectPromise(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    monitor-exit p0

    return-void

    .line 169
    :cond_0
    :try_start_1
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisioningPromiseId:I

    if-lez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCrypto:Landroid/media/MediaCrypto;

    if-nez v0, :cond_1

    .line 171
    invoke-direct {p0, p1, p2, p4, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->savePendingCreateSessionData(II[BLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 174
    monitor-exit p0

    return-void

    .line 177
    :cond_1
    nop

    .line 179
    const/4 v0, 0x0

    :try_start_2
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->ensureMediaCryptoCreated()Z

    move-result v1

    .line 180
    if-nez v1, :cond_2

    .line 181
    const-string v1, "MediaCrypto instance is not created !"

    invoke-virtual {p0, p2, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onRejectPromise(ILjava/lang/String;)V
    :try_end_2
    .catch Landroid/media/NotProvisionedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 182
    monitor-exit p0

    return-void

    .line 185
    :cond_2
    :try_start_3
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->openSession()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 186
    if-nez v0, :cond_3

    .line 187
    const-string v1, "Cannot get a session id from MediaDrm !"

    invoke-virtual {p0, p2, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onRejectPromise(ILjava/lang/String;)V
    :try_end_3
    .catch Landroid/media/NotProvisionedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 188
    monitor-exit p0

    return-void

    .line 191
    :cond_3
    :try_start_4
    invoke-direct {p0, v0, p4, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->getKeyRequest(Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;

    move-result-object v1

    .line 192
    if-nez v1, :cond_4

    .line 193
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 194
    const-string v1, "Cannot get a key request from MediaDrm !"

    invoke-virtual {p0, p2, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onRejectPromise(ILjava/lang/String;)V
    :try_end_4
    .catch Landroid/media/NotProvisionedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 195
    monitor-exit p0

    return-void

    .line 197
    :cond_4
    :try_start_5
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1}, Landroid/media/MediaDrm$KeyRequest;->getData()[B

    move-result-object v3

    invoke-virtual {p0, p1, p2, v2, v3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onSessionCreated(II[B[B)V

    .line 198
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1}, Landroid/media/MediaDrm$KeyRequest;->getData()[B

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onSessionMessage([BI[B)V

    .line 199
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionMIMETypes:Ljava/util/HashMap;

    invoke-virtual {v1, v0, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionIds:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catch Landroid/media/NotProvisionedException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 216
    goto :goto_0

    .line 205
    :catch_0
    move-exception v1

    .line 207
    if-eqz v0, :cond_5

    .line 210
    :try_start_6
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 212
    :cond_5
    invoke-direct {p0, p1, p2, p4, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->savePendingCreateSessionData(II[BLjava/lang/String;)V

    .line 215
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->startProvisioning(I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 217
    :goto_0
    monitor-exit p0

    return-void

    .line 163
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getMediaCrypto()Landroid/media/MediaCrypto;
    .locals 1

    monitor-enter p0

    .line 306
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCrypto:Landroid/media/MediaCrypto;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 306
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method getPendingOpsLooper()Landroid/os/Looper;
    .locals 1

    .line 661
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method protected onRejectPromise(ILjava/lang/String;)V
    .locals 1

    .line 381
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->assertTrue(Z)V

    .line 382
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 383
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onRejectPromise(ILjava/lang/String;)V

    .line 385
    :cond_1
    return-void
.end method

.method protected onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V
    .locals 1

    .line 374
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->assertTrue(Z)V

    .line 375
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 376
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V

    .line 378
    :cond_1
    return-void
.end method

.method protected onSessionClosed(I[B)V
    .locals 1

    .line 351
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->assertTrue(Z)V

    .line 352
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 353
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionClosed(I[B)V

    .line 355
    :cond_1
    return-void
.end method

.method protected onSessionCreated(II[B[B)V
    .locals 1

    .line 337
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->assertTrue(Z)V

    .line 338
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 339
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionCreated(II[B[B)V

    .line 341
    :cond_1
    return-void
.end method

.method protected onSessionError([BLjava/lang/String;)V
    .locals 1

    .line 366
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->assertTrue(Z)V

    .line 367
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 368
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionError([BLjava/lang/String;)V

    .line 370
    :cond_1
    return-void
.end method

.method protected onSessionMessage([BI[B)V
    .locals 1

    .line 359
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->assertTrue(Z)V

    .line 360
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 361
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionMessage([BI[B)V

    .line 363
    :cond_1
    return-void
.end method

.method protected onSessionUpdated(I[B)V
    .locals 1

    .line 344
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->assertTrue(Z)V

    .line 345
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    if-eqz v0, :cond_1

    .line 346
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;->onSessionUpdated(I[B)V

    .line 348
    :cond_1
    return-void
.end method

.method public declared-synchronized release()V
    .locals 4

    monitor-enter p0

    .line 271
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 272
    monitor-exit p0

    return-void

    .line 274
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 275
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;->-$$Nest$fputmCancelled(Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;Z)V

    .line 276
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisionTask:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PostRequestTask;

    .line 278
    :cond_1
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisioningPromiseId:I

    const-string v2, "Releasing ... reject pending operations."

    invoke-direct {p0, v0, v2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->rejectPendingOperations(ILjava/lang/String;)V

    .line 279
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mProvisioningPromiseId:I

    .line 280
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mPendingCreateSessionDataQueue:Ljava/util/ArrayDeque;

    .line 282
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionIds:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    .line 283
    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 284
    goto :goto_0

    .line 285
    :cond_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {v0}, Landroid/media/MediaDrm;->release()V

    .line 286
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    .line 287
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionIds:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 288
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionIds:Ljava/util/HashSet;

    .line 289
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionMIMETypes:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 290
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionMIMETypes:Ljava/util/HashMap;

    .line 292
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    .line 293
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCrypto:Landroid/media/MediaCrypto;

    if-eqz v0, :cond_3

    .line 294
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCrypto:Landroid/media/MediaCrypto;

    invoke-virtual {v0}, Landroid/media/MediaCrypto;->release()V

    .line 295
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCrypto:Landroid/media/MediaCrypto;

    .line 297
    :cond_3
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mHandlerThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_4

    .line 298
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 299
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mHandlerThread:Landroid/os/HandlerThread;

    .line 301
    :cond_4
    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mHandler:Landroid/os/Handler;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 302
    monitor-exit p0

    return-void

    .line 270
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected sessionExists(Ljava/nio/ByteBuffer;)Z
    .locals 2

    .line 522
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 525
    return v1

    .line 527
    :cond_0
    if-nez p1, :cond_1

    .line 529
    return v1

    .line 531
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCryptoSessionId:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mSessionIds:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public declared-synchronized setCallbacks(Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;)V
    .locals 1

    monitor-enter p0

    .line 153
    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    :try_start_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->assertTrue(Z)V

    .line 154
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mCallbacks:Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    monitor-exit p0

    return-void

    .line 152
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setOriginID(Ljava/lang/String;)V
    .locals 3

    monitor-enter p0

    .line 322
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 326
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    const-string v1, "origin"

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 329
    goto :goto_0

    .line 327
    :catch_0
    move-exception p1

    .line 328
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->LOGTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to set origin ID property: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 330
    :goto_0
    monitor-exit p0

    return-void

    .line 323
    :cond_0
    :try_start_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "MediaDrm instance doesn\'t exist !!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 321
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setServerCertificate([B)V
    .locals 2

    monitor-enter p0

    .line 312
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    if-eqz v0, :cond_0

    .line 315
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    const-string v1, "serviceCertificate"

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaDrm;->setPropertyByteArray(Ljava/lang/String;[B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 316
    monitor-exit p0

    return-void

    .line 313
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "MediaDrm instance doesn\'t exist !!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 311
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized updateSession(ILjava/lang/String;[B)V
    .locals 2

    monitor-enter p0

    .line 223
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    if-nez v0, :cond_0

    .line 224
    const-string p2, "MediaDrm instance doesn\'t exist !!"

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onRejectPromise(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 225
    monitor-exit p0

    return-void

    .line 228
    :cond_0
    :try_start_1
    sget-object v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 229
    invoke-virtual {p0, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->sessionExists(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 230
    const-string p2, "Invalid session during updateSession."

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 231
    monitor-exit p0

    return-void

    .line 235
    :cond_1
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->mDrm:Landroid/media/MediaDrm;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1, p3}, Landroid/media/MediaDrm;->provideKeyResponse([B[B)[B

    .line 243
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onSessionUpdated(I[B)V
    :try_end_2
    .catch Landroid/media/NotProvisionedException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Landroid/media/DeniedByServerException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 244
    monitor-exit p0

    return-void

    .line 245
    :catch_0
    move-exception p3

    goto :goto_0

    :catch_1
    move-exception p3

    goto :goto_0

    :catch_2
    move-exception p3

    .line 247
    :goto_0
    :try_start_3
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    const-string p3, "Got exception during updateSession."

    invoke-virtual {p0, p2, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onSessionError([BLjava/lang/String;)V

    .line 248
    const-string p2, "Got exception during updateSession."

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->onRejectPromise(ILjava/lang/String;)V

    .line 250
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->release()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 251
    monitor-exit p0

    return-void

    .line 222
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
