.class public Lorg/mozilla/geckoview/GeckoPreferenceController;
.super Ljava/lang/Object;
.source "GeckoPreferenceController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;,
        Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;,
        Lorg/mozilla/geckoview/GeckoPreferenceController$PrefBranch;,
        Lorg/mozilla/geckoview/GeckoPreferenceController$PrefType;,
        Lorg/mozilla/geckoview/GeckoPreferenceController$Observer;
    }
.end annotation


# static fields
.field private static final CLEAR_PREF:Ljava/lang/String; = "GeckoView:Preferences:ClearPref"

.field private static final DEBUG:Z = false

.field private static final GET_PREF:Ljava/lang/String; = "GeckoView:Preferences:GetPref"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoPreference"

.field public static final PREF_BRANCH_DEFAULT:I = 0x1

.field public static final PREF_BRANCH_USER:I = 0x0

.field public static final PREF_TYPE_BOOL:I = 0x80

.field public static final PREF_TYPE_INT:I = 0x40

.field public static final PREF_TYPE_INVALID:I = 0x0

.field public static final PREF_TYPE_STRING:I = 0x20

.field private static final SET_PREF:Ljava/lang/String; = "GeckoView:Preferences:SetPref"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearGeckoUserPref(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 282
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 283
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 284
    const-string v1, "pref"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    const-string v1, "GeckoView:Preferences:ClearPref"

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static getGeckoPref(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference<",
            "*>;>;"
        }
    .end annotation

    .line 52
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 53
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 54
    const-string v1, "prefs"

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticBackport4;->m(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;Ljava/util/Collection;)V

    .line 55
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    .line 56
    const-string v1, "GeckoView:Preferences:GetPref"

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance v0, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda13;-><init>()V

    new-instance v1, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda14;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda14;-><init>()V

    .line 57
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    .line 55
    return-object p0
.end method

.method public static getGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference<",
            "*>;>;>;"
        }
    .end annotation

    .line 86
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 87
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 88
    const-string v1, "prefs"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;Ljava/util/Collection;)V

    .line 89
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    .line 90
    const-string v1, "GeckoView:Preferences:GetPref"

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance v0, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda15;-><init>()V

    new-instance v1, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda16;-><init>()V

    .line 91
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    .line 89
    return-object p0
.end method

