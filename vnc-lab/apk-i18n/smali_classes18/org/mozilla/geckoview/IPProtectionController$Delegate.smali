.class public interface abstract Lorg/mozilla/geckoview/IPProtectionController$Delegate;
.super Ljava/lang/Object;
.source "IPProtectionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/IPProtectionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Delegate"
.end annotation


# virtual methods
.method public onCountryListChanged(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/IPProtectionController$Country;",
            ">;)V"
        }
    .end annotation

    .line 306
    return-void
.end method

.method public onProxyStateChanged(Lorg/mozilla/geckoview/IPProtectionController$ProxyState;)V
    .locals 0

    .line 289
    return-void
.end method

.method public onServiceStateChanged(I)V
    .locals 0

    .line 281
    return-void
.end method

.method public onUsageChanged(Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;)V
    .locals 0

    .line 297
    return-void
.end method
