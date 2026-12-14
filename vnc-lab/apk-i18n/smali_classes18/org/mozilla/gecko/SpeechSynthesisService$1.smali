.class Lorg/mozilla/gecko/SpeechSynthesisService$1;
.super Ljava/lang/Object;
.source "SpeechSynthesisService.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/SpeechSynthesisService;->initSynthInternal()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInit(I)V
    .locals 1

    .line 45
    if-eqz p1, :cond_0

    .line 46
    const-string p1, "GeckoSpeechSynthesis"

    const-string v0, "Failed to initialize TextToSpeech"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    return-void

    .line 50
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smsetUtteranceListener()V

    .line 51
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smregisterVoicesByLocale()V

    .line 52
    return-void
.end method
