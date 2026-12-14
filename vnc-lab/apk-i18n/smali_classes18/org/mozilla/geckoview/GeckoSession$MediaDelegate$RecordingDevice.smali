.class public Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RecordingDevice"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice$Type;,
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice$Status;,
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice$DeviceType;,
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice$RecordingStatus;
    }
.end annotation


# instance fields
.field public final status:J

.field public final type:J


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 8429
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8430
    const-wide/16 v0, 0x1

    iput-wide v0, p0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->status:J

    .line 8431
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->type:J

    .line 8432
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 8423
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8424
    const-string v0, "status"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->getStatusFromString(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->status:J

    .line 8425
    const-string v0, "type"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->getTypeFromString(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;->type:J

    .line 8426
    return-void
.end method

.method private static getStatusFromString(Ljava/lang/String;)J
    .locals 2

    .line 8416
    const-string v0, "recording"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 8417
    const-wide/16 v0, 0x0

    return-wide v0

    .line 8419
    :cond_0
    const-wide/16 v0, 0x1

    return-wide v0
.end method

.method private static getTypeFromString(Ljava/lang/String;)J
    .locals 3

    .line 8405
    const-string v0, "microphone"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 8406
    const-wide/16 v0, 0x1

    return-wide v0

    .line 8407
    :cond_0
    const-string v0, "camera"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 8408
    const-wide/16 v0, 0x0

    return-wide v0

    .line 8410
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "String: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " is not a valid recording device string"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
