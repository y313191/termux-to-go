.class public final synthetic Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/core/view/OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoView;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v0, p1, p2}, Lorg/mozilla/geckoview/GeckoView;->$r8$lambda$3-Kl9E99f96z77Ya0aLN2SdsgjQ(Lorg/mozilla/geckoview/GeckoView;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p1

    return-object p1
.end method
