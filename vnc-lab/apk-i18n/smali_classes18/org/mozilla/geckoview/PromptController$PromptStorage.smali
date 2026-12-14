.class Lorg/mozilla/geckoview/PromptController$PromptStorage;
.super Ljava/lang/Object;
.source "PromptController.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PromptController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PromptStorage"
.end annotation


# instance fields
.field private final mPrompts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/PromptController$PromptStorage-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/PromptController$PromptStorage;-><init>()V

    return-void
.end method


# virtual methods
.method public addPrompt(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V
    .locals 2

    .line 56
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Prompt already exists! id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Prompts"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    return-void
.end method

.method public contains(Ljava/lang/String;)Z
    .locals 1

    .line 84
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public dismiss(Ljava/lang/String;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    .line 73
    if-nez p1, :cond_0

    .line 74
    return-void

    .line 76
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

    move-result-object v0

    .line 77
    if-eqz v0, :cond_1

    .line 78
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;->onPromptDismiss(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 80
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    return-void
.end method

.method public onPromptCompleted(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V
    .locals 1

    .line 68
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    return-void
.end method

.method public update(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V
    .locals 2

    .line 88
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    .line 89
    if-nez v0, :cond_0

    .line 90
    return-void

    .line 92
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

    move-result-object v0

    .line 93
    if-nez v0, :cond_1

    .line 94
    return-void

    .line 96
    :cond_1
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->setDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;)V

    .line 97
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;->onPromptUpdate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 98
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    return-void
.end method
