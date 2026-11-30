.class public final Lcom/termux/app/ux/UxFtpProfile;
.super Ljava/lang/Object;
.source "UxFtpProfile.java"


# static fields
.field private static final KEY_PROFILES:Ljava/lang/String; = "profiles"

.field private static final MAX_PROFILES:I = 0x14

.field private static final PREFS:Ljava/lang/String; = "termux_shell_ftp"


# instance fields
.field public host:Ljava/lang/String;

.field public password:Ljava/lang/String;

.field public port:I

.field public secure:Z

.field public trustAll:Z

.field public user:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    .line 26
    const/16 v1, 0x15

    iput v1, p0, Lcom/termux/app/ux/UxFtpProfile;->port:I

    .line 27
    const-string v1, "anonymous"

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpProfile;->user:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lcom/termux/app/ux/UxFtpProfile;->password:Ljava/lang/String;

    .line 30
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpProfile;->secure:Z

    .line 32
    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpProfile;->trustAll:Z

    .line 35
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZ)V
    .locals 2
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I
    .param p3, "user"    # Ljava/lang/String;
    .param p4, "password"    # Ljava/lang/String;
    .param p5, "secure"    # Z
    .param p6, "trustAll"    # Z

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    .line 26
    const/16 v1, 0x15

    iput v1, p0, Lcom/termux/app/ux/UxFtpProfile;->port:I

    .line 27
    const-string v1, "anonymous"

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpProfile;->user:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lcom/termux/app/ux/UxFtpProfile;->password:Ljava/lang/String;

    .line 30
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpProfile;->secure:Z

    .line 32
    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpProfile;->trustAll:Z

    .line 39
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    .line 40
    iput p2, p0, Lcom/termux/app/ux/UxFtpProfile;->port:I

    .line 41
    iput-object p3, p0, Lcom/termux/app/ux/UxFtpProfile;->user:Ljava/lang/String;

    .line 42
    iput-object p4, p0, Lcom/termux/app/ux/UxFtpProfile;->password:Ljava/lang/String;

    .line 43
    iput-boolean p5, p0, Lcom/termux/app/ux/UxFtpProfile;->secure:Z

    .line 44
    iput-boolean p6, p0, Lcom/termux/app/ux/UxFtpProfile;->trustAll:Z

    .line 45
    return-void
.end method

