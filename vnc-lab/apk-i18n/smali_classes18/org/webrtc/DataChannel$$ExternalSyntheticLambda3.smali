.class public final synthetic Lorg/webrtc/DataChannel$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/webrtc/NativeLifecycleLock$NativeCallable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/DataChannel;

.field public final synthetic f$1:Lorg/webrtc/DataChannel$Buffer;


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/DataChannel;Lorg/webrtc/DataChannel$Buffer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda3;->f$0:Lorg/webrtc/DataChannel;

    iput-object p2, p0, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda3;->f$1:Lorg/webrtc/DataChannel$Buffer;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda3;->f$0:Lorg/webrtc/DataChannel;

    iget-object v1, p0, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda3;->f$1:Lorg/webrtc/DataChannel$Buffer;

    invoke-static {v0, v1}, Lorg/webrtc/DataChannel;->$r8$lambda$WtKj7Eo1A2kNTGkxc8plVzMLyxA(Lorg/webrtc/DataChannel;Lorg/webrtc/DataChannel$Buffer;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
