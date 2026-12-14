.class public interface abstract Landroidx/media3/common/video/FrameWriter;
.super Ljava/lang/Object;
.source "FrameWriter.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/common/video/FrameWriter$Info;
    }
.end annotation


# virtual methods
.method public abstract close()V
.end method

.method public abstract configure(Landroidx/media3/common/Format;J)V
.end method

.method public abstract dequeueInputFrame(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Landroidx/media3/common/video/AsyncFrame;
.end method

.method public abstract getInfo()Landroidx/media3/common/video/FrameWriter$Info;
.end method

.method public abstract queueInputFrame(Landroidx/media3/common/video/Frame;Landroidx/media3/common/video/SyncFenceWrapper;)V
.end method

.method public abstract signalEndOfStream()V
.end method
