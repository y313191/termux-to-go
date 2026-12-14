.class public interface abstract Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;
.super Ljava/lang/Object;
.source "GeckoPreferenceController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoPreferenceController$Observer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Delegate"
.end annotation


# virtual methods
.method public onGeckoPreferenceChange(Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference<",
            "*>;)V"
        }
    .end annotation

    .line 367
    return-void
.end method
