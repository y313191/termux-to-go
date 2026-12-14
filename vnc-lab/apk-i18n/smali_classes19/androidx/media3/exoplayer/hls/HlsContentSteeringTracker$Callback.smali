.class public interface abstract Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;
.super Ljava/lang/Object;
.source "HlsContentSteeringTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract onCurrentPathwayUpdated(Ljava/lang/String;Ljava/lang/String;J)V
.end method

.method public abstract onNewPathwayAvailable(Ljava/lang/String;Ljava/lang/String;Lcom/google/common/collect/ImmutableList;Lcom/google/common/collect/ImmutableList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation
.end method
