.class public Lorg/mozilla/geckoview/PdfViewerController$PdfViewerException;
.super Ljava/lang/Exception;
.source "PdfViewerController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PdfViewerController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PdfViewerException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/PdfViewerController$PdfViewerException$Code;
    }
.end annotation


# static fields
.field public static final ERROR_NOT_A_PDF:I = -0x2

.field public static final ERROR_UNKNOWN:I = -0x1

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final code:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 80
    iput p1, p0, Lorg/mozilla/geckoview/PdfViewerController$PdfViewerException;->code:I

    .line 81
    return-void
.end method

.method static from(Lorg/mozilla/gecko/EventDispatcher$QueryException;Ljava/lang/String;)Lorg/mozilla/geckoview/PdfViewerController$PdfViewerException;
    .locals 2

    .line 111
    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 112
    const-string v0, "not a PDF"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No listener for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 114
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    new-instance p0, Lorg/mozilla/geckoview/PdfViewerController$PdfViewerException;

    const/4 p1, -0x1

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PdfViewerController$PdfViewerException;-><init>(I)V

    return-object p0

    .line 115
    :cond_1
    :goto_0
    new-instance p0, Lorg/mozilla/geckoview/PdfViewerController$PdfViewerException;

    const/4 p1, -0x2

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PdfViewerController$PdfViewerException;-><init>(I)V

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PdfViewerException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/geckoview/PdfViewerController$PdfViewerException;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
