.class public final Lcom/termux/app/ux/UxVncStore;
.super Ljava/lang/Object;
.source "UxVncStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxVncStore$Server;
    }
.end annotation


# static fields
.field private static final KEY_SAVED:Ljava/lang/String; = "vnc_saved_servers"

.field private static final PREF_FILE:Ljava/lang/String; = "termux_shell_prefs"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    return-void
.end method

.method public static load(Landroid/content/Context;)Ljava/util/List;
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxVncStore$Server;",
            ">;"
        }
    .end annotation

    .line 39
    const-string v0, ""

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 40
    .local v1, "servers":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxVncStore$Server;>;"
    const-string v2, "termux_shell_prefs"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 41
    const-string v3, "vnc_saved_servers"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 42
    .local v2, "raw":Ljava/lang/String;
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_3

    .line 45
    :cond_0
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 46
    .local v3, "array":Lorg/json/JSONArray;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 47
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 48
    .local v5, "object":Lorg/json/JSONObject;
    if-nez v5, :cond_1

    goto :goto_1

    .line 49
    :cond_1
    new-instance v6, Lcom/termux/app/ux/UxVncStore$Server;

    invoke-direct {v6}, Lcom/termux/app/ux/UxVncStore$Server;-><init>()V

    .line 50
    .local v6, "server":Lcom/termux/app/ux/UxVncStore$Server;
    const-string v7, "name"

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/termux/app/ux/UxVncStore$Server;->name:Ljava/lang/String;

    .line 51
    const-string v7, "host"

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    .line 52
    const-string v7, "port"

    const-string v8, "5901"

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/termux/app/ux/UxVncStore$Server;->port:Ljava/lang/String;

    .line 53
    const-string v7, "password"

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/termux/app/ux/UxVncStore$Server;->password:Ljava/lang/String;

    .line 54
    iget-object v7, v6, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    .end local v5    # "object":Lorg/json/JSONObject;
    .end local v6    # "server":Lcom/termux/app/ux/UxVncStore$Server;
    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 57
    .end local v3    # "array":Lorg/json/JSONArray;
    .end local v4    # "i":I
    :cond_3
    goto :goto_2

    .line 56
    :catch_0
    move-exception v0

    .line 59
    :goto_2
    return-object v1

    .line 42
    :cond_4
    :goto_3
    return-object v1
.end method

.method public static save(Landroid/content/Context;Ljava/util/List;)V
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxVncStore$Server;",
            ">;)V"
        }
    .end annotation

    .line 63
    .local p1, "servers":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxVncStore$Server;>;"
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 65
    .local v0, "array":Lorg/json/JSONArray;
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxVncStore$Server;

    .line 66
    .local v2, "server":Lcom/termux/app/ux/UxVncStore$Server;
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 67
    .local v3, "object":Lorg/json/JSONObject;
    const-string v4, "name"

    iget-object v5, v2, Lcom/termux/app/ux/UxVncStore$Server;->name:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, ""

    if-nez v5, :cond_0

    move-object v5, v6

    goto :goto_1

    :cond_0
    :try_start_1
    iget-object v5, v2, Lcom/termux/app/ux/UxVncStore$Server;->name:Ljava/lang/String;

    :goto_1
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 68
    const-string v4, "host"

    iget-object v5, v2, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    if-nez v5, :cond_1

    move-object v5, v6

    goto :goto_2

    :cond_1
    iget-object v5, v2, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    :goto_2
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 69
    const-string v4, "port"

    iget-object v5, v2, Lcom/termux/app/ux/UxVncStore$Server;->port:Ljava/lang/String;

    if-nez v5, :cond_2

    const-string v5, "5901"

    goto :goto_3

    :cond_2
    iget-object v5, v2, Lcom/termux/app/ux/UxVncStore$Server;->port:Ljava/lang/String;

    :goto_3
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 70
    const-string v4, "password"

    iget-object v5, v2, Lcom/termux/app/ux/UxVncStore$Server;->password:Ljava/lang/String;

    if-nez v5, :cond_3

    goto :goto_4

    :cond_3
    iget-object v6, v2, Lcom/termux/app/ux/UxVncStore$Server;->password:Ljava/lang/String;

    :goto_4
    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 71
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 72
    nop

    .end local v2    # "server":Lcom/termux/app/ux/UxVncStore$Server;
    .end local v3    # "object":Lorg/json/JSONObject;
    goto :goto_0

    .line 74
    :cond_4
    goto :goto_5

    .line 73
    :catch_0
    move-exception v1

    .line 76
    :goto_5
    const-string v1, "termux_shell_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 77
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "vnc_saved_servers"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 78
    return-void
.end method
