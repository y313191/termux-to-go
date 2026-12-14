.class Lorg/mozilla/geckoview/GeckoView$3;
.super Ljava/lang/Object;
.source "GeckoView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoView;->onFocusChanged(ZILandroid/graphics/Rect;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 862
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$3;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 865
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$3;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->isFocused()Z

    move-result v0

    if-nez v0, :cond_0

    .line 866
    return-void

    .line 869
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$3;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/InputMethods;->getInputMethodManager(Landroid/content/Context;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    .line 881
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$3;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 884
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$3;->this$0:Lorg/mozilla/geckoview/GeckoView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fputmIsResettingFocus(Lorg/mozilla/geckoview/GeckoView;Z)V

    .line 885
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$3;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->clearFocus()V

    .line 889
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$3;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->requestFocus()Z

    .line 890
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$3;->this$0:Lorg/mozilla/geckoview/GeckoView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fputmIsResettingFocus(Lorg/mozilla/geckoview/GeckoView;Z)V

    .line 892
    :cond_1
    return-void
.end method
