.class public Lorg/mozilla/geckoview/PdfViewerController$SessionEditor;
.super Ljava/lang/Object;
.source "PdfViewerController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PdfViewerController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SessionEditor"
.end annotation


# static fields
.field private static final ADD_SIGNATURE:Ljava/lang/String; = "GeckoView:PdfViewer:AddSignature"


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lorg/mozilla/geckoview/PdfViewerController$SessionEditor;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 39
    return-void
.end method

.method static synthetic lambda$addSignature$0(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 60
    return-object p0
.end method

.method static synthetic lambda$addSignature$1(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 62
    check-cast p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    const-string v0, "GeckoView:PdfViewer:AddSignature"

    invoke-static {p0, v0}, Lorg/mozilla/geckoview/PdfViewerController$PdfViewerException;->from(Lorg/mozilla/gecko/EventDispatcher$QueryException;Ljava/lang/String;)Lorg/mozilla/geckoview/PdfViewerController$PdfViewerException;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addSignature(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 52
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 53
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 54
    const-string v1, "text"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    iget-object p1, p0, Lorg/mozilla/geckoview/PdfViewerController$SessionEditor;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 57
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 58
    const-string v1, "GeckoView:PdfViewer:AddSignature"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/PdfViewerController$SessionEditor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/geckoview/PdfViewerController$SessionEditor$$ExternalSyntheticLambda0;-><init>()V

    new-instance v1, Lorg/mozilla/geckoview/PdfViewerController$SessionEditor$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/mozilla/geckoview/PdfViewerController$SessionEditor$$ExternalSyntheticLambda1;-><init>()V

    .line 59
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 56
    return-object p1
.end method
