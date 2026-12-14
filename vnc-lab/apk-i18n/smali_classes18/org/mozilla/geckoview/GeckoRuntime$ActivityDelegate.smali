.class public interface abstract Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;
.super Ljava/lang/Object;
.source "GeckoRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ActivityDelegate"
.end annotation


# virtual methods
.method public abstract onStartActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/PendingIntent;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end method
