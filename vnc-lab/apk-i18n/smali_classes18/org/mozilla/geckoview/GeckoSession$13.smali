.class Lorg/mozilla/geckoview/GeckoSession$13;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 1287
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$13;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 1287
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$13;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1294
    const-string p4, "GeckoView:MediaRecordingStatusChanged"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1295
    const-string p2, "devices"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    .line 1296
    array-length p3, p2

    new-array p3, p3, [Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;

    .line 1298
    const/4 p4, 0x0

    :goto_0
    array-length v0, p2

    if-ge p4, v0, :cond_0

    .line 1299
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;

    aget-object v1, p2, p4

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    aput-object v0, p3, p4

    .line 1298
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 1301
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$13;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;->onRecordingStatusChanged(Lorg/mozilla/geckoview/GeckoSession;[Lorg/mozilla/geckoview/GeckoSession$MediaDelegate$RecordingDevice;)V

    .line 1302
    return-void

    .line 1304
    :cond_1
    return-void
.end method
