.class public Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;
.super Ljava/lang/Object;
.source "PageExtractionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PageExtractionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SessionPageExtractor"
.end annotation


# static fields
.field private static final GET_PAGE_METADATA_EVENT:Ljava/lang/String; = "GeckoView:PageExtractor:GetPageMetadata"

.field private static final GET_TEXT_CONTENT_EVENT:Ljava/lang/String; = "GeckoView:PageExtractor:GetTextContent"

.field private static final GET_TEXT_CONTENT_RESULT_KEY:Ljava/lang/String; = "text"


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    iput-object p1, p0, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 129
    return-void
.end method

.method static synthetic lambda$getPageContent$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 157
    if-nez p0, :cond_0

    .line 158
    new-instance p0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;

    const-string v0, "NULL_RESULT"

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 161
    :cond_0
    const-string v0, "text"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 162
    if-nez p0, :cond_1

    .line 163
    new-instance p0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;

    const-string v0, "MALFORMED_RESULT"

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 166
    :cond_1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getPageContent$1(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 169
    new-instance v0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;

    const-string v1, "UNKNOWN_ERROR"

    invoke-direct {v0, v1, p0}, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getPageMetadata$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 188
    if-nez p0, :cond_0

    .line 189
    new-instance p0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;

    const-string v0, "NULL_RESULT"

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 192
    :cond_0
    invoke-static {p0}, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getPageMetadata$1(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 195
    new-instance v0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;

    const-string v1, "UNKNOWN_ERROR"

    invoke-direct {v0, v1, p0}, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getPageContent()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 139
    new-instance v0, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;-><init>(ZZ)V

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->getPageContent(Lorg/mozilla/geckoview/PageExtractionController$ContentParams;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public getPageContent(Lorg/mozilla/geckoview/PageExtractionController$ContentParams;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/PageExtractionController$ContentParams;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 151
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 152
    iget-object v0, p0, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 153
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 154
    invoke-virtual {p1}, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    const-string v1, "GeckoView:PageExtractor:GetTextContent"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor$$ExternalSyntheticLambda2;-><init>()V

    new-instance v1, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor$$ExternalSyntheticLambda3;-><init>()V

    .line 155
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 152
    return-object p1
.end method

.method public getPageMetadata()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;",
            ">;"
        }
    .end annotation

    .line 182
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 183
    iget-object v0, p0, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 184
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 185
    const-string v1, "GeckoView:PageExtractor:GetPageMetadata"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor$$ExternalSyntheticLambda1;-><init>()V

    .line 186
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 183
    return-object v0
.end method
