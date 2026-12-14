.class Lorg/mozilla/geckoview/GeckoSession$14;
.super Ljava/lang/Object;
.source "GeckoSession.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2046
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$14;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
