.class Lcom/termux/app/ux/UxHostsEntry$8;
.super Ljava/lang/Object;
.source "UxHostsEntry.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxHostsEntry;->applyToGecko(Landroid/content/Context;Ljava/util/LinkedHashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 506
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0

    .line 506
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxHostsEntry$8;->accept(Ljava/lang/Void;)V

    return-void
.end method

.method public accept(Ljava/lang/Void;)V
    .locals 0

    .line 509
    return-void
.end method
