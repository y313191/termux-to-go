.class public final synthetic Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/gecko/util/GeckoBundle;

    check-cast p1, Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->lambda$handleMessage$2(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V

    return-void
.end method
