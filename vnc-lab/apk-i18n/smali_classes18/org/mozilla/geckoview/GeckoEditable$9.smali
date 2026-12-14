.class Lorg/mozilla/geckoview/GeckoEditable$9;
.super Ljava/lang/Object;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->onDefaultKeyEvent(Landroid/os/IBinder;Landroid/view/KeyEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$event:Landroid/view/KeyEvent;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/view/KeyEvent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2395
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoEditable$9;->val$event:Landroid/view/KeyEvent;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$9;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2398
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$9;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-nez v0, :cond_0

    .line 2399
    return-void

    .line 2401
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$9;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$9;->val$event:Landroid/view/KeyEvent;

    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->onDefaultKeyEvent(Landroid/view/KeyEvent;)V

    .line 2402
    return-void
.end method
