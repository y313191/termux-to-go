.class Lorg/mozilla/geckoview/PromptController$PromptHandlers;
.super Ljava/lang/Object;
.source "PromptController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PromptController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PromptHandlers"
.end annotation


# instance fields
.field final mPromptHandlers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/PromptController$PromptHandler<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 798
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 799
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->mPromptHandlers:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/PromptController$PromptHandlers-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;-><init>()V

    return-void
.end method


# virtual methods
.method public handlerFor(Ljava/lang/String;)Lorg/mozilla/geckoview/PromptController$PromptHandler;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/PromptController$PromptHandler<",
            "*>;"
        }
    .end annotation

    .line 806
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->mPromptHandlers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/PromptController$PromptHandler;

    return-object p1
.end method

.method public register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/PromptController$PromptHandler<",
            "*>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 802
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->mPromptHandlers:Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 803
    return-void
.end method
