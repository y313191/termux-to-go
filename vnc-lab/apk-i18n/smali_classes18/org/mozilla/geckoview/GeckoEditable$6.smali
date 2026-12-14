.class Lorg/mozilla/geckoview/GeckoEditable$6;
.super Ljava/lang/Object;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$reason:I

.field final synthetic val$toggleSoftInput:Z


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1929
    iput p2, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->val$reason:I

    iput-boolean p3, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->val$toggleSoftInput:Z

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1945
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$fputmIsNewICCreated(Lorg/mozilla/geckoview/GeckoEditable;Z)V

    .line 1947
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mSession:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1948
    if-eqz v0, :cond_0

    .line 1949
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/SessionTextInput;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->val$reason:I

    invoke-interface {v1, v0, v2}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->restartInput(Lorg/mozilla/geckoview/GeckoSession;I)V

    .line 1952
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->val$toggleSoftInput:Z

    if-nez v0, :cond_1

    .line 1953
    return-void

    .line 1955
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$6$1;

    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable$6;->val$reason:I

    invoke-direct {v1, p0, v2}, Lorg/mozilla/geckoview/GeckoEditable$6$1;-><init>(Lorg/mozilla/geckoview/GeckoEditable$6;I)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable;->postToInputConnection(Ljava/lang/Runnable;)V

    .line 1984
    return-void
.end method
