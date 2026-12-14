.class public final synthetic Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$1:Ljava/io/InputStream;

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;Ljava/io/InputStream;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda2;->f$1:Ljava/io/InputStream;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda2;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda2;->f$1:Ljava/io/InputStream;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda2;->f$2:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->lambda$pdfInputStreamToFile$0(Lorg/mozilla/geckoview/GeckoResult;Ljava/io/InputStream;Landroid/content/Context;)V

    return-void
.end method
