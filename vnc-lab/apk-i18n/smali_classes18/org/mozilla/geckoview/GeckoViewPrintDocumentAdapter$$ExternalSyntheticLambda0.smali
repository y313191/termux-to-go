.class public final synthetic Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;

.field public final synthetic f$1:Landroid/os/ParcelFileDescriptor;

.field public final synthetic f$2:Landroid/print/PrintDocumentAdapter$WriteResultCallback;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda0;->f$1:Landroid/os/ParcelFileDescriptor;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda0;->f$2:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda0;->f$1:Landroid/os/ParcelFileDescriptor;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda0;->f$2:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->$r8$lambda$W3axu-EIOh5w-clfCPHySNP_5Po(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    return-void
.end method
