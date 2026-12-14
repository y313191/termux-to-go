.class public final synthetic Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/exoplayer/RenderersFactory;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    return-void
.end method


# virtual methods
.method public final createRenderers(Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/text/TextOutput;Landroidx/media3/exoplayer/metadata/MetadataOutput;)[Landroidx/media3/exoplayer/Renderer;
    .locals 6

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-static/range {v0 .. v5}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->$r8$lambda$MxNBWvTlEDeWFUOUBG5wuWqxVsg(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/text/TextOutput;Landroidx/media3/exoplayer/metadata/MetadataOutput;)[Landroidx/media3/exoplayer/Renderer;

    move-result-object p1

    return-object p1
.end method
