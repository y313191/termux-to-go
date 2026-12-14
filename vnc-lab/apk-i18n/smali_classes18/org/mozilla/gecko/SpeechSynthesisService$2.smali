.class Lorg/mozilla/gecko/SpeechSynthesisService$2;
.super Ljava/lang/Object;
.source "SpeechSynthesisService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/SpeechSynthesisService;->registerVoicesByLocale()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 65
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smgetTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    .line 66
    if-nez v0, :cond_0

    .line 67
    const-string v0, "GeckoSpeechSynthesis"

    const-string v1, "TextToSpeech is not initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    return-void

    .line 71
    :cond_0
    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getDefaultLanguage()Ljava/util/Locale;

    move-result-object v1

    .line 72
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smgetAvailableLanguages()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Locale;

    .line 74
    invoke-virtual {v0, v3}, Landroid/speech/tts/TextToSpeech;->getFeatures(Ljava/util/Locale;)Ljava/util/Set;

    move-result-object v4

    .line 76
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_1

    .line 78
    const-string v7, "embeddedTts"

    invoke-interface {v4, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v4, v6

    goto :goto_1

    :cond_1
    move v4, v5

    .line 79
    :goto_1
    invoke-virtual {v3}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v7

    .line 80
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "moz-tts:android:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 82
    invoke-virtual {v3}, Ljava/util/Locale;->getDisplayName()Ljava/lang/String;

    move-result-object v9

    .line 83
    const-string v10, "_"

    const-string v11, "-"

    invoke-virtual {v7, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    xor-int/2addr v4, v6

    if-ne v1, v3, :cond_2

    move v5, v6

    .line 80
    :cond_2
    invoke-static {v8, v9, v7, v4, v5}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smregisterVoice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 86
    goto :goto_0

    .line 87
    :cond_3
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdoneRegisteringVoices()V

    .line 88
    return-void
.end method
