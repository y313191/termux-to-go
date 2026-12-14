.class public final synthetic Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$3:Lorg/mozilla/geckoview/GeckoSession;

.field public final synthetic f$4:Ljava/util/function/Consumer;

.field public final synthetic f$5:Landroid/graphics/Rect;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;ILjava/util/concurrent/atomic/AtomicBoolean;Lorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;Landroid/graphics/Rect;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;

    iput p2, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$3:Lorg/mozilla/geckoview/GeckoSession;

    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$4:Ljava/util/function/Consumer;

    iput-object p6, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$5:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$3:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$4:Ljava/util/function/Consumer;

    iget-object v5, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;->f$5:Landroid/graphics/Rect;

    move-object v6, p1

    check-cast v6, Ljava/lang/Void;

    invoke-static/range {v0 .. v6}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->$r8$lambda$QGiiZP1gOmol87BF9krEQ2EXCs0(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;ILjava/util/concurrent/atomic/AtomicBoolean;Lorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;Landroid/graphics/Rect;Ljava/lang/Void;)V

    return-void
.end method
