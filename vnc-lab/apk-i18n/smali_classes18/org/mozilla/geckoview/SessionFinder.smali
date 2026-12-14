.class public final Lorg/mozilla/geckoview/SessionFinder;
.super Ljava/lang/Object;
.source "SessionFinder.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoSessionFinder"

.field private static final sFlagNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private final mDispatcher:Lorg/mozilla/gecko/EventDispatcher;

.field private mDisplayFlags:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 27
    new-instance v0, Landroid/util/Pair;

    .line 29
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "forward"

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Landroid/util/Pair;

    .line 30
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "backwards"

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Landroid/util/Pair;

    .line 31
    const/16 v3, 0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "linksOnly"

    invoke-direct {v2, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Landroid/util/Pair;

    .line 32
    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "matchCase"

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v4, Landroid/util/Pair;

    .line 33
    const/4 v5, 0x4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "wholeWord"

    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array {v0, v1, v2, v3, v4}, [Landroid/util/Pair;

    move-result-object v0

    .line 28
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/SessionFinder;->sFlagNames:Ljava/util/List;

    .line 27
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/EventDispatcher;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionFinder;->mDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 63
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionFinder;->setDisplayFlags(I)V

    .line 64
    return-void
.end method

.method private static addFlagsToBundle(ILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 37
    sget-object v0, Lorg/mozilla/geckoview/SessionFinder;->sFlagNames:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 38
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    and-int/2addr v2, p0

    if-eqz v2, :cond_0

    .line 39
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 41
    :cond_0
    goto :goto_0

    .line 42
    :cond_1
    return-void
.end method

.method static getFlagsFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)I
    .locals 4

    .line 45
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 46
    return v0

    .line 49
    :cond_0
    nop

    .line 50
    sget-object v1, Lorg/mozilla/geckoview/SessionFinder;->sFlagNames:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 51
    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 52
    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    or-int/2addr v0, v2

    .line 54
    :cond_1
    goto :goto_0

    .line 55
    :cond_2
    return v0
.end method

.method static synthetic lambda$find$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$FinderResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 89
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$FinderResult;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-object v0
.end method


# virtual methods
.method public clear()V
    .locals 3

    .line 99
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionFinder;->mDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:ClearMatches"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 100
    return-void
.end method

.method public find(Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$FinderResult;",
            ">;"
        }
    .end annotation

    .line 83
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    sget-object v1, Lorg/mozilla/geckoview/SessionFinder;->sFlagNames:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 84
    const-string v1, "searchString"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-static {p2, v0}, Lorg/mozilla/geckoview/SessionFinder;->addFlagsToBundle(ILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 87
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionFinder;->mDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 88
    const-string p2, "GeckoView:FindInPage"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/SessionFinder$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/mozilla/geckoview/SessionFinder$$ExternalSyntheticLambda0;-><init>()V

    .line 89
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 87
    return-object p1
.end method

.method public getDisplayFlags()I
    .locals 1

    .line 112
    iget v0, p0, Lorg/mozilla/geckoview/SessionFinder;->mDisplayFlags:I

    return v0
.end method

.method public setDisplayFlags(I)V
    .locals 5

    .line 124
    iput p1, p0, Lorg/mozilla/geckoview/SessionFinder;->mDisplayFlags:I

    .line 126
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 127
    and-int/lit8 v1, p1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    const-string v4, "highlightAll"

    invoke-virtual {v0, v4, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 128
    and-int/lit8 v1, p1, 0x2

    if-eqz v1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    const-string v4, "dimPage"

    invoke-virtual {v0, v4, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 129
    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_2

    move v2, v3

    :cond_2
    const-string p1, "drawOutline"

    invoke-virtual {v0, p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 130
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionFinder;->mDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:DisplayMatches"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 131
    return-void
.end method
