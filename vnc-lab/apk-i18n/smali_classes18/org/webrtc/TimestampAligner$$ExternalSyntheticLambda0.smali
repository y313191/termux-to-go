.class public final synthetic Lorg/webrtc/TimestampAligner$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/webrtc/NativeLifecycleLock$NativePointerCallable;


# instance fields
.field public final synthetic f$0:J


# direct methods
.method public synthetic constructor <init>(J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lorg/webrtc/TimestampAligner$$ExternalSyntheticLambda0;->f$0:J

    return-void
.end method


# virtual methods
.method public final call(J)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-wide v0, p0, Lorg/webrtc/TimestampAligner$$ExternalSyntheticLambda0;->f$0:J

    invoke-static {v0, v1, p1, p2}, Lorg/webrtc/TimestampAligner;->lambda$translateTimestamp$0(JJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
