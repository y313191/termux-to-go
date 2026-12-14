.class Lorg/mozilla/geckoview/GeckoInputConnection$3;
.super Ljava/lang/Object;
.source "GeckoInputConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoInputConnection;->onTextChange()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

.field final synthetic val$extractedText:Landroid/view/inputmethod/ExtractedText;

.field final synthetic val$request:Landroid/view/inputmethod/ExtractedTextRequest;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)V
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

    .line 319
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->val$request:Landroid/view/inputmethod/ExtractedTextRequest;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->val$extractedText:Landroid/view/inputmethod/ExtractedText;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 322
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getInputDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->this$0:Lorg/mozilla/geckoview/GeckoInputConnection;

    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoInputConnection;->-$$Nest$fgetmSession(Lorg/mozilla/geckoview/GeckoInputConnection;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->val$request:Landroid/view/inputmethod/ExtractedTextRequest;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoInputConnection$3;->val$extractedText:Landroid/view/inputmethod/ExtractedText;

    invoke-interface {v0, v1, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->updateExtractedText(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)V

    .line 323
    return-void
.end method
