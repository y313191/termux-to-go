.class Lorg/mozilla/gecko/Clipboard$1;
.super Ljava/lang/Object;
.source "Clipboard.java"

# interfaces
.implements Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/Clipboard;->startTrackingClipboardData(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrimaryClipChanged()V
    .locals 1

    .line 279
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 280
    invoke-static {v0}, Lorg/mozilla/gecko/Clipboard;->updateSequenceNumber(Landroid/content/Context;)V

    .line 284
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoClipboardContentProvider;->onPrimaryClipChanged(Landroid/content/Context;)V

    .line 285
    return-void
.end method
