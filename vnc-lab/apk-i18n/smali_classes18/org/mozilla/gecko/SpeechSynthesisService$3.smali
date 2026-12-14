.class Lorg/mozilla/gecko/SpeechSynthesisService$3;
.super Landroid/speech/tts/UtteranceProgressListener;
.source "SpeechSynthesisService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/SpeechSynthesisService;->setUtteranceListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 173
    invoke-direct {p0}, Landroid/speech/tts/UtteranceProgressListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Ljava/lang/String;)V
    .locals 0

    .line 176
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchEnd(Ljava/lang/String;)V

    .line 177
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 0

    .line 182
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchError(Ljava/lang/String;)V

    .line 183
    return-void
.end method

.method public onRangeStart(Ljava/lang/String;III)V
    .locals 0

    .line 202
    invoke-static {p1, p2, p3}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchBoundary(Ljava/lang/String;II)V

    .line 203
    return-void
.end method

.method public onStart(Ljava/lang/String;)V
    .locals 0

    .line 187
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchStart(Ljava/lang/String;)V

    .line 188
    return-void
.end method

.method public onStop(Ljava/lang/String;Z)V
    .locals 0

    .line 192
    if-eqz p2, :cond_0

    .line 193
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchEnd(Ljava/lang/String;)V

    goto :goto_0

    .line 196
    :cond_0
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchError(Ljava/lang/String;)V

    .line 198
    :goto_0
    return-void
.end method
