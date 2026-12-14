.class Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;
.super Ljava/lang/Object;
.source "SessionAccessibility.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->sendEventNative(IIILorg/mozilla/gecko/util/GeckoBundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

.field final synthetic val$className:I

.field final synthetic val$eventData:Lorg/mozilla/gecko/util/GeckoBundle;

.field final synthetic val$eventType:I

.field final synthetic val$sourceId:I


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;IIILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    .line 737
    iput p2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$eventType:I

    iput p3, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$sourceId:I

    iput p4, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$className:I

    iput-object p5, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$eventData:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->this$1:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 740
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->this$1:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget v1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$eventType:I

    iget v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$sourceId:I

    iget v3, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$className:I

    iget-object v4, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;->val$eventData:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 741
    return-void
.end method
