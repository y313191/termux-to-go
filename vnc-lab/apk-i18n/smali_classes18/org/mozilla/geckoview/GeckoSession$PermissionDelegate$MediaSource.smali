.class public Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaSource"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource$Type;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource$Source;
    }
.end annotation


# static fields
.field public static final SOURCE_AUDIOCAPTURE:I = 0x3

.field public static final SOURCE_CAMERA:I = 0x0

.field public static final SOURCE_MICROPHONE:I = 0x2

.field public static final SOURCE_OTHER:I = 0x4

.field public static final SOURCE_SCREEN:I = 0x1

.field public static final TYPE_AUDIO:I = 0x1

.field public static final TYPE_VIDEO:I


# instance fields
.field public final id:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final source:I

.field public final type:I


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 7812
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7813
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->id:Ljava/lang/String;

    .line 7814
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->name:Ljava/lang/String;

    .line 7815
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->source:I

    .line 7816
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->type:I

    .line 7817
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 7804
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7805
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->id:Ljava/lang/String;

    .line 7806
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->name:Ljava/lang/String;

    .line 7807
    const-string v0, "mediaSource"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->getSourceFromString(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->source:I

    .line 7808
    const-string v0, "type"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->getTypeFromString(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->type:I

    .line 7809
    return-void
.end method

.method private static getSourceFromString(Ljava/lang/String;)I
    .locals 3

    .line 7775
    const-string v0, "camera"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7776
    const/4 p0, 0x0

    return p0

    .line 7777
    :cond_0
    const-string v0, "screen"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "window"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "browser"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 7779
    :cond_1
    const-string v0, "microphone"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7780
    const/4 p0, 0x2

    return p0

    .line 7781
    :cond_2
    const-string v0, "audioCapture"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 7782
    const/4 p0, 0x3

    return p0

    .line 7783
    :cond_3
    const-string v0, "other"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "application"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    .line 7786
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "String: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " is not a valid media source string"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 7784
    :cond_5
    :goto_0
    const/4 p0, 0x4

    return p0

    .line 7778
    :cond_6
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method private static getTypeFromString(Ljava/lang/String;)I
    .locals 3

    .line 7794
    const-string v0, "videoinput"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7795
    const/4 p0, 0x0

    return p0

    .line 7796
    :cond_0
    const-string v0, "audioinput"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7797
    const/4 p0, 0x1

    return p0

    .line 7799
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "String: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " is not a valid media type string"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
