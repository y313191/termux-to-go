.class public Lorg/mozilla/geckoview/WebExtension$Download;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Download"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$Download$Info;,
        Lorg/mozilla/geckoview/WebExtension$Download$DownloadInterruptReason;,
        Lorg/mozilla/geckoview/WebExtension$Download$DownloadState;,
        Lorg/mozilla/geckoview/WebExtension$Download$Delegate;
    }
.end annotation


# static fields
.field public static final INTERRUPT_REASON_CRASH:I = 0x18

.field public static final INTERRUPT_REASON_FILE_ACCESS_DENIED:I = 0x2

.field public static final INTERRUPT_REASON_FILE_BLOCKED:I = 0x8

.field public static final INTERRUPT_REASON_FILE_FAILED:I = 0x1

.field public static final INTERRUPT_REASON_FILE_NAME_TOO_LONG:I = 0x4

.field public static final INTERRUPT_REASON_FILE_NO_SPACE:I = 0x3

.field public static final INTERRUPT_REASON_FILE_SECURITY_CHECK_FAILED:I = 0x9

.field public static final INTERRUPT_REASON_FILE_TOO_LARGE:I = 0x5

.field public static final INTERRUPT_REASON_FILE_TOO_SHORT:I = 0xa

.field public static final INTERRUPT_REASON_FILE_TRANSIENT_ERROR:I = 0x7

.field public static final INTERRUPT_REASON_FILE_VIRUS_INFECTED:I = 0x6

.field public static final INTERRUPT_REASON_NETWORK_DISCONNECTED:I = 0xd

.field public static final INTERRUPT_REASON_NETWORK_FAILED:I = 0xb

.field public static final INTERRUPT_REASON_NETWORK_INVALID_REQUEST:I = 0xf

.field public static final INTERRUPT_REASON_NETWORK_SERVER_DOWN:I = 0xe

.field public static final INTERRUPT_REASON_NETWORK_TIMEOUT:I = 0xc

.field public static final INTERRUPT_REASON_NO_INTERRUPT:I = 0x0

.field public static final INTERRUPT_REASON_SERVER_BAD_CONTENT:I = 0x12

.field public static final INTERRUPT_REASON_SERVER_CERT_PROBLEM:I = 0x14

.field public static final INTERRUPT_REASON_SERVER_FAILED:I = 0x10

.field public static final INTERRUPT_REASON_SERVER_FORBIDDEN:I = 0x15

.field public static final INTERRUPT_REASON_SERVER_NO_RANGE:I = 0x11

.field public static final INTERRUPT_REASON_SERVER_UNAUTHORIZED:I = 0x13

.field public static final INTERRUPT_REASON_USER_CANCELED:I = 0x16

.field public static final INTERRUPT_REASON_USER_SHUTDOWN:I = 0x17

.field public static final STATE_COMPLETE:I = 0x2

.field public static final STATE_INTERRUPTED:I = 0x1

.field public static final STATE_IN_PROGRESS:I


# instance fields
.field public final id:I


# direct methods
.method protected constructor <init>(I)V
    .locals 0

    .line 2603
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2604
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$Download;->id:I

    .line 2605
    return-void
.end method

.method static downloadInfoToBundle(Lorg/mozilla/geckoview/WebExtension$Download$Info;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 4

    .line 2949
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 2951
    const-string v1, "bytesReceived"

    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->bytesReceived()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 2952
    const-string v1, "canResume"

    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->canResume()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2953
    const-string v1, "exists"

    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->fileExists()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2954
    const-string v1, "filename"

    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->filename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2955
    const-string v1, "fileSize"

    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->fileSize()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 2956
    const-string v1, "mime"

    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->mime()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2957
    const-string v1, "paused"

    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->paused()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2958
    const-string v1, "referrer"

    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->referrer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2959
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->startTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "startTime"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2960
    const-string v1, "state"

    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->state()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2961
    const-string v1, "totalBytes"

    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->totalBytes()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 2963
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->endTime()Ljava/lang/Long;

    move-result-object v1

    .line 2964
    if-eqz v1, :cond_0

    .line 2965
    const-string v2, "endTime"

    invoke-virtual {v1}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2967
    :cond_0
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->error()Ljava/lang/Integer;

    move-result-object v1

    .line 2968
    if-eqz v1, :cond_1

    .line 2969
    const-string v2, "error"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2971
    :cond_1
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->estimatedEndTime()Ljava/lang/Long;

    move-result-object p0

    .line 2972
    if-eqz p0, :cond_2

    .line 2973
    const-string v1, "estimatedEndTime"

    invoke-virtual {p0}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2976
    :cond_2
    return-object v0
.end method

.method static synthetic lambda$update$0(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2645
    instance-of v0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    if-eqz v0, :cond_0

    .line 2646
    move-object v0, p0

    check-cast v0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    .line 2648
    iget-object v1, v0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 2649
    new-instance p0, Ljava/lang/IllegalArgumentException;

    iget-object v0, v0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 2652
    :cond_0
    return-object p0
.end method


# virtual methods
.method setDelegate(Lorg/mozilla/geckoview/WebExtension$Download$Delegate;)V
    .locals 0

    .line 2607
    return-void
.end method

.method public update(Lorg/mozilla/geckoview/WebExtension$Download$Info;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension$Download$Info;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 2621
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2623
    const-string v1, "downloadItemId"

    iget v2, p0, Lorg/mozilla/geckoview/WebExtension$Download;->id:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2625
    const-string v1, "filename"

    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->filename()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2626
    const-string v1, "mime"

    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->mime()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2627
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->startTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "startTime"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2628
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->endTime()Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->endTime()Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const-string v3, "endTime"

    invoke-virtual {v0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2629
    const-string v1, "state"

    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->state()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2630
    const-string v1, "canResume"

    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->canResume()Z

    move-result v3

    invoke-virtual {v0, v1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2631
    const-string v1, "paused"

    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->paused()Z

    move-result v3

    invoke-virtual {v0, v1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2632
    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->error()Ljava/lang/Integer;

    move-result-object v1

    .line 2633
    if-eqz v1, :cond_1

    .line 2634
    const-string v3, "error"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2636
    :cond_1
    const-string v1, "totalBytes"

    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->totalBytes()J

    move-result-wide v3

    invoke-virtual {v0, v1, v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 2637
    const-string v1, "fileSize"

    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->fileSize()J

    move-result-wide v3

    invoke-virtual {v0, v1, v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 2638
    const-string v1, "exists"

    invoke-interface {p1}, Lorg/mozilla/geckoview/WebExtension$Download$Info;->fileExists()Z

    move-result p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2640
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 2641
    const-string v1, "GeckoView:WebExtension:DownloadChanged"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Download$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtension$Download$$ExternalSyntheticLambda0;-><init>()V

    .line 2642
    invoke-virtual {p1, v2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 2640
    return-object p1
.end method
