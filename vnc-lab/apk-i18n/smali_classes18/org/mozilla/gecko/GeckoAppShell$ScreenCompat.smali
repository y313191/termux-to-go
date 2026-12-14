.class interface abstract Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;
.super Ljava/lang/Object;
.source "GeckoAppShell.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoAppShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "ScreenCompat"
.end annotation


# virtual methods
.method public abstract getDensity(I)F
.end method

.method public abstract getDensityDpi(I)I
.end method

.method public abstract getDisplay(I)Landroid/view/Display;
.end method

.method public abstract getRotation(I)I
.end method

.method public abstract getScreenSize(I)Landroid/graphics/Rect;
.end method

.method public abstract onDisplayRemoved(I)V
.end method
