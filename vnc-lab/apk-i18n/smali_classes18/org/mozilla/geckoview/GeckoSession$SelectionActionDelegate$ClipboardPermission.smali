.class public Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ClipboardPermission"
.end annotation


# instance fields
.field public final screenPoint:Landroid/graphics/Point;

.field public final type:I

.field public final uri:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 4732
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4733
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->uri:Ljava/lang/String;

    .line 4734
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->type:I

    .line 4735
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->screenPoint:Landroid/graphics/Point;

    .line 4736
    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 4738
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4739
    const-string v0, "uri"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->uri:Ljava/lang/String;

    .line 4740
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->type:I

    .line 4741
    const-string v0, "screenPoint"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getPoint(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->screenPoint:Landroid/graphics/Point;

    .line 4742
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method
