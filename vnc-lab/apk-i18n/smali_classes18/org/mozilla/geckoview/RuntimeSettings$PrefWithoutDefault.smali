.class Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
.super Lorg/mozilla/geckoview/RuntimeSettings$Pref;
.source "RuntimeSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/RuntimeSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PrefWithoutDefault"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/RuntimeSettings;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->this$0:Lorg/mozilla/geckoview/RuntimeSettings;

    .line 190
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 191
    return-void
.end method

.method private addToBundle(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 225
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->isSet()Z

    move-result v0

    if-nez v0, :cond_0

    .line 226
    return-void

    .line 228
    :cond_0
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->-$$Nest$maddToBundle(Lorg/mozilla/geckoview/RuntimeSettings$Pref;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 229
    return-void
.end method


# virtual methods
.method public commit()V
    .locals 1

    .line 216
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->isSet()Z

    move-result v0

    if-nez v0, :cond_0

    .line 219
    return-void

    .line 221
    :cond_0
    invoke-super {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit()V

    .line 222
    return-void
.end method

.method public get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 208
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->isSet()Z

    move-result v0

    if-nez v0, :cond_0

    .line 209
    const/4 v0, 0x0

    return-object v0

    .line 211
    :cond_0
    invoke-super {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public hasDefault()Z
    .locals 1

    .line 199
    const/4 v0, 0x0

    return v0
.end method
