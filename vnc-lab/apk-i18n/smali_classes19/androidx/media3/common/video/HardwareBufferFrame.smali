.class public interface abstract Landroidx/media3/common/video/HardwareBufferFrame;
.super Ljava/lang/Object;
.source "HardwareBufferFrame.java"

# interfaces
.implements Landroidx/media3/common/video/Frame;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/common/video/HardwareBufferFrame$Builder;
    }
.end annotation


# virtual methods
.method public abstract buildUpon()Landroidx/media3/common/video/HardwareBufferFrame$Builder;
.end method

.method public abstract getHardwareBuffer()Landroid/hardware/HardwareBuffer;
.end method
