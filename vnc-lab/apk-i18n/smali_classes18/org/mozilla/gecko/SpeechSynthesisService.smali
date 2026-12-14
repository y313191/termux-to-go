.class public Lorg/mozilla/gecko/SpeechSynthesisService;
.super Ljava/lang/Object;
.source "SpeechSynthesisService.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoSpeechSynthesis"

.field private static final VOICE_URI_PREFIX:Ljava/lang/String; = "moz-tts:android:"

.field private static sTTS:Ljava/lang/Object;


# direct methods
.method static bridge synthetic -$$Nest$smdispatchBoundary(Ljava/lang/String;II)V
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchBoundary(Ljava/lang/String;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchEnd(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchEnd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchError(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchError(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchStart(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchStart(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdoneRegisteringVoices()V
    .locals 0

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->doneRegisteringVoices()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetAvailableLanguages()Ljava/util/Set;
    .locals 1

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getAvailableLanguages()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgetTTS()Landroid/speech/tts/TextToSpeech;
    .locals 1

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smregisterVoice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/SpeechSynthesisService;->registerVoice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smregisterVoicesByLocale()V
    .locals 0

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->registerVoicesByLocale()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsetUtteranceListener()V
    .locals 0

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->setUtteranceListener()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native dispatchBoundary(Ljava/lang/String;II)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native dispatchEnd(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native dispatchError(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native dispatchStart(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native doneRegisteringVoices()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static getAvailableLanguages()Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation

    .line 93
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getAvailableLanguages()Ljava/util/Set;

    move-result-object v0

    .line 94
    if-eqz v0, :cond_0

    .line 95
    return-object v0

    .line 98
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 99
    invoke-static {}, Ljava/util/Locale;->getAvailableLocales()[Ljava/util/Locale;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 100
    invoke-virtual {v4}, Ljava/util/Locale;->getVariant()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/speech/tts/TextToSpeech;->isLanguageAvailable(Ljava/util/Locale;)I

    move-result v5

    if-lez v5, :cond_1

    .line 101
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 99
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 105
    :cond_2
    return-object v0
.end method

.method private static getTTS()Landroid/speech/tts/TextToSpeech;
    .locals 1

    .line 57
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    check-cast v0, Landroid/speech/tts/TextToSpeech;

    return-object v0
.end method

.method static getVoiceLocale(Ljava/lang/String;)Ljava/util/Locale;
    .locals 6

    .line 153
    const-string v0, "moz-tts:android:"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "_#"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 154
    new-instance v0, Ljava/util/Locale$Builder;

    invoke-direct {v0}, Ljava/util/Locale$Builder;-><init>()V

    const/4 v2, 0x0

    aget-object v3, p0, v2

    .line 155
    const/16 v4, 0x5f

    const/16 v5, 0x2d

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/Locale$Builder;->setLocale(Ljava/util/Locale;)Ljava/util/Locale$Builder;

    move-result-object v0

    .line 156
    array-length v3, p0

    const/4 v4, 0x1

    if-le v3, v4, :cond_0

    .line 157
    aget-object p0, p0, v4

    const-string v3, "[_-]"

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, v2

    .line 158
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    .line 159
    invoke-virtual {v0, p0}, Ljava/util/Locale$Builder;->setScript(Ljava/lang/String;)Ljava/util/Locale$Builder;

    .line 162
    :cond_0
    invoke-virtual {v0}, Ljava/util/Locale$Builder;->build()Ljava/util/Locale;

    move-result-object p0

    return-object p0
.end method

.method public static initSynth()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 28
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->initSynthInternal()V

    .line 29
    return-void
.end method

.method private static initSynthInternal()V
    .locals 3

    .line 33
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 34
    return-void

    .line 37
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 39
    new-instance v1, Landroid/speech/tts/TextToSpeech;

    new-instance v2, Lorg/mozilla/gecko/SpeechSynthesisService$1;

    invoke-direct {v2}, Lorg/mozilla/gecko/SpeechSynthesisService$1;-><init>()V

    invoke-direct {v1, v0, v2}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    sput-object v1, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    .line 54
    return-void
.end method

.method private static native registerVoice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static registerVoicesByLocale()V
    .locals 1

    .line 61
    new-instance v0, Lorg/mozilla/gecko/SpeechSynthesisService$2;

    invoke-direct {v0}, Lorg/mozilla/gecko/SpeechSynthesisService$2;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->postToBackgroundThread(Ljava/lang/Runnable;)V

    .line 90
    return-void
.end method

.method private static setUtteranceListener()V
    .locals 2

    .line 166
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 167
    const-string v0, "GeckoSpeechSynthesis"

    const-string v1, "TextToSpeech is not initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    return-void

    .line 171
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/SpeechSynthesisService$3;

    invoke-direct {v1}, Lorg/mozilla/gecko/SpeechSynthesisService$3;-><init>()V

    .line 172
    invoke-virtual {v0, v1}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceProgressListener(Landroid/speech/tts/UtteranceProgressListener;)I

    .line 205
    return-void
.end method

.method public static speak(Ljava/lang/String;Ljava/lang/String;FFF)Ljava/lang/String;
    .locals 9
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 122
    new-instance v7, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {v7, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 123
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v8

    .line 124
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, v8

    move-object v6, v7

    invoke-static/range {v0 .. v6}, Lorg/mozilla/gecko/SpeechSynthesisService;->speakInternal(Ljava/lang/String;Ljava/lang/String;FFFLjava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 125
    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    :goto_0
    return-object v8
.end method

.method private static speakInternal(Ljava/lang/String;Ljava/lang/String;FFFLjava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 2

    .line 137
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 138
    const-string p0, "GeckoSpeechSynthesis"

    const-string p1, "TextToSpeech is not initialized"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    return-void

    .line 142
    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 143
    const-string v1, "volume"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 144
    sget-object p4, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    check-cast p4, Landroid/speech/tts/TextToSpeech;

    .line 145
    invoke-static {p0}, Lorg/mozilla/gecko/SpeechSynthesisService;->getVoiceLocale(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p4, p0}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 146
    invoke-virtual {p4, p2}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    .line 147
    invoke-virtual {p4, p3}, Landroid/speech/tts/TextToSpeech;->setPitch(F)I

    .line 148
    const/4 p0, 0x0

    invoke-virtual {p4, p1, p0, v0, p5}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    move-result p1

    .line 149
    if-nez p1, :cond_1

    const/4 p0, 0x1

    :cond_1
    invoke-virtual {p6, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 150
    return-void
.end method

.method public static stop()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 221
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->stopInternal()V

    .line 222
    return-void
.end method

.method private static stopInternal()V
    .locals 2

    .line 226
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 227
    const-string v0, "GeckoSpeechSynthesis"

    const-string v1, "TextToSpeech is not initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    return-void

    .line 231
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 232
    return-void
.end method
