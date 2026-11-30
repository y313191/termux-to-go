.class public interface abstract Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;
.super Ljava/lang/Object;
.source "VncSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/vnc/VncSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onConnected(II)V
.end method

.method public abstract onDisconnected(Ljava/lang/String;)V
.end method

.method public abstract onError(Ljava/lang/String;)V
.end method
