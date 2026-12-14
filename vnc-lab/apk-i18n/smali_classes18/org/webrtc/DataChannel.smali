.class public Lorg/webrtc/DataChannel;
.super Ljava/lang/Object;
.source "DataChannel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/webrtc/DataChannel$Observer;,
        Lorg/webrtc/DataChannel$State;,
        Lorg/webrtc/DataChannel$Buffer;,
        Lorg/webrtc/DataChannel$Init;
    }
.end annotation


# instance fields
.field private final lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

.field private nativeObserver:J


# direct methods
.method public static synthetic $r8$lambda$2NtxCyxfXWYLrXZ5xXBbk6xRErc(Lorg/webrtc/DataChannel;)Ljava/lang/Long;
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/DataChannel;->lambda$bufferedAmount$0()Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$M_T12MEFQY40jj3sVteL3e2xXUY(Lorg/webrtc/DataChannel;)Ljava/lang/Integer;
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/DataChannel;->lambda$id$0()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$NVgrlaL3rG5f1B2rp8e5Bd5-c-o(Lorg/webrtc/DataChannel;)Lorg/webrtc/DataChannel$State;
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/DataChannel;->lambda$state$0()Lorg/webrtc/DataChannel$State;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WtKj7Eo1A2kNTGkxc8plVzMLyxA(Lorg/webrtc/DataChannel;Lorg/webrtc/DataChannel$Buffer;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1}, Lorg/webrtc/DataChannel;->lambda$send$0(Lorg/webrtc/DataChannel$Buffer;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$h2UXNQkpfRwl3-3a3sj72iTfySE(Lorg/webrtc/DataChannel;Lorg/webrtc/DataChannel$Observer;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/webrtc/DataChannel;->lambda$registerObserver$0(Lorg/webrtc/DataChannel$Observer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kC4TyNqQKrr0MvJzcTAKwGKDYzU(Lorg/webrtc/DataChannel;)V
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/DataChannel;->lambda$unregisterObserver$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$oViLaOw9oFYcfd0TnXt4WHeaDY8(Lorg/webrtc/DataChannel;)V
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/DataChannel;->lambda$close$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$oc_mR_ZBa-5eDBt0PNYt3IpVxhM(Lorg/webrtc/DataChannel;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/DataChannel;->lambda$label$0()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(J)V
    .locals 2

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    new-instance v0, Lorg/webrtc/NativeLifecycleLock;

    const-string v1, "DataChannel"

    invoke-direct {v0, v1, p1, p2}, Lorg/webrtc/NativeLifecycleLock;-><init>(Ljava/lang/String;J)V

    iput-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    .line 111
    return-void
.end method

.method private synthetic lambda$bufferedAmount$0()Ljava/lang/Long;
    .locals 2

    .line 150
    invoke-direct {p0}, Lorg/webrtc/DataChannel;->nativeBufferedAmount()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$close$0()V
    .locals 0

    .line 155
    invoke-direct {p0}, Lorg/webrtc/DataChannel;->nativeClose()V

    return-void
.end method

.method static synthetic lambda$dispose$0(J)V
    .locals 0

    .line 178
    invoke-static {p0, p1}, Lorg/webrtc/JniCommon;->nativeReleaseRef(J)V

    return-void
.end method

.method private synthetic lambda$id$0()Ljava/lang/Integer;
    .locals 1

    .line 138
    invoke-direct {p0}, Lorg/webrtc/DataChannel;->nativeId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$label$0()Ljava/lang/String;
    .locals 1

    .line 134
    invoke-direct {p0}, Lorg/webrtc/DataChannel;->nativeLabel()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$registerObserver$0(Lorg/webrtc/DataChannel$Observer;)V
    .locals 4

    .line 117
    iget-wide v0, p0, Lorg/webrtc/DataChannel;->nativeObserver:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 118
    iget-wide v0, p0, Lorg/webrtc/DataChannel;->nativeObserver:J

    invoke-direct {p0, v0, v1}, Lorg/webrtc/DataChannel;->nativeUnregisterObserver(J)V

    .line 120
    :cond_0
    invoke-direct {p0, p1}, Lorg/webrtc/DataChannel;->nativeRegisterObserver(Lorg/webrtc/DataChannel$Observer;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/webrtc/DataChannel;->nativeObserver:J

    .line 121
    return-void
.end method

.method private synthetic lambda$send$0(Lorg/webrtc/DataChannel$Buffer;)Ljava/lang/Boolean;
    .locals 2

    .line 164
    iget-object v0, p1, Lorg/webrtc/DataChannel$Buffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v0, v0, [B

    .line 165
    iget-object v1, p1, Lorg/webrtc/DataChannel$Buffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 166
    iget-boolean p1, p1, Lorg/webrtc/DataChannel$Buffer;->binary:Z

    invoke-direct {p0, v0, p1}, Lorg/webrtc/DataChannel;->nativeSend([BZ)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$state$0()Lorg/webrtc/DataChannel$State;
    .locals 1

    .line 142
    invoke-direct {p0}, Lorg/webrtc/DataChannel;->nativeState()Lorg/webrtc/DataChannel$State;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$unregisterObserver$0()V
    .locals 2

    .line 128
    iget-wide v0, p0, Lorg/webrtc/DataChannel;->nativeObserver:J

    invoke-direct {p0, v0, v1}, Lorg/webrtc/DataChannel;->nativeUnregisterObserver(J)V

    .line 129
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/webrtc/DataChannel;->nativeObserver:J

    .line 130
    return-void
.end method

.method private native nativeBufferedAmount()J
.end method

.method private native nativeClose()V
.end method

.method private native nativeId()I
.end method

.method private native nativeLabel()Ljava/lang/String;
.end method

.method private native nativeRegisterObserver(Lorg/webrtc/DataChannel$Observer;)J
.end method

.method private native nativeSend([BZ)Z
.end method

.method private native nativeState()Lorg/webrtc/DataChannel$State;
.end method

.method private native nativeUnregisterObserver(J)V
.end method


# virtual methods
.method public bufferedAmount()J
    .locals 2

    .line 150
    iget-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda8;-><init>(Lorg/webrtc/DataChannel;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativeCallable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public close()V
    .locals 2

    .line 155
    iget-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda0;-><init>(Lorg/webrtc/DataChannel;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->runIfAlive(Lorg/webrtc/NativeLifecycleLock$NativeRunnable;)Z

    .line 156
    return-void
.end method

.method public dispose()V
    .locals 4

    .line 172
    iget-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    invoke-virtual {v0}, Lorg/webrtc/NativeLifecycleLock;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 173
    return-void

    .line 175
    :cond_0
    iget-wide v0, p0, Lorg/webrtc/DataChannel;->nativeObserver:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 176
    invoke-virtual {p0}, Lorg/webrtc/DataChannel;->unregisterObserver()V

    .line 178
    :cond_1
    iget-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->dispose(Lorg/webrtc/NativeLifecycleLock$NativeDisposer;)V

    .line 179
    return-void
.end method

.method getNativeDataChannel()J
    .locals 2

    .line 183
    iget-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    invoke-virtual {v0}, Lorg/webrtc/NativeLifecycleLock;->getNativePointer()J

    move-result-wide v0

    return-wide v0
.end method

.method public id()I
    .locals 2

    .line 138
    iget-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda7;-><init>(Lorg/webrtc/DataChannel;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativeCallable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public label()Ljava/lang/String;
    .locals 2

    .line 134
    iget-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda6;-><init>(Lorg/webrtc/DataChannel;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativeCallable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public registerObserver(Lorg/webrtc/DataChannel$Observer;)V
    .locals 2

    .line 115
    iget-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda2;-><init>(Lorg/webrtc/DataChannel;Lorg/webrtc/DataChannel$Observer;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->run(Lorg/webrtc/NativeLifecycleLock$NativeRunnable;)V

    .line 122
    return-void
.end method

.method public send(Lorg/webrtc/DataChannel$Buffer;)Z
    .locals 2

    .line 160
    iget-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda3;-><init>(Lorg/webrtc/DataChannel;Lorg/webrtc/DataChannel$Buffer;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativeCallable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public state()Lorg/webrtc/DataChannel$State;
    .locals 2

    .line 142
    iget-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda1;-><init>(Lorg/webrtc/DataChannel;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativeCallable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/webrtc/DataChannel$State;

    return-object v0
.end method

.method public unregisterObserver()V
    .locals 2

    .line 126
    iget-object v0, p0, Lorg/webrtc/DataChannel;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lorg/webrtc/DataChannel$$ExternalSyntheticLambda5;-><init>(Lorg/webrtc/DataChannel;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->runIfAlive(Lorg/webrtc/NativeLifecycleLock$NativeRunnable;)Z

    .line 131
    return-void
.end method
