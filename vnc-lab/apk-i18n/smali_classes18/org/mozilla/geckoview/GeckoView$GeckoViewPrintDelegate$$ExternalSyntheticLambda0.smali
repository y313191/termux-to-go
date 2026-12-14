.class public final synthetic Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;

    check-cast p1, Ljava/io/InputStream;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->$r8$lambda$p1Hej6FS2JK0_iORlKQ2wQsXiIE(Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;Ljava/io/InputStream;)V

    return-void
.end method
