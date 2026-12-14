.class public Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Selection"
.end annotation


# instance fields
.field public final availableActions:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final flags:I

.field private final mActionId:Ljava/lang/String;

.field private final mEventDispatcher:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/gecko/EventDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field public final screenRect:Landroid/graphics/RectF;

.field public final text:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 4506
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4507
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->flags:I

    .line 4508
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    .line 4509
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->screenRect:Landroid/graphics/RectF;

    .line 4510
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->availableActions:Ljava/util/Collection;

    .line 4511
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mActionId:Ljava/lang/String;

    .line 4512
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mEventDispatcher:Ljava/lang/ref/WeakReference;

    .line 4513
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/util/Set;Lorg/mozilla/gecko/EventDispatcher;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/mozilla/gecko/EventDispatcher;",
            ")V"
        }
    .end annotation

    .line 4493
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4494
    nop

    .line 4495
    const-string v0, "collapsed"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 4496
    const-string v1, "editable"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    or-int/2addr v0, v1

    .line 4497
    const-string v1, "password"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x4

    :cond_1
    or-int/2addr v0, v2

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->flags:I

    .line 4498
    const-string v0, "selection"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    .line 4499
    const-string v0, "screenRect"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getRectF(Ljava/lang/String;)Landroid/graphics/RectF;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->screenRect:Landroid/graphics/RectF;

    .line 4500
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->availableActions:Ljava/util/Collection;

    .line 4501
    const-string p2, "actionId"

    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mActionId:Ljava/lang/String;

    .line 4502
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mEventDispatcher:Ljava/lang/ref/WeakReference;

    .line 4503
    return-void
.end method


# virtual methods
.method public collapseToEnd()V
    .locals 1

    .line 4647
    const-string v0, "org.mozilla.geckoview.COLLAPSE_TO_END"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4648
    return-void
.end method

.method public collapseToStart()V
    .locals 1

    .line 4637
    const-string v0, "org.mozilla.geckoview.COLLAPSE_TO_START"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4638
    return-void
.end method

.method public copy()V
    .locals 1

    .line 4577
    const-string v0, "org.mozilla.geckoview.COPY"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4578
    return-void
.end method

.method public cut()V
    .locals 1

    .line 4567
    const-string v0, "org.mozilla.geckoview.CUT"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4568
    return-void
.end method

.method public delete()V
    .locals 1

    .line 4587
    const-string v0, "org.mozilla.geckoview.DELETE"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4588
    return-void
.end method

.method public execute(Ljava/lang/String;)V
    .locals 3

    .line 4535
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->isActionAvailable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4538
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mEventDispatcher:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/EventDispatcher;

    .line 4539
    if-nez v0, :cond_0

    .line 4541
    const-string p1, "GeckoSession"

    const-string v0, "Calling execute on a stale Selection."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4542
    return-void

    .line 4544
    :cond_0
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 4545
    const-string v2, "id"

    invoke-virtual {v1, v2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 4546
    const-string p1, "actionId"

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->mActionId:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 4547
    const-string p1, "GeckoView:ExecuteSelectionAction"

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 4548
    return-void

    .line 4536
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Action not available"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public hide()V
    .locals 1

    .line 4557
    const-string v0, "org.mozilla.geckoview.HIDE"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4558
    return-void
.end method

.method public isActionAvailable(Ljava/lang/String;)Z
    .locals 1

    .line 4524
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->availableActions:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public paste()V
    .locals 1

    .line 4597
    const-string v0, "org.mozilla.geckoview.PASTE"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4598
    return-void
.end method

.method public pasteAsPlainText()V
    .locals 1

    .line 4607
    const-string v0, "org.mozilla.geckoview.PASTE_AS_PLAIN_TEXT"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4608
    return-void
.end method

.method public selectAll()V
    .locals 1

    .line 4617
    const-string v0, "org.mozilla.geckoview.SELECT_ALL"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4618
    return-void
.end method

.method public unselect()V
    .locals 1

    .line 4627
    const-string v0, "org.mozilla.geckoview.UNSELECT"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 4628
    return-void
.end method
