.class public interface abstract Lcom/termux/app/ux/UxDownloader$Listener;
.super Ljava/lang/Object;
.source "UxDownloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onProgress(Lcom/termux/app/ux/UxDownloader$Task;)V
.end method

.method public abstract onState(Lcom/termux/app/ux/UxDownloader$Task;)V
.end method
