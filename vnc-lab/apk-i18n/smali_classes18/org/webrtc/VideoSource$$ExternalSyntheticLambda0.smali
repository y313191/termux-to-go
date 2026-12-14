.class public final synthetic Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/VideoSource;

.field public final synthetic f$1:Lorg/webrtc/VideoSource$AspectRatio;

.field public final synthetic f$2:Ljava/lang/Integer;

.field public final synthetic f$3:Lorg/webrtc/VideoSource$AspectRatio;

.field public final synthetic f$4:Ljava/lang/Integer;

.field public final synthetic f$5:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/VideoSource;Lorg/webrtc/VideoSource$AspectRatio;Ljava/lang/Integer;Lorg/webrtc/VideoSource$AspectRatio;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$0:Lorg/webrtc/VideoSource;

    iput-object p2, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$1:Lorg/webrtc/VideoSource$AspectRatio;

    iput-object p3, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Integer;

    iput-object p4, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$3:Lorg/webrtc/VideoSource$AspectRatio;

    iput-object p5, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$4:Ljava/lang/Integer;

    iput-object p6, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$5:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$0:Lorg/webrtc/VideoSource;

    iget-object v1, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$1:Lorg/webrtc/VideoSource$AspectRatio;

    iget-object v2, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Integer;

    iget-object v3, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$3:Lorg/webrtc/VideoSource$AspectRatio;

    iget-object v4, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$4:Ljava/lang/Integer;

    iget-object v5, p0, Lorg/webrtc/VideoSource$$ExternalSyntheticLambda0;->f$5:Ljava/lang/Integer;

    invoke-static/range {v0 .. v5}, Lorg/webrtc/VideoSource;->$r8$lambda$mD0mZ6w0bm1YhJD-jh0GhdASsQ0(Lorg/webrtc/VideoSource;Lorg/webrtc/VideoSource$AspectRatio;Ljava/lang/Integer;Lorg/webrtc/VideoSource$AspectRatio;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method
