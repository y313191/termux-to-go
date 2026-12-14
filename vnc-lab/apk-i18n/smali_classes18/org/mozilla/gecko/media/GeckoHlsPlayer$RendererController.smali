.class Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;
.super Ljava/lang/Object;
.source "GeckoHlsPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RendererController"
.end annotation


# instance fields
.field private final mEnableA:Z

.field private final mEnableV:Z


# direct methods
.method constructor <init>(ZZ)V
    .locals 0

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->mEnableV:Z

    .line 107
    iput-boolean p2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->mEnableA:Z

    .line 108
    return-void
.end method


# virtual methods
.method isAudioRendererEnabled()Z
    .locals 1

    .line 115
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->mEnableA:Z

    return v0
.end method

.method isVideoRendererEnabled()Z
    .locals 1

    .line 111
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->mEnableV:Z

    return v0
.end method
