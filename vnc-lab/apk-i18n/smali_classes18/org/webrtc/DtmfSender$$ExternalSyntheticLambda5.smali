.class public final synthetic Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/webrtc/NativeLifecycleLock$NativePointerCallable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda5;->f$0:Ljava/lang/String;

    iput p2, p0, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda5;->f$1:I

    iput p3, p0, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda5;->f$2:I

    return-void
.end method


# virtual methods
.method public final call(J)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda5;->f$0:Ljava/lang/String;

    iget v1, p0, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda5;->f$1:I

    iget v2, p0, Lorg/webrtc/DtmfSender$$ExternalSyntheticLambda5;->f$2:I

    invoke-static {v0, v1, v2, p1, p2}, Lorg/webrtc/DtmfSender;->lambda$insertDtmf$0(Ljava/lang/String;IIJ)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
