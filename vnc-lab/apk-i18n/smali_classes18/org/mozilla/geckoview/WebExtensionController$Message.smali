.class Lorg/mozilla/geckoview/WebExtensionController$Message;
.super Ljava/lang/Object;
.source "WebExtensionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtensionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Message"
.end annotation


# instance fields
.field final bundle:Lorg/mozilla/gecko/util/GeckoBundle;

.field final callback:Lorg/mozilla/gecko/util/EventCallback;

.field final event:Ljava/lang/String;

.field final session:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 68
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 69
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$Message;->event:Ljava/lang/String;

    .line 70
    iput-object p4, p0, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 71
    return-void
.end method
