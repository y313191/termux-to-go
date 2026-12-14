.class public final Landroidx/media3/common/SpeedParameters;
.super Ljava/lang/Object;
.source "SpeedParameters.java"


# static fields
.field public static final DEFAULT:Landroidx/media3/common/SpeedParameters;


# instance fields
.field public final shouldMaintainPitch:Z

.field public final speedProvider:Landroidx/media3/common/audio/SpeedProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 26
    new-instance v0, Landroidx/media3/common/SpeedParameters;

    sget-object v1, Landroidx/media3/common/audio/SpeedProvider;->DEFAULT:Landroidx/media3/common/audio/SpeedProvider;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroidx/media3/common/SpeedParameters;-><init>(Landroidx/media3/common/audio/SpeedProvider;Z)V

    sput-object v0, Landroidx/media3/common/SpeedParameters;->DEFAULT:Landroidx/media3/common/SpeedParameters;

    return-void
.end method

.method public constructor <init>(Landroidx/media3/common/audio/SpeedProvider;Z)V
    .locals 0
    .param p1, "speedProvider"    # Landroidx/media3/common/audio/SpeedProvider;
    .param p2, "shouldMaintainPitch"    # Z

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Landroidx/media3/common/SpeedParameters;->speedProvider:Landroidx/media3/common/audio/SpeedProvider;

    .line 37
    iput-boolean p2, p0, Landroidx/media3/common/SpeedParameters;->shouldMaintainPitch:Z

    .line 38
    return-void
.end method