.method public static forget(Landroid/content/Context;Lcom/termux/app/ux/UxFtpProfile;)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "profile"    # Lcom/termux/app/ux/UxFtpProfile;

    .line 104
    if-nez p1, :cond_0

    return-void

    .line 105
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/UxFtpProfile;->loadAll(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 106
    .local v0, "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 107
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxFtpProfile;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxFtpProfile;->key()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/termux/app/ux/UxFtpProfile;->key()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 108
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 109
    goto :goto_1

    .line 106
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 112
    .end local v1    # "i":I
    :cond_2
    :goto_1
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxFtpProfile;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 113
    return-void
.end method

.method public static loadAll(Landroid/content/Context;)Ljava/util/List;
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxFtpProfile;",
            ">;"
        }
    .end annotation

    .line 66
    const-string v0, ""

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 67
    .local v1, "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    invoke-static {p0}, Lcom/termux/app/ux/UxFtpProfile;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "profiles"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 68
    .local v2, "raw":Ljava/lang/String;
    if-nez v2, :cond_0

    return-object v1

    .line 70
    :cond_0
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 71
    .local v3, "array":Lorg/json/JSONArray;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 72
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 73
    .local v5, "object":Lorg/json/JSONObject;
    new-instance v6, Lcom/termux/app/ux/UxFtpProfile;

    invoke-direct {v6}, Lcom/termux/app/ux/UxFtpProfile;-><init>()V

    .line 74
    .local v6, "profile":Lcom/termux/app/ux/UxFtpProfile;
    const-string v7, "host"

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    .line 75
    const-string v7, "port"

    const/16 v8, 0x15

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    iput v7, v6, Lcom/termux/app/ux/UxFtpProfile;->port:I

    .line 76
    const-string v7, "user"

    const-string v8, "anonymous"

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/termux/app/ux/UxFtpProfile;->user:Ljava/lang/String;

    .line 77
    const-string v7, "password"

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/termux/app/ux/UxFtpProfile;->password:Ljava/lang/String;

    .line 78
    const-string v7, "secure"

    const/4 v8, 0x1

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    iput-boolean v7, v6, Lcom/termux/app/ux/UxFtpProfile;->secure:Z

    .line 79
    const-string v7, "trustAll"

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    iput-boolean v7, v6, Lcom/termux/app/ux/UxFtpProfile;->trustAll:Z

    .line 80
    iget-object v7, v6, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 71
    .end local v5    # "object":Lorg/json/JSONObject;
    .end local v6    # "profile":Lcom/termux/app/ux/UxFtpProfile;
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 84
    .end local v3    # "array":Lorg/json/JSONArray;
    .end local v4    # "i":I
    :cond_2
    goto :goto_1

    .line 82
    :catch_0
    move-exception v0

    .line 85
    :goto_1
    return-object v1
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .line 62
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "termux_shell_ftp"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static remember(Landroid/content/Context;Lcom/termux/app/ux/UxFtpProfile;)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "profile"    # Lcom/termux/app/ux/UxFtpProfile;

    .line 90
    if-eqz p1, :cond_4

    iget-object v0, p1, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 91
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/UxFtpProfile;->loadAll(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 92
    .local v0, "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 93
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxFtpProfile;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxFtpProfile;->key()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/termux/app/ux/UxFtpProfile;->key()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 94
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 95
    goto :goto_1

    .line 92
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 98
    .end local v1    # "i":I
    :cond_2
    :goto_1
    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 99
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x14

    if-le v1, v2, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_2

    .line 100
    :cond_3
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxFtpProfile;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 101
    return-void

    .line 90
    .end local v0    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    :cond_4
    :goto_3
    return-void
.end method

.method private static saveAll(Landroid/content/Context;Ljava/util/List;)V
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxFtpProfile;",
            ">;)V"
        }
    .end annotation

    .line 116
    .local p1, "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 117
    .local v0, "array":Lorg/json/JSONArray;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxFtpProfile;

    .line 119
    .local v2, "profile":Lcom/termux/app/ux/UxFtpProfile;
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 120
    .local v3, "object":Lorg/json/JSONObject;
    const-string v4, "host"

    iget-object v5, v2, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 121
    const-string v4, "port"

    iget v5, v2, Lcom/termux/app/ux/UxFtpProfile;->port:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 122
    const-string v4, "user"

    iget-object v5, v2, Lcom/termux/app/ux/UxFtpProfile;->user:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 123
    const-string v4, "password"

    iget-object v5, v2, Lcom/termux/app/ux/UxFtpProfile;->password:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 124
    const-string v4, "secure"

    iget-boolean v5, v2, Lcom/termux/app/ux/UxFtpProfile;->secure:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 125
    const-string v4, "trustAll"

    iget-boolean v5, v2, Lcom/termux/app/ux/UxFtpProfile;->trustAll:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 126
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 129
    nop

    .end local v3    # "object":Lorg/json/JSONObject;
    goto :goto_1

    .line 127
    :catch_0
    move-exception v3

    .line 130
    .end local v2    # "profile":Lcom/termux/app/ux/UxFtpProfile;
    :goto_1
    goto :goto_0

    .line 131
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/UxFtpProfile;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "profiles"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 132
    return-void
.end method


# virtual methods
.method public displayName()Ljava/lang/String;
    .locals 3

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpProfile;->user:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/termux/app/ux/UxFtpProfile;->port:I

    const/16 v2, 0x15

    if-ne v1, v2, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/UxFtpProfile;->port:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public key()Ljava/lang/String;
    .locals 2

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpProfile;->user:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/termux/app/ux/UxFtpProfile;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
