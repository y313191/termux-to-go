.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DateTimePrompt"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt$Type;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt$DatetimeType;
    }
.end annotation


# instance fields
.field public final defaultValue:Ljava/lang/String;

.field public final maxValue:Ljava/lang/String;

.field public final minValue:Ljava/lang/String;

.field public final stepValue:Ljava/lang/String;

.field public final type:I


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 6225
    const-string v0, ""

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1, v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt-IA;)V

    .line 6226
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->type:I

    .line 6227
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->defaultValue:Ljava/lang/String;

    .line 6228
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->minValue:Ljava/lang/String;

    .line 6229
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->maxValue:Ljava/lang/String;

    .line 6230
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->stepValue:Ljava/lang/String;

    .line 6231
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 1

    .line 6242
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p8, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt-IA;)V

    .line 6243
    iput p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->type:I

    .line 6244
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->defaultValue:Ljava/lang/String;

    .line 6245
    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->minValue:Ljava/lang/String;

    .line 6246
    iput-object p6, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->maxValue:Ljava/lang/String;

    .line 6247
    iput-object p7, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->stepValue:Ljava/lang/String;

    .line 6248
    return-void
.end method


# virtual methods
.method public confirm(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2

    .line 6259
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const-string v1, "datetime"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 6260
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    return-object p1
.end method
