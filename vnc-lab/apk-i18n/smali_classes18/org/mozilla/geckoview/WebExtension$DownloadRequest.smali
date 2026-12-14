.class public Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadRequest"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;,
        Lorg/mozilla/geckoview/WebExtension$DownloadRequest$ConflictActionFlags;
    }
.end annotation


# static fields
.field public static final CONFLICT_ACTION_OVERWRITE:I = 0x1

.field public static final CONFLICT_ACTION_PROMPT:I = 0x2

.field public static final CONFLICT_ACTION_UNIQUIFY:I


# instance fields
.field public final allowHttpErrors:Z

.field public final conflictActionFlag:I

.field public final downloadFlags:I

.field public final filename:Ljava/lang/String;

.field public final request:Lorg/mozilla/geckoview/WebRequest;

.field public final saveAs:Z


# direct methods
.method protected constructor <init>(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)V
    .locals 1

    .line 3033
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3034
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmRequest(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Lorg/mozilla/geckoview/WebRequest;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->request:Lorg/mozilla/geckoview/WebRequest;

    .line 3035
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmDownloadFlags(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->downloadFlags:I

    .line 3036
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmFilename(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->filename:Ljava/lang/String;

    .line 3037
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmConflictActionFlag(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->conflictActionFlag:I

    .line 3038
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmSaveAs(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->saveAs:Z

    .line 3039
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmAllowHttpErrors(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->allowHttpErrors:Z

    .line 3040
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
    .locals 8

    .line 3050
    const-string v0, "url"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3052
    new-instance v1, Lorg/mozilla/geckoview/WebRequest$Builder;

    invoke-direct {v1, v0}, Lorg/mozilla/geckoview/WebRequest$Builder;-><init>(Ljava/lang/String;)V

    .line 3054
    const-string v0, "method"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3055
    if-eqz v0, :cond_0

    .line 3056
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/WebRequest$Builder;->method(Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 3058
    const-string v2, "POST"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3059
    const-string v0, "body"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3060
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/WebRequest$Builder;->body(Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 3064
    :cond_0
    const-string v0, "headers"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 3065
    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 3066
    array-length v3, v0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v0, v4

    .line 3067
    const-string v6, "value"

    invoke-virtual {v5, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3068
    if-nez v6, :cond_1

    .line 3069
    const-string v6, "binaryValue"

    invoke-virtual {v5, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3071
    :cond_1
    const-string v7, "name"

    invoke-virtual {v5, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5, v6}, Lorg/mozilla/geckoview/WebRequest$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 3066
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 3075
    :cond_2
    invoke-virtual {v1}, Lorg/mozilla/geckoview/WebRequest$Builder;->build()Lorg/mozilla/geckoview/WebRequest;

    move-result-object v0

    .line 3077
    nop

    .line 3078
    const-string v1, "incognito"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 3079
    if-eqz v1, :cond_3

    .line 3080
    const/16 v1, 0x8

    goto :goto_1

    .line 3079
    :cond_3
    move v1, v2

    .line 3083
    :goto_1
    const-string v3, "allowHttpErrors"

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 3085
    nop

    .line 3086
    const-string v4, "conflictAction"

    invoke-virtual {p0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 3087
    if-eqz v4, :cond_5

    .line 3088
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x1

    sparse-switch v5, :sswitch_data_0

    :cond_4
    goto :goto_2

    :sswitch_0
    const-string v5, "overwrite"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    move v4, v2

    goto :goto_3

    :sswitch_1
    const-string v5, "prompt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    move v4, v6

    goto :goto_3

    :goto_2
    const/4 v4, -0x1

    :goto_3
    packed-switch v4, :pswitch_data_0

    goto :goto_4

    .line 3093
    :pswitch_0
    const/4 v2, 0x2

    goto :goto_4

    .line 3090
    :pswitch_1
    nop

    .line 3091
    move v2, v6

    .line 3098
    :cond_5
    :goto_4
    const-string v4, "saveAs"

    invoke-virtual {p0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 3100
    new-instance v5, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    invoke-direct {v5, v0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;-><init>(Lorg/mozilla/geckoview/WebRequest;)V

    .line 3101
    const-string v0, "filename"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->filename(Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    move-result-object p0

    .line 3102
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->downloadFlags(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    move-result-object p0

    .line 3103
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->conflictAction(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    move-result-object p0

    .line 3104
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->saveAs(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    move-result-object p0

    .line 3105
    invoke-virtual {p0, v3}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->allowHttpErrors(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    move-result-object p0

    .line 3106
    invoke-virtual {p0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->build()Lorg/mozilla/geckoview/WebExtension$DownloadRequest;

    move-result-object p0

    .line 3100
    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x3a66a69c -> :sswitch_1
        -0x2c690075 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
