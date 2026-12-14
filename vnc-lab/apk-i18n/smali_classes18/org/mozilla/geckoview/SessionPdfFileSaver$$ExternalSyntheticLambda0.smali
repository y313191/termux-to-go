.class public final synthetic Lorg/mozilla/geckoview/SessionPdfFileSaver$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/SessionPdfFileSaver;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/SessionPdfFileSaver;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    iput-object p2, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$$ExternalSyntheticLambda0;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    iget-object v1, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$$ExternalSyntheticLambda0;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static {v0, v1, p1}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->$r8$lambda$4PNn1nhLXbEmIk35fa_hLd_v4_A(Lorg/mozilla/geckoview/SessionPdfFileSaver;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
