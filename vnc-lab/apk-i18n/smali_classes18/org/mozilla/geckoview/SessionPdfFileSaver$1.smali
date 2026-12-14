.class Lorg/mozilla/geckoview/SessionPdfFileSaver$1;
.super Ljava/lang/Object;
.source "SessionPdfFileSaver.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/SessionPdfFileSaver;->createResponse(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/GeckoResult$OnValueListener<",
        "Lorg/mozilla/geckoview/WebResponse;",
        "Lorg/mozilla/geckoview/WebResponse;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$filename:Ljava/lang/String;

.field final synthetic val$originalUrl:Ljava/lang/String;

.field final synthetic val$requestExternalApp:Z

.field final synthetic val$skipConfirmation:Z

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$originalUrl:Ljava/lang/String;

    iput-object p2, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$url:Ljava/lang/String;

    iput-boolean p3, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$skipConfirmation:Z

    iput-boolean p4, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$requestExternalApp:Z

    iput-object p5, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$filename:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 102
    check-cast p1, Lorg/mozilla/geckoview/WebResponse;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->onValue(Lorg/mozilla/geckoview/WebResponse;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public onValue(Lorg/mozilla/geckoview/WebResponse;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebResponse;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation

    .line 105
    iget v0, p1, Lorg/mozilla/geckoview/WebResponse;->statusCode:I

    if-eqz v0, :cond_0

    iget v0, p1, Lorg/mozilla/geckoview/WebResponse;->statusCode:I

    goto :goto_0

    :cond_0
    const/16 v0, 0xc8

    .line 106
    :goto_0
    new-instance v1, Lorg/mozilla/geckoview/WebResponse$Builder;

    .line 108
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$originalUrl:Ljava/lang/String;

    const-string v3, "content://"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$url:Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$originalUrl:Ljava/lang/String;

    :goto_1
    invoke-direct {v1, v2}, Lorg/mozilla/geckoview/WebResponse$Builder;-><init>(Ljava/lang/String;)V

    .line 109
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/WebResponse$Builder;->statusCode(I)Lorg/mozilla/geckoview/WebResponse$Builder;

    move-result-object v0

    iget-object p1, p1, Lorg/mozilla/geckoview/WebResponse;->body:Ljava/io/InputStream;

    .line 110
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/WebResponse$Builder;->body(Ljava/io/InputStream;)Lorg/mozilla/geckoview/WebResponse$Builder;

    move-result-object p1

    iget-boolean v0, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$skipConfirmation:Z

    .line 111
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebResponse$Builder;->skipConfirmation(Z)Lorg/mozilla/geckoview/WebResponse$Builder;

    move-result-object p1

    iget-boolean v0, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$requestExternalApp:Z

    .line 112
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebResponse$Builder;->requestExternalApp(Z)Lorg/mozilla/geckoview/WebResponse$Builder;

    move-result-object p1

    .line 113
    const-string v0, "Content-Type"

    const-string v1, "application/pdf"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/WebResponse$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebResponse$Builder;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "attachment; filename=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$filename:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 114
    const-string v1, "Content-Disposition"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/geckoview/WebResponse$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebResponse$Builder;

    move-result-object p1

    .line 116
    invoke-virtual {p1}, Lorg/mozilla/geckoview/WebResponse$Builder;->build()Lorg/mozilla/geckoview/WebResponse;

    move-result-object p1

    .line 106
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
