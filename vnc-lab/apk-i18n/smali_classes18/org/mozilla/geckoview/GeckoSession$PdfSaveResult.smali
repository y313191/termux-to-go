.class public Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PdfSaveResult"
.end annotation


# instance fields
.field public final bytes:[B

.field public final filename:Ljava/lang/String;

.field public final isPrivate:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 2877
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2878
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->filename:Ljava/lang/String;

    .line 2879
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->isPrivate:Z

    .line 2880
    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->bytes:[B

    .line 2881
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 2870
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2871
    const-string v0, "filename"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->filename:Ljava/lang/String;

    .line 2872
    const-string v0, "isPrivate"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->isPrivate:Z

    .line 2873
    const-string v0, "bytes"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;->bytes:[B

    .line 2874
    return-void
.end method
