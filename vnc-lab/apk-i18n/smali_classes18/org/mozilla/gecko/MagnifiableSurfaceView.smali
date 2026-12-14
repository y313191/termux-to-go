.class public Lorg/mozilla/gecko/MagnifiableSurfaceView;
.super Landroid/view/SurfaceView;
.source "MagnifiableSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "MagnifiableSurfaceView"


# instance fields
.field private mHolder:Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 25
    return-void
.end method


# virtual methods
.method public getHolder()Landroid/view/SurfaceHolder;
    .locals 3

    .line 29
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView;->mHolder:Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;

    if-eqz v0, :cond_0

    .line 33
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 34
    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    .line 35
    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.widget.Magnifier"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 36
    iget-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView;->mHolder:Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;

    return-object v0

    .line 39
    :cond_0
    invoke-super {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    return-object v0
.end method

.method public setMagnifierSurface(Landroid/view/Surface;)V
    .locals 2

    .line 52
    if-eqz p1, :cond_0

    .line 53
    new-instance v0, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;

    invoke-virtual {p0}, Lorg/mozilla/gecko/MagnifiableSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;-><init>(Lorg/mozilla/gecko/MagnifiableSurfaceView;Landroid/view/SurfaceHolder;Landroid/view/Surface;)V

    iput-object v0, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView;->mHolder:Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;

    goto :goto_0

    .line 55
    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView;->mHolder:Lorg/mozilla/gecko/MagnifiableSurfaceView$SurfaceHolderWrapper;

    .line 57
    :goto_0
    return-void
.end method
