.class Lorg/mozilla/geckoview/WebExtension$Menu;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Menu"
.end annotation


# instance fields
.field final extension:Lorg/mozilla/geckoview/WebExtension;

.field final icon:Lorg/mozilla/geckoview/Image;

.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension$MenuItem;",
            ">;"
        }
    .end annotation
.end field

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6

    .line 2378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2379
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->extension:Lorg/mozilla/geckoview/WebExtension;

    .line 2380
    const-string p1, "title"

    const-string v0, ""

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->title:Ljava/lang/String;

    .line 2381
    const-string p1, "items"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 2382
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->items:Ljava/util/List;

    .line 2383
    if-eqz p1, :cond_0

    .line 2384
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 2385
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->items:Ljava/util/List;

    new-instance v4, Lorg/mozilla/geckoview/WebExtension$MenuItem;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->extension:Lorg/mozilla/geckoview/WebExtension;

    invoke-direct {v4, v5, v2}, Lorg/mozilla/geckoview/WebExtension$MenuItem;-><init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2384
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2389
    :cond_0
    const-string p1, "icon"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2390
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/Image;->fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Image;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->icon:Lorg/mozilla/geckoview/Image;

    goto :goto_1

    .line 2392
    :cond_1
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->icon:Lorg/mozilla/geckoview/Image;

    .line 2394
    :goto_1
    return-void
.end method


# virtual methods
.method hide()V
    .locals 3

    .line 2406
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2407
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->extension:Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, v1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    const-string v2, "extensionId"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2409
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    const-string v2, "GeckoView:WebExtension:MenuHide"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2410
    return-void
.end method

.method show()V
    .locals 3

    .line 2398
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2399
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->extension:Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, v1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    const-string v2, "extensionId"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2401
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    const-string v2, "GeckoView:WebExtension:MenuShow"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2402
    return-void
.end method
