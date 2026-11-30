.class public final Lcom/termux/app/ux/UxQuickCommands;
.super Ljava/lang/Object;
.source "UxQuickCommands.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxQuickCommands$Command;
    }
.end annotation


# static fields
.field private static final KEY_COMMANDS:Ljava/lang/String; = "quick_commands"

.field private static final PREFS_NAME:Ljava/lang/String; = "termux_to_go_prefs"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    return-void
.end method

.method public static add(Landroid/content/Context;Lcom/termux/app/ux/UxQuickCommands$Command;)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "command"    # Lcom/termux/app/ux/UxQuickCommands$Command;

    .line 74
    invoke-static {p0}, Lcom/termux/app/ux/UxQuickCommands;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 75
    .local v0, "commands":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxQuickCommands$Command;>;"
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxQuickCommands;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 77
    return-void
.end method

.method public static defaults()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxQuickCommands$Command;",
            ">;"
        }
    .end annotation

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 92
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxQuickCommands$Command;>;"
    new-instance v1, Lcom/termux/app/ux/UxQuickCommands$Command;

    const-string v2, "pkg update"

    const-string v3, "\u66f4\u65b0\u8f6f\u4ef6\u5305\u5217\u8868"

    invoke-direct {v1, v2, v3}, Lcom/termux/app/ux/UxQuickCommands$Command;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    return-object v0
.end method

.method public static load(Landroid/content/Context;)Ljava/util/List;
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxQuickCommands$Command;",
            ">;"
        }
    .end annotation

    .line 43
    invoke-static {p0}, Lcom/termux/app/ux/UxQuickCommands;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "quick_commands"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 44
    .local v0, "raw":Ljava/lang/String;
    if-nez v0, :cond_0

    invoke-static {}, Lcom/termux/app/ux/UxQuickCommands;->defaults()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 46
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 48
    .local v1, "result":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxQuickCommands$Command;>;"
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 49
    .local v2, "array":Lorg/json/JSONArray;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 50
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 51
    .local v4, "object":Lorg/json/JSONObject;
    new-instance v5, Lcom/termux/app/ux/UxQuickCommands$Command;

    const-string v6, "label"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "description"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lcom/termux/app/ux/UxQuickCommands$Command;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    nop

    .end local v4    # "object":Lorg/json/JSONObject;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 55
    .end local v2    # "array":Lorg/json/JSONArray;
    .end local v3    # "i":I
    :cond_1
    nop

    .line 56
    return-object v1

    .line 53
    :catch_0
    move-exception v2

    .line 54
    .local v2, "ignored":Ljava/lang/Exception;
    invoke-static {}, Lcom/termux/app/ux/UxQuickCommands;->defaults()Ljava/util/List;

    move-result-object v3

    return-object v3
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .line 97
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "termux_to_go_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static remove(Landroid/content/Context;I)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "index"    # I

    .line 80
    invoke-static {p0}, Lcom/termux/app/ux/UxQuickCommands;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 81
    .local v0, "commands":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxQuickCommands$Command;>;"
    if-ltz p1, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_0

    goto :goto_0

    .line 82
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 83
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxQuickCommands;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 84
    return-void

    .line 81
    :cond_1
    :goto_0
    return-void
.end method

.method public static save(Landroid/content/Context;Ljava/util/List;)V
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxQuickCommands$Command;",
            ">;)V"
        }
    .end annotation

    .line 60
    .local p1, "commands":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxQuickCommands$Command;>;"
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 62
    .local v0, "array":Lorg/json/JSONArray;
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxQuickCommands$Command;

    .line 63
    .local v2, "command":Lcom/termux/app/ux/UxQuickCommands$Command;
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 64
    .local v3, "object":Lorg/json/JSONObject;
    const-string v4, "label"

    iget-object v5, v2, Lcom/termux/app/ux/UxQuickCommands$Command;->label:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    const-string v4, "description"

    iget-object v5, v2, Lcom/termux/app/ux/UxQuickCommands$Command;->description:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 66
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    nop

    .end local v2    # "command":Lcom/termux/app/ux/UxQuickCommands$Command;
    .end local v3    # "object":Lorg/json/JSONObject;
    goto :goto_0

    .line 69
    :cond_0
    goto :goto_1

    .line 68
    :catch_0
    move-exception v1

    .line 70
    :goto_1
    invoke-static {p0}, Lcom/termux/app/ux/UxQuickCommands;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "quick_commands"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    return-void
.end method
