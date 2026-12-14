.class public final Lorg/mozilla/geckoview/SessionPdfFileSaver;
.super Ljava/lang/Object;
.source "SessionPdfFileSaver.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoPdfFileSaver"


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public static synthetic $r8$lambda$4PNn1nhLXbEmIk35fa_hLd_v4_A(Lorg/mozilla/geckoview/SessionPdfFileSaver;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->lambda$save$0(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 25
    return-void
.end method

.method public static createResponse(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation

    .line 97
    :try_start_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoWebExecutor;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoWebExecutor;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 98
    new-instance p0, Lorg/mozilla/geckoview/WebRequest;

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebRequest;-><init>(Ljava/lang/String;)V

    .line 99
    nop

    .line 100
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoWebExecutor;->fetch(Lorg/mozilla/geckoview/WebRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance v6, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;

    move-object v0, v6

    move-object v1, p3

    move-object v2, p1

    move v3, p4

    move v4, p5

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;-><init>(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V

    .line 101
    invoke-virtual {p0, v6}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 99
    return-object p0

    .line 119
    :catch_0
    move-exception p0

    .line 120
    const-string p1, "GeckoPdfFileSaver"

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$save$0(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 58
    const-string v1, "url"

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 59
    const-string v2, "filename"

    invoke-virtual {p2, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 60
    const-string v3, "originalUrl"

    invoke-virtual {p2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 56
    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->createResponse(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 63
    if-nez p2, :cond_0

    .line 64
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "Could not get a PDF response."

    invoke-direct {p2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 67
    :cond_0
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 69
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method static synthetic lambda$save$1(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 72
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 73
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public save()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation

    .line 34
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->save(Z)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public save(Z)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation

    .line 47
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 48
    const-string v1, "flatten"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 49
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 50
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 51
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    .line 52
    const-string v2, "GeckoView:PDFSave"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/SessionPdfFileSaver$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/SessionPdfFileSaver$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/SessionPdfFileSaver;Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v2, Lorg/mozilla/geckoview/SessionPdfFileSaver$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1}, Lorg/mozilla/geckoview/SessionPdfFileSaver$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 53
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 75
    return-object p1
.end method
