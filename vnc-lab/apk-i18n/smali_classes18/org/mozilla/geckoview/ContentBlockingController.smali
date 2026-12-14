.class public Lorg/mozilla/geckoview/ContentBlockingController;
.super Ljava/lang/Object;
.source "ContentBlockingController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;,
        Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;,
        Lorg/mozilla/geckoview/ContentBlockingController$Event;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoContentBlocking"


# direct methods
.method public static synthetic $r8$lambda$KO8AWdY58sp-0n2goJ-9OGoYYmg(Lorg/mozilla/geckoview/ContentBlockingController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/ContentBlockingController;->logFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$k8U_nqMjnNSdipGYvARFO5SG0fA(Lorg/mozilla/geckoview/ContentBlockingController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/ContentBlockingController;->eventsFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private eventsFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;",
            ">;"
        }
    .end annotation

    .line 372
    const-string v0, "events"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 373
    if-nez p1, :cond_0

    .line 374
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 376
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 377
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 378
    new-instance v4, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;

    invoke-direct {v4, v3}, Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 377
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 380
    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$getTrackingDbEarliestRecordedDate$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Long;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 356
    const-string v0, "date"

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$sumAllTrackingDbEvents$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Integer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 341
    const-string v0, "sum"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private logFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;",
            ">;"
        }
    .end annotation

    .line 231
    const-string v0, "log"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 232
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 233
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 234
    new-instance v4, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;

    invoke-direct {v4, v3}, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 233
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 236
    :cond_0
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public clearTrackingDb()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 366
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 368
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:TrackingDB:ClearAll"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public getLog(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;",
            ">;>;"
        }
    .end annotation

    .line 248
    nop

    .line 249
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 250
    const-string v0, "ContentBlocking:RequestLog"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/ContentBlockingController$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/ContentBlockingController$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/ContentBlockingController;)V

    .line 251
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 248
    return-object p1
.end method

.method public getTrackingDbEarliestRecordedDate()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 352
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 354
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 355
    const-string v1, "GeckoView:TrackingDB:GetEarliestRecordedDate"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/ContentBlockingController$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/mozilla/geckoview/ContentBlockingController$$ExternalSyntheticLambda0;-><init>()V

    .line 356
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 354
    return-object v0
.end method

.method public getTrackingDbEventsByDateRange(JJ)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/ContentBlockingController$TrackingDbEvent;",
            ">;>;"
        }
    .end annotation

    .line 320
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 322
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 323
    const-string v1, "dateFrom"

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 324
    const-string p1, "dateTo"

    invoke-virtual {v0, p1, p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 325
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 326
    const-string p2, "GeckoView:TrackingDB:GetEventsByDateRange"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/ContentBlockingController$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/ContentBlockingController$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/ContentBlockingController;)V

    .line 327
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 325
    return-object p1
.end method

.method public sumAllTrackingDbEvents()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 337
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 339
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 340
    const-string v1, "GeckoView:TrackingDB:SumAllEvents"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/ContentBlockingController$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/mozilla/geckoview/ContentBlockingController$$ExternalSyntheticLambda1;-><init>()V

    .line 341
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 339
    return-object v0
.end method
