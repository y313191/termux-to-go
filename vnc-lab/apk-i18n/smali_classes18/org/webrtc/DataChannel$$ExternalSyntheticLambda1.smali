.class public final synthetic Lorg/webrtc/DataChannel$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/webrtc/NativeLifecycleLock$NativeCallable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/DataChannel;


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/DataChannel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda1;->f$0:Lorg/webrtc/DataChannel;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda1;->f$0:Lorg/webrtc/DataChannel;

    invoke-static {v0}, Lorg/webrtc/DataChannel;->$r8$lambda$NVgrlaL3rG5f1B2rp8e5Bd5-c-o(Lorg/webrtc/DataChannel;)Lorg/webrtc/DataChannel$State;

    move-result-object v0

    return-object v0
.end method
