.class public final Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
.super Ljava/lang/Object;
.source "GeckoSessionSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSessionSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 31
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 40
    return-void
.end method


# virtual methods
.method public allowJavascript(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 167
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setAllowJavascript(Z)V

    .line 168
    return-object p0
.end method

.method public build()Lorg/mozilla/geckoview/GeckoSessionSettings;
    .locals 2

    .line 48
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    return-object v0
.end method

.method public chromeUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 58
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->-$$Nest$msetChromeUri(Lorg/mozilla/geckoview/GeckoSessionSettings;Ljava/lang/String;)V

    .line 59
    return-object p0
.end method

.method public contextId(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->-$$Nest$msetContextId(Lorg/mozilla/geckoview/GeckoSessionSettings;Ljava/lang/String;)V

    .line 98
    return-object p0
.end method

.method public displayMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 145
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setDisplayMode(I)V

    .line 146
    return-object p0
.end method

.method public fullAccessibilityTree(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 179
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setFullAccessibilityTree(Z)V

    .line 180
    return-object p0
.end method

.method public pictureInPictureToken(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 204
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setPictureInPictureToken(Ljava/lang/String;)V

    .line 205
    return-object p0
.end method

.method public screenId(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 69
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->-$$Nest$msetScreenId(Lorg/mozilla/geckoview/GeckoSessionSettings;I)V

    .line 70
    return-object p0
.end method

.method public suspendMediaWhenInactive(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 156
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setSuspendMediaWhenInactive(Z)V

    .line 157
    return-object p0
.end method

.method public usePrivateMode(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 80
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->-$$Nest$msetUsePrivateMode(Lorg/mozilla/geckoview/GeckoSessionSettings;Z)V

    .line 81
    return-object p0
.end method

.method public useTrackingProtection(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 109
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUseTrackingProtection(Z)V

    .line 110
    return-object p0
.end method

.method public userAgentMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 122
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 123
    return-object p0
.end method

.method public userAgentOverride(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 133
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentOverride(Ljava/lang/String;)V

    .line 134
    return-object p0
.end method

.method public viewportMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    .locals 1

    .line 191
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V

    .line 192
    return-object p0
.end method
