.class Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;
.super Ljava/lang/Object;
.source "GeckoMediaDrmBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PendingCreateSessionData"
.end annotation


# instance fields
.field public final mInitData:[B

.field public final mMimeType:Ljava/lang/String;

.field public final mPromiseId:I

.field public final mToken:I


# direct methods
.method private constructor <init>(II[BLjava/lang/String;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;->mToken:I

    .line 74
    iput p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;->mPromiseId:I

    .line 75
    iput-object p3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;->mInitData:[B

    .line 76
    iput-object p4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;->mMimeType:Ljava/lang/String;

    .line 77
    return-void
.end method

.method synthetic constructor <init>(II[BLjava/lang/String;Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge$PendingCreateSessionData;-><init>(II[BLjava/lang/String;)V

    return-void
.end method
