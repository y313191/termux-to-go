.class public final Lcom/termux/app/ux/UxRuleStore;
.super Ljava/lang/Object;
.source "UxRuleStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxRuleStore$Config;,
        Lcom/termux/app/ux/UxRuleStore$Rule;
    }
.end annotation


# static fields
.field public static final ACTION_LONG:I = 0x2

.field public static final ACTION_NODE:I = 0x3

.field public static final ACTION_SWIPE:I = 0x1

.field public static final ACTION_TAP:I = 0x0

.field public static final FIELD_ANY:I = 0x3

.field public static final FIELD_DESC:I = 0x1

.field public static final FIELD_ID:I = 0x2

.field public static final FIELD_TEXT:I = 0x0

.field private static final KEY:Ljava/lang/String; = "config"

.field private static final PREFS:Ljava/lang/String; = "ux_rules"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clamp(III)I
    .locals 0

    .line 150
    if-ge p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    if-le p0, p2, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method public static load(Landroid/content/Context;)Lcom/termux/app/ux/UxRuleStore$Config;
    .locals 10

    .line 67
    const-string v0, "enabled"

    const-string v1, ""

    new-instance v2, Lcom/termux/app/ux/UxRuleStore$Config;

    invoke-direct {v2}, Lcom/termux/app/ux/UxRuleStore$Config;-><init>()V

    .line 68
    if-nez p0, :cond_0

    .line 69
    return-object v2

    .line 72
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxRuleStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v3, "config"

    invoke-interface {p0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 73
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_2

    .line 76
    :cond_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 77
    const/4 p0, 0x0

    invoke-virtual {v3, v0, p0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v2, Lcom/termux/app/ux/UxRuleStore$Config;->enabled:Z

    .line 78
    const-string v4, "rules"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 79
    if-eqz v3, :cond_4

    .line 80
    const/4 v4, 0x0

    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_4

    .line 81
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 82
    if-nez v5, :cond_2

    .line 83
    goto/16 :goto_1

    .line 85
    :cond_2
    new-instance v6, Lcom/termux/app/ux/UxRuleStore$Rule;

    invoke-direct {v6}, Lcom/termux/app/ux/UxRuleStore$Rule;-><init>()V

    .line 86
    const-string v7, "id"

    add-int/lit8 v8, v4, 0x1

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    iput v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->id:I

    .line 87
    const/4 v7, 0x1

    invoke-virtual {v5, v0, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    iput-boolean v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    .line 88
    const-string v7, "pkg"

    invoke-virtual {v5, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    .line 89
    const-string v7, "keyword"

    invoke-virtual {v5, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->keyword:Ljava/lang/String;

    .line 90
    const-string v7, "field"

    invoke-virtual {v5, v7, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    const/4 v8, 0x3

    invoke-static {v7, p0, v8}, Lcom/termux/app/ux/UxRuleStore;->clamp(III)I

    move-result v7

    iput v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->field:I

    .line 91
    const-string v7, "exact"

    invoke-virtual {v5, v7, p0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    iput-boolean v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->exact:Z

    .line 92
    const-string v7, "action"

    invoke-virtual {v5, v7, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v7, p0, v8}, Lcom/termux/app/ux/UxRuleStore;->clamp(III)I

    move-result v7

    iput v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    .line 93
    const-string v7, "x1"

    invoke-virtual {v5, v7, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    const/16 v8, 0x2710

    invoke-static {v7, p0, v8}, Lcom/termux/app/ux/UxRuleStore;->clamp(III)I

    move-result v7

    iput v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->x1:I

    .line 94
    const-string v7, "y1"

    invoke-virtual {v5, v7, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v7, p0, v8}, Lcom/termux/app/ux/UxRuleStore;->clamp(III)I

    move-result v7

    iput v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->y1:I

    .line 95
    const-string v7, "x2"

    invoke-virtual {v5, v7, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v7, p0, v8}, Lcom/termux/app/ux/UxRuleStore;->clamp(III)I

    move-result v7

    iput v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->x2:I

    .line 96
    const-string v7, "y2"

    invoke-virtual {v5, v7, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v7, p0, v8}, Lcom/termux/app/ux/UxRuleStore;->clamp(III)I

    move-result v7

    iput v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->y2:I

    .line 97
    const-string v7, "durationMs"

    const/16 v9, 0x1f4

    invoke-virtual {v5, v7, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    const/16 v9, 0x32

    invoke-static {v7, v9, v8}, Lcom/termux/app/ux/UxRuleStore;->clamp(III)I

    move-result v7

    iput v7, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->durationMs:I

    .line 98
    const-string v7, "cooldownMs"

    const/16 v8, 0x5dc

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const/16 v7, 0xc8

    const v8, 0xea60

    invoke-static {v5, v7, v8}, Lcom/termux/app/ux/UxRuleStore;->clamp(III)I

    move-result v5

    iput v5, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->cooldownMs:I

    .line 99
    iget-object v5, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_3

    iget-object v5, v6, Lcom/termux/app/ux/UxRuleStore$Rule;->keyword:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_3

    .line 100
    iget-object v5, v2, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 105
    :cond_4
    goto :goto_3

    .line 74
    :cond_5
    :goto_2
    return-object v2

    .line 104
    :catchall_0
    move-exception p0

    .line 106
    :goto_3
    return-object v2
.end method

.method public static nextId(Lcom/termux/app/ux/UxRuleStore$Config;)I
    .locals 3

    .line 142
    nop

    .line 143
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 144
    iget-object v2, p0, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxRuleStore$Rule;

    iget v2, v2, Lcom/termux/app/ux/UxRuleStore$Rule;->id:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 143
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 146
    :cond_0
    add-int/lit8 v1, v1, 0x1

    return v1
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 63
    const-string v0, "ux_rules"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static save(Landroid/content/Context;Lcom/termux/app/ux/UxRuleStore$Config;)V
    .locals 8

    .line 110
    const-string v0, "enabled"

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 114
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 115
    iget-boolean v2, p1, Lcom/termux/app/ux/UxRuleStore$Config;->enabled:Z

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 116
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 117
    const/4 v3, 0x0

    :goto_0
    iget-object v4, p1, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 118
    iget-object v4, p1, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/termux/app/ux/UxRuleStore$Rule;

    .line 119
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 120
    const-string v6, "id"

    iget v7, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->id:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 121
    iget-boolean v6, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 122
    const-string v6, "pkg"

    iget-object v7, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 123
    const-string v6, "keyword"

    iget-object v7, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->keyword:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 124
    const-string v6, "field"

    iget v7, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->field:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 125
    const-string v6, "exact"

    iget-boolean v7, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->exact:Z

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 126
    const-string v6, "action"

    iget v7, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 127
    const-string v6, "x1"

    iget v7, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->x1:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 128
    const-string v6, "y1"

    iget v7, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->y1:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 129
    const-string v6, "x2"

    iget v7, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->x2:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 130
    const-string v6, "y2"

    iget v7, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->y2:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 131
    const-string v6, "durationMs"

    iget v7, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->durationMs:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 132
    const-string v6, "cooldownMs"

    iget v4, v4, Lcom/termux/app/ux/UxRuleStore$Rule;->cooldownMs:I

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 133
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 117
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 135
    :cond_1
    const-string p1, "rules"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 136
    invoke-static {p0}, Lcom/termux/app/ux/UxRuleStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "config"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 138
    goto :goto_1

    .line 137
    :catchall_0
    move-exception p0

    .line 139
    :goto_1
    return-void

    .line 111
    :cond_2
    :goto_2
    return-void
.end method