.method static synthetic lambda$getGeckoPref$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 59
    if-eqz p0, :cond_2

    .line 62
    const-string v0, "prefs"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 63
    const-string v0, "Could not deserialize the preference."

    if-eqz p0, :cond_1

    array-length v1, p0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 64
    const/4 v1, 0x0

    aget-object p0, p0, v1

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;

    move-result-object p0

    .line 65
    if-eqz p0, :cond_0

    .line 68
    return-object p0

    .line 66
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 70
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 60
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Received a null preference message."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$getGeckoPref$1(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 72
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Could not retrieve the preference."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method static synthetic lambda$getGeckoPrefs$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 93
    if-eqz p0, :cond_1

    .line 96
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->fromBundleArray(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    move-result-object p0

    .line 97
    if-eqz p0, :cond_0

    .line 100
    return-object p0

    .line 98
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Could not deserialize the preference."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 94
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Received a null preference message."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$getGeckoPrefs$1(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 102
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Could not retrieve the preferences."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method static synthetic lambda$setGeckoPref$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 129
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->parseResponseFromSetting(Lorg/mozilla/gecko/util/GeckoBundle;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 130
    const/4 p0, 0x0

    return-object p0

    .line 132
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Unable to set preference."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$setGeckoPref$1(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 134
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Could not retrieve the results."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method static synthetic lambda$setGeckoPref$2(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 161
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->parseResponseFromSetting(Lorg/mozilla/gecko/util/GeckoBundle;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 162
    const/4 p0, 0x0

    return-object p0

    .line 164
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Unable to set preference."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$setGeckoPref$3(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 166
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Could not retrieve the results."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method static synthetic lambda$setGeckoPref$4(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 193
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->parseResponseFromSetting(Lorg/mozilla/gecko/util/GeckoBundle;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 194
    const/4 p0, 0x0

    return-object p0

    .line 196
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Unable to set preference."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$setGeckoPref$5(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 198
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Could not retrieve the results."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method static synthetic lambda$setGeckoPrefs$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 246
    if-eqz p0, :cond_3

    .line 249
    const-string v0, "prefs"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 250
    if-eqz p0, :cond_2

    .line 254
    new-instance v0, Ljava/util/HashMap;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 255
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 256
    const-string v4, "pref"

    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 257
    const-string v5, "isSet"

    invoke-virtual {v3, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 259
    if-eqz v4, :cond_0

    .line 262
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 260
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Received a null preference name."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 265
    :cond_1
    return-object v0

    .line 251
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Received a null result bundle."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 247
    :cond_3
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Received a null result message."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$setGeckoPrefs$1(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 267
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Could not retrieve the results."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method private static parseResponseFromSetting(Lorg/mozilla/gecko/util/GeckoBundle;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 210
    if-eqz p0, :cond_2

    .line 213
    const-string v0, "prefs"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 214
    if-eqz p0, :cond_1

    .line 217
    nop

    .line 218
    array-length v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 219
    aget-object p0, p0, v2

    const-string v0, "isSet"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    .line 221
    :cond_0
    return v2

    .line 215
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Received a null result bundle."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 211
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Received a null result message."

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setGeckoPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 185
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 186
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setBoolPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object p0

    .line 187
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 188
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticBackport3;->m(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const-string p2, "prefs"

    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundleArray(Ljava/lang/String;Ljava/util/Collection;)V

    .line 189
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    .line 190
    const-string p2, "GeckoView:Preferences:SetPref"

    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p1, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda11;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda11;-><init>()V

    new-instance p2, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda12;

    invoke-direct {p2}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda12;-><init>()V

    .line 191
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    .line 189
    return-object p0
.end method

.method public static setGeckoPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 153
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 154
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object p0

    .line 155
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 156
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticBackport0;->m(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const-string p2, "prefs"

    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundleArray(Ljava/lang/String;Ljava/util/Collection;)V

    .line 157
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    .line 158
    const-string p2, "GeckoView:Preferences:SetPref"

    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p1, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda7;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda7;-><init>()V

    new-instance p2, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda8;

    invoke-direct {p2}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda8;-><init>()V

    .line 159
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    .line 157
    return-object p0
.end method

.method public static setGeckoPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 121
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 122
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object p0

    .line 123
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 124
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticBackport2;->m(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const-string p2, "prefs"

    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundleArray(Ljava/lang/String;Ljava/util/Collection;)V

    .line 125
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    .line 126
    const-string p2, "GeckoView:Preferences:SetPref"

    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p1, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda9;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda9;-><init>()V

    new-instance p2, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda10;

    invoke-direct {p2}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda10;-><init>()V

    .line 127
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    .line 125
    return-object p0
.end method

.method public static setGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference<",
            "*>;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation

    .line 233
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 234
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 235
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    .line 236
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    goto :goto_0

    .line 239
    :cond_0
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 240
    const-string v1, "prefs"

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundleArray(Ljava/lang/String;Ljava/util/Collection;)V

    .line 242
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 243
    const-string v1, "GeckoView:Preferences:SetPref"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance v0, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda5;-><init>()V

    new-instance v1, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda6;-><init>()V

    .line 244
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    .line 242
    return-object p0
.end method

.method static toBranchString(I)Ljava/lang/String;
    .locals 3

    .line 441
    const-string v0, "default"

    packed-switch p0, :pswitch_data_0

    .line 447
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Tried to convert an unknown pref branch of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " !"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "GeckoPreference"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    return-object v0

    .line 445
    :pswitch_0
    return-object v0

    .line 443
    :pswitch_1
    const-string p0, "user"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static toTypeString(I)Ljava/lang/String;
    .locals 0

    .line 401
    sparse-switch p0, :sswitch_data_0

    .line 411
    const-string p0, "UNKNOWN"

    return-object p0

    .line 409
    :sswitch_0
    const-string p0, "PREF_BOOL"

    return-object p0

    .line 407
    :sswitch_1
    const-string p0, "PREF_INT"

    return-object p0

    .line 405
    :sswitch_2
    const-string p0, "PREF_STRING"

    return-object p0

    .line 403
    :sswitch_3
    const-string p0, "PREF_INVALID"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x20 -> :sswitch_2
        0x40 -> :sswitch_1
        0x80 -> :sswitch_0
    .end sparse-switch
.end method
