.class public final synthetic Lorg/webrtc/VideoSource$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/VideoSource;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/VideoSource;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda3;->f$0:Lorg/webrtc/VideoSource;

    iput-boolean p2, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda3;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda3;->f$0:Lorg/webrtc/VideoSource;

    iget-boolean v1, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda3;->f$1:Z

    invoke-static {v0, v1}, Lorg/webrtc/VideoSource;->$r8$lambda$ZLinJhwuegx387SlD8BWvwhkcrQ(Lorg/webrtc/VideoSource;Z)V

    return-void
.end method
