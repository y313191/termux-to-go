.class public Lorg/webrtc/DtmfSender;
.super Ljava/lang/Object;
.source "DtmfSender.java"


# instance fields
.field private final lifecycleLock:Lorg/webrtc/NativeLifecycleLock;


# direct methods
.method public constructor <init>(J)V
    .locals 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lorg/webrtc/NativeLifecycleLock;

    const-string v1, "DtmfSender"

    invoke-direct {v0, v1, p1, p2}, Lorg/webrtc/NativeLifecycleLock;-><init>(Ljava/lang/String;J)V

    iput-object v0, p0, Lorg/webrtc/DtmfSender;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    .line 19
    return-void
.end method

.method static synthetic lambda$canInsertDtmf$0(J)Ljava/lang/Boolean;
    .locals 0

    .line 26
    invoke-static {p0, p1}, Lorg/webrtc/DtmfSender;->nativeCanInsertDtmf(J)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$duration$0(J)Ljava/lang/Integer;
    .locals 0

    .line 63
    invoke-static {p0, p1}, Lorg/webrtc/DtmfSender;->nativeDuration(J)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$insertDtmf$0(Ljava/lang/String;IIJ)Ljava/lang/Boolean;
    .locals 0

    .line 48
    invoke-static {p3, p4, p0, p1, p2}, Lorg/webrtc/DtmfSender;->nativeInsertDtmf(JLjava/lang/String;II)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$interToneGap$0(J)Ljava/lang/Integer;
    .locals 0

    .line 73
    invoke-static {p0, p1}, Lorg/webrtc/DtmfSender;->nativeInterToneGap(J)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$tones$0(J)Ljava/lang/String;
    .locals 0

    .line 55
    invoke-static {p0, p1}, Lorg/webrtc/DtmfSender;->nativeTones(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static native nativeCanInsertDtmf(J)Z
.end method

.method private static native nativeDuration(J)I
.end method

.method private static native nativeInsertDtmf(JLjava/lang/String;II)Z
.end method

.method private static native nativeInterToneGap(J)I
.end method

.method private static native nativeTones(J)Ljava/lang/String;
.end method


# virtual methods
.method public canInsertDtmf()Z
    .locals 2

    .line 25
    iget-object v0, p0, Lorg/webrtc/DtmfSender;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativePointerCallable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public dispose()V
    .locals 2

    .line 77
    iget-object v0, p0, Lorg/webrtc/DtmfSender;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->dispose(Lorg/webrtc/NativeLifecycleLock$NativeDisposer;)V

    .line 78
    return-void
.end method

.method public duration()I
    .locals 2

    .line 63
    iget-object v0, p0, Lorg/webrtc/DtmfSender;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativePointerCallable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public insertDtmf(Ljava/lang/String;II)Z
    .locals 2

    .line 46
    iget-object v0, p0, Lorg/webrtc/DtmfSender;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1, p2, p3}, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;II)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativePointerCallable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public interToneGap()I
    .locals 2

    .line 72
    iget-object v0, p0, Lorg/webrtc/DtmfSender;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativePointerCallable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public tones()Ljava/lang/String;
    .locals 2

    .line 55
    iget-object v0, p0, Lorg/webrtc/DtmfSender;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativePointerCallable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
