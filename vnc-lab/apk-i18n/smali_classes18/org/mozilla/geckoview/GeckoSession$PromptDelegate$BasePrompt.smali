.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BasePrompt"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;
    }
.end annotation


# instance fields
.field id:Ljava/lang/String;

.field private mDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

.field private mIsCompleted:Z

.field private mIsConfirmed:Z

.field private final mObserver:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;",
            ">;"
        }
    .end annotation
.end field

.field private mResult:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final title:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 0

    .line 5118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5119
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->title:Ljava/lang/String;

    .line 5120
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    .line 5121
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsConfirmed:Z

    .line 5122
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    .line 5123
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mObserver:Ljava/lang/ref/WeakReference;

    .line 5124
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V

    return-void
.end method

.method private complete()V
    .locals 1

    .line 5105
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    .line 5106
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mObserver:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;

    .line 5107
    if-eqz v0, :cond_0

    .line 5108
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;->onPromptCompleted(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 5110
    :cond_0
    return-void
.end method


# virtual methods
.method protected confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2

    .line 5134
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    if-nez v0, :cond_0

    .line 5138
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsConfirmed:Z

    .line 5139
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->complete()V

    .line 5140
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;-><init>(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    return-object v0

    .line 5135
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Cannot confirm/dismiss a Prompt twice."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2

    .line 5151
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    if-nez v0, :cond_0

    .line 5155
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->complete()V

    .line 5156
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;-><init>(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    return-object v0

    .line 5152
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Cannot confirm/dismiss a Prompt twice."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method dispatch(Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 5200
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    if-eqz v0, :cond_1

    .line 5204
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsConfirmed:Z

    if-nez v0, :cond_0

    .line 5205
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    goto :goto_0

    .line 5207
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mResult:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 5209
    :goto_0
    return-void

    .line 5201
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Trying to dispatch an incomplete prompt."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 5181
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mResult:Lorg/mozilla/gecko/util/GeckoBundle;

    if-nez v0, :cond_0

    .line 5183
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mResult:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5185
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mResult:Lorg/mozilla/gecko/util/GeckoBundle;

    return-object v0
.end method

.method public getDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;
    .locals 1

    .line 5177
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

    return-object v0
.end method

.method public isComplete()Z
    .locals 1

    .line 5196
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    return v0
.end method

.method public setDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;)V
    .locals 0

    .line 5166
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

    .line 5167
    return-void
.end method
