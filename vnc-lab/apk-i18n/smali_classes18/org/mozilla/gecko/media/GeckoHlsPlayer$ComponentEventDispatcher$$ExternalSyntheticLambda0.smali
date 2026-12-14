.class public final synthetic Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

.field public final synthetic f$1:Landroidx/media3/common/Format;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;Landroidx/media3/common/Format;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    iput-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/common/Format;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/common/Format;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->$r8$lambda$qnksRlALu28xN9yPtYFjoMvOlg0(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;Landroidx/media3/common/Format;)V

    return-void
.end method
