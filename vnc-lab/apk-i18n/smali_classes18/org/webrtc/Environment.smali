.class public final Lorg/webrtc/Environment;
.super Ljava/lang/Object;
.source "Environment.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/webrtc/Environment$Builder;
    }
.end annotation


# instance fields
.field private final webrtcEnv:J


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    invoke-static {p1}, Lorg/webrtc/Environment;->nativeCreate(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/webrtc/Environment;->webrtcEnv:J

    .line 57
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lorg/webrtc/Environment-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/webrtc/Environment;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static builder()Lorg/webrtc/Environment$Builder;
    .locals 1

    .line 34
    new-instance v0, Lorg/webrtc/Environment$Builder;

    invoke-direct {v0}, Lorg/webrtc/Environment$Builder;-><init>()V

    return-object v0
.end method

.method private static native nativeCreate(Ljava/lang/String;)J
.end method

.method private static native nativeCurrentTimeNanos(J)J
.end method

.method private static native nativeFree(J)V
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 52
    iget-wide v0, p0, Lorg/webrtc/Environment;->webrtcEnv:J

    invoke-static {v0, v1}, Lorg/webrtc/Environment;->nativeFree(J)V

    .line 53
    return-void
.end method

.method public getCurrentTimeNanos()J
    .locals 2

    .line 47
    iget-wide v0, p0, Lorg/webrtc/Environment;->webrtcEnv:J

    invoke-static {v0, v1}, Lorg/webrtc/Environment;->nativeCurrentTimeNanos(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public ref()J
    .locals 2

    .line 39
    iget-wide v0, p0, Lorg/webrtc/Environment;->webrtcEnv:J

    return-wide v0
.end method
