.class public final Landroidx/media3/common/AudioAttributes$Builder;
.super Ljava/lang/Object;
.source "AudioAttributes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/common/AudioAttributes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private allowedCapturePolicy:I

.field private contentType:I

.field private flags:I

.field private hapticChannelsMuted:Z

.field private isContentSpatialized:Z

.field private spatializationBehavior:I

.field private usage:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    const/4 v0, 0x0

    iput v0, p0, Landroidx/media3/common/AudioAttributes$Builder;->contentType:I

    .line 81
    iput v0, p0, Landroidx/media3/common/AudioAttributes$Builder;->flags:I

    .line 82
    const/4 v1, 0x1

    iput v1, p0, Landroidx/media3/common/AudioAttributes$Builder;->usage:I

    .line 83
    iput v1, p0, Landroidx/media3/common/AudioAttributes$Builder;->allowedCapturePolicy:I

    .line 84
    iput v0, p0, Landroidx/media3/common/AudioAttributes$Builder;->spatializationBehavior:I

    .line 85
    iput-boolean v0, p0, Landroidx/media3/common/AudioAttributes$Builder;->isContentSpatialized:Z

    .line 86
    iput-boolean v1, p0, Landroidx/media3/common/AudioAttributes$Builder;->hapticChannelsMuted:Z

    .line 87
    return-void
.end method

.method private constructor <init>(Landroidx/media3/common/AudioAttributes;)V
    .locals 1
    .param p1, "other"    # Landroidx/media3/common/AudioAttributes;

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iget v0, p1, Landroidx/media3/common/AudioAttributes;->contentType:I

    iput v0, p0, Landroidx/media3/common/AudioAttributes$Builder;->contentType:I

    .line 91
    iget v0, p1, Landroidx/media3/common/AudioAttributes;->flags:I

    iput v0, p0, Landroidx/media3/common/AudioAttributes$Builder;->flags:I

    .line 92
    iget v0, p1, Landroidx/media3/common/AudioAttributes;->usage:I

    iput v0, p0, Landroidx/media3/common/AudioAttributes$Builder;->usage:I

    .line 93
    iget v0, p1, Landroidx/media3/common/AudioAttributes;->allowedCapturePolicy:I

    iput v0, p0, Landroidx/media3/common/AudioAttributes$Builder;->allowedCapturePolicy:I

    .line 94
    iget v0, p1, Landroidx/media3/common/AudioAttributes;->spatializationBehavior:I

    iput v0, p0, Landroidx/media3/common/AudioAttributes$Builder;->spatializationBehavior:I

    .line 95
    iget-boolean v0, p1, Landroidx/media3/common/AudioAttributes;->isContentSpatialized:Z

    iput-boolean v0, p0, Landroidx/media3/common/AudioAttributes$Builder;->isContentSpatialized:Z

    .line 96
    iget-boolean v0, p1, Landroidx/media3/common/AudioAttributes;->hapticChannelsMuted:Z

    iput-boolean v0, p0, Landroidx/media3/common/AudioAttributes$Builder;->hapticChannelsMuted:Z

    .line 97
    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/common/AudioAttributes;Landroidx/media3/common/AudioAttributes$1;)V
    .locals 0
    .param p1, "x0"    # Landroidx/media3/common/AudioAttributes;
    .param p2, "x1"    # Landroidx/media3/common/AudioAttributes$1;

    .line 62
    invoke-direct {p0, p1}, Landroidx/media3/common/AudioAttributes$Builder;-><init>(Landroidx/media3/common/AudioAttributes;)V

    return-void
.end method


# virtual methods
.method public build()Landroidx/media3/common/AudioAttributes;
    .locals 10

    .line 152
    new-instance v9, Landroidx/media3/common/AudioAttributes;

    iget v1, p0, Landroidx/media3/common/AudioAttributes$Builder;->contentType:I

    iget v2, p0, Landroidx/media3/common/AudioAttributes$Builder;->flags:I

    iget v3, p0, Landroidx/media3/common/AudioAttributes$Builder;->usage:I

    iget v4, p0, Landroidx/media3/common/AudioAttributes$Builder;->allowedCapturePolicy:I

    iget v5, p0, Landroidx/media3/common/AudioAttributes$Builder;->spatializationBehavior:I

    iget-boolean v6, p0, Landroidx/media3/common/AudioAttributes$Builder;->isContentSpatialized:Z

    iget-boolean v7, p0, Landroidx/media3/common/AudioAttributes$Builder;->hapticChannelsMuted:Z

    const/4 v8, 0x0

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Landroidx/media3/common/AudioAttributes;-><init>(IIIIIZZLandroidx/media3/common/AudioAttributes$1;)V

    return-object v9
.end method

.method public setAllowedCapturePolicy(I)Landroidx/media3/common/AudioAttributes$Builder;
    .locals 0
    .param p1, "allowedCapturePolicy"    # I

    .line 123
    iput p1, p0, Landroidx/media3/common/AudioAttributes$Builder;->allowedCapturePolicy:I

    .line 124
    return-object p0
.end method

.method public setContentType(I)Landroidx/media3/common/AudioAttributes$Builder;
    .locals 0
    .param p1, "contentType"    # I

    .line 102
    iput p1, p0, Landroidx/media3/common/AudioAttributes$Builder;->contentType:I

    .line 103
    return-object p0
.end method

.method public setFlags(I)Landroidx/media3/common/AudioAttributes$Builder;
    .locals 0
    .param p1, "flags"    # I

    .line 109
    iput p1, p0, Landroidx/media3/common/AudioAttributes$Builder;->flags:I

    .line 110
    return-object p0
.end method

.method public setHapticChannelsMuted(Z)Landroidx/media3/common/AudioAttributes$Builder;
    .locals 0
    .param p1, "hapticChannelsMuted"    # Z

    .line 146
    iput-boolean p1, p0, Landroidx/media3/common/AudioAttributes$Builder;->hapticChannelsMuted:Z

    .line 147
    return-object p0
.end method

.method public setIsContentSpatialized(Z)Landroidx/media3/common/AudioAttributes$Builder;
    .locals 0
    .param p1, "isContentSpatialized"    # Z

    .line 138
    iput-boolean p1, p0, Landroidx/media3/common/AudioAttributes$Builder;->isContentSpatialized:Z

    .line 139
    return-object p0
.end method

.method public setSpatializationBehavior(I)Landroidx/media3/common/AudioAttributes$Builder;
    .locals 0
    .param p1, "spatializationBehavior"    # I

    .line 130
    iput p1, p0, Landroidx/media3/common/AudioAttributes$Builder;->spatializationBehavior:I

    .line 131
    return-object p0
.end method

.method public setUsage(I)Landroidx/media3/common/AudioAttributes$Builder;
    .locals 0
    .param p1, "usage"    # I

    .line 116
    iput p1, p0, Landroidx/media3/common/AudioAttributes$Builder;->usage:I

    .line 117
    return-object p0
.end method
