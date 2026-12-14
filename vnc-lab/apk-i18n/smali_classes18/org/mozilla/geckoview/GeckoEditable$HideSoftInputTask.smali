.class Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;
.super Ljava/lang/Object;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoEditable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HideSoftInputTask"
.end annotation


# instance fields
.field private mCancelled:Z

.field private mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 131
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mCancelled:Z

    .line 132
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 155
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mCancelled:Z

    .line 156
    return-void
.end method

.method public run()V
    .locals 2

    .line 139
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mCancelled:Z

    if-eqz v0, :cond_0

    .line 140
    return-void

    .line 145
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    .line 146
    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v1

    .line 147
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_1

    .line 148
    return-void

    .line 151
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->hideSoftInput(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 152
    return-void
.end method
