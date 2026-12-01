.class public Lcom/termux/app/ux/UxClickStore;
.super Ljava/lang/Object;
.source "UxClickStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxClickStore$Script;,
        Lcom/termux/app/ux/UxClickStore$Settings;,
        Lcom/termux/app/ux/UxClickStore$Point;
    }
.end annotation


# static fields
.field private static final KEY:Ljava/lang/String; = "scripts"

.field private static final KEY_SETTINGS:Ljava/lang/String; = "settings"

.field private static final PREFS:Ljava/lang/String; = "uxclick"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Script;)V
    .locals 2

    .line 204
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 205
    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 206
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxClickStore;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 207
    return-void
.end method

.method public static copyOf(Lcom/termux/app/ux/UxClickStore$Script;)Lcom/termux/app/ux/UxClickStore$Script;
    .locals 0

    .line 345
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->toJsonObject(Lcom/termux/app/ux/UxClickStore$Script;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->fromJson(Lorg/json/JSONObject;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object p0

    return-object p0
.end method

.method public static find(Landroid/content/Context;J)Lcom/termux/app/ux/UxClickStore$Script;
    .locals 4

    .line 233
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxClickStore$Script;

    .line 234
    iget-wide v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    cmp-long v3, v1, p1

    if-nez v3, :cond_0

    .line 235
    return-object v0

    .line 237
    :cond_0
    goto :goto_0

    .line 238
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/termux/app/ux/UxClickStore$Script;
    .locals 14

    .line 321
    if-nez p0, :cond_0

    .line 322
    const/4 p0, 0x0

    return-object p0

    .line 324
    :cond_0
    new-instance v0, Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {v0}, Lcom/termux/app/ux/UxClickStore$Script;-><init>()V

    .line 325
    const-string v1, "id"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    .line 326
    const-string v1, "name"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    .line 327
    const-string v1, "w"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->w:I

    .line 328
    const-string v1, "h"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->h:I

    .line 329
    const-string v1, "points"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 330
    if-eqz p0, :cond_2

    .line 331
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 332
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 333
    if-nez v3, :cond_1

    .line 334
    goto :goto_1

    .line 336
    :cond_1
    iget-object v4, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    new-instance v5, Lcom/termux/app/ux/UxClickStore$Point;

    const-string v6, "x"

    invoke-virtual {v3, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const-string v7, "y"

    invoke-virtual {v3, v7, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    const-string v8, "d"

    const/16 v9, 0x12c

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 337
    const-string v10, "t"

    invoke-virtual {v3, v10, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    const-string v11, "ex"

    invoke-virtual {v3, v11, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    const-string v12, "ey"

    invoke-virtual {v3, v12, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 338
    const-string v13, "dur"

    invoke-virtual {v3, v13, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    move v9, v10

    move v10, v11

    move v11, v12

    move v12, v3

    invoke-direct/range {v5 .. v12}, Lcom/termux/app/ux/UxClickStore$Point;-><init>(IIIIIII)V

    .line 336
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 341
    :cond_2
    return-object v0
.end method

.method public static load(Landroid/content/Context;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxClickStore$Script;",
            ">;"
        }
    .end annotation

    .line 154
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 157
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "scripts"

    const-string v2, "[]"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 160
    nop

    .line 162
    :try_start_1
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 163
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p0, v2, :cond_3

    .line 164
    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v2

    .line 165
    nop

    .line 166
    instance-of v3, v2, Lorg/json/JSONObject;

    if-eqz v3, :cond_0

    .line 167
    check-cast v2, Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/termux/app/ux/UxClickStore;->fromJson(Lorg/json/JSONObject;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object v2

    goto :goto_1

    .line 168
    :cond_0
    instance-of v3, v2, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v3, :cond_1

    .line 172
    :try_start_2
    new-instance v3, Lorg/json/JSONObject;

    check-cast v2, Ljava/lang/String;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/termux/app/ux/UxClickStore;->fromJson(Lorg/json/JSONObject;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 174
    goto :goto_1

    .line 173
    :catchall_0
    move-exception v2

    .line 176
    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_2

    :try_start_3
    iget-object v3, v2, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 177
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 163
    :cond_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 181
    :cond_3
    goto :goto_2

    .line 180
    :catchall_1
    move-exception p0

    .line 182
    :goto_2
    return-object v0

    .line 158
    :catchall_2
    move-exception p0

    .line 159
    return-object v0
.end method

.method public static loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;
    .locals 6

    .line 243
    new-instance v0, Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-direct {v0}, Lcom/termux/app/ux/UxClickStore$Settings;-><init>()V

    .line 245
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "settings"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 246
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 249
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 250
    const-string p0, "intervalMs"

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, p0, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    .line 251
    const-string p0, "unitIsMs"

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    .line 252
    const-string p0, "singleLoopForever"

    const/4 v3, 0x1

    invoke-virtual {v1, p0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    .line 253
    const-string p0, "singleLoopCount"

    const/16 v4, 0xa

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    .line 254
    const-string p0, "loopForever"

    invoke-virtual {v1, p0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    .line 255
    const-string p0, "loopCount"

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    .line 256
    const-string p0, "selectedConfigId"

    const-wide/16 v4, 0x0

    invoke-virtual {v1, p0, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    .line 257
    const-string p0, "markerX"

    const/4 v4, -0x1

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    .line 258
    const-string p0, "markerY"

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 259
    const-string p0, "showMarker"

    invoke-virtual {v1, p0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->showMarker:Z

    .line 260
    const-string p0, "menuX"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->menuX:I

    .line 261
    const-string p0, "menuY"

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->menuY:I

    .line 262
    const-string p0, "mode"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 264
    goto :goto_1

    .line 247
    :cond_1
    :goto_0
    return-object v0

    .line 263
    :catchall_0
    move-exception p0

    .line 265
    :goto_1
    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 150
    const-string v0, "uxclick"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static remove(Landroid/content/Context;J)V
    .locals 5

    .line 210
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 211
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 212
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxClickStore$Script;

    iget-wide v2, v2, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    cmp-long v4, v2, p1

    if-nez v4, :cond_0

    .line 213
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 214
    goto :goto_1

    .line 211
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 217
    :cond_1
    :goto_1
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxClickStore;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 218
    return-void
.end method

.method public static rename(Landroid/content/Context;JLjava/lang/String;)V
    .locals 6

    .line 221
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 222
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxClickStore$Script;

    .line 223
    iget-wide v3, v2, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    cmp-long v5, v3, p1

    if-nez v5, :cond_0

    .line 224
    iput-object p3, v2, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    .line 225
    goto :goto_1

    .line 227
    :cond_0
    goto :goto_0

    .line 228
    :cond_1
    :goto_1
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxClickStore;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 229
    return-void
.end method

.method public static saveAll(Landroid/content/Context;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxClickStore$Script;",
            ">;)V"
        }
    .end annotation

    .line 186
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 188
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxClickStore$Script;

    .line 193
    new-instance v2, Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickStore;->toJson(Lcom/termux/app/ux/UxClickStore$Script;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 194
    goto :goto_0

    .line 198
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "scripts"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 200
    goto :goto_1

    .line 199
    :catchall_0
    move-exception p0

    .line 201
    :goto_1
    return-void
.end method

.method public static saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V
    .locals 4

    .line 271
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 272
    const-string v1, "intervalMs"

    iget-wide v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 273
    const-string v1, "unitIsMs"

    iget-boolean v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 274
    const-string v1, "singleLoopForever"

    iget-boolean v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 275
    const-string v1, "singleLoopCount"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 276
    const-string v1, "loopForever"

    iget-boolean v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 277
    const-string v1, "loopCount"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 278
    const-string v1, "selectedConfigId"

    iget-wide v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 279
    const-string v1, "markerX"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 280
    const-string v1, "markerY"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 281
    const-string v1, "showMarker"

    iget-boolean v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->showMarker:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 282
    const-string v1, "menuX"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->menuX:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 283
    const-string v1, "menuY"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->menuY:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 284
    const-string v1, "mode"

    iget p1, p1, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 285
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "settings"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 287
    goto :goto_0

    .line 286
    :catchall_0
    move-exception p0

    .line 288
    :goto_0
    return-void
.end method

.method public static toJson(Lcom/termux/app/ux/UxClickStore$Script;)Ljava/lang/String;
    .locals 6

    .line 292
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 293
    const-string v1, "id"

    iget-wide v2, p0, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 294
    const-string v1, "name"

    iget-object v2, p0, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 295
    const-string v1, "w"

    iget v2, p0, Lcom/termux/app/ux/UxClickStore$Script;->w:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 296
    const-string v1, "h"

    iget v2, p0, Lcom/termux/app/ux/UxClickStore$Script;->h:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 297
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 298
    iget-object p0, p0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxClickStore$Point;

    .line 299
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 300
    const-string v4, "x"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->x:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 301
    const-string v4, "y"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->y:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 302
    const-string v4, "d"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->d:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 303
    iget v4, v2, Lcom/termux/app/ux/UxClickStore$Point;->type:I

    if-eqz v4, :cond_0

    .line 306
    const-string v4, "t"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->type:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 307
    const-string v4, "ex"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->ex:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 308
    const-string v4, "ey"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->ey:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 309
    const-string v4, "dur"

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Point;->dur:I

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 311
    :cond_0
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 312
    goto :goto_0

    .line 313
    :cond_1
    const-string p0, "points"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 314
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 315
    :catchall_0
    move-exception p0

    .line 316
    const-string p0, "{}"

    return-object p0
.end method

.method private static toJsonObject(Lcom/termux/app/ux/UxClickStore$Script;)Lorg/json/JSONObject;
    .locals 1

    .line 350
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->toJson(Lcom/termux/app/ux/UxClickStore$Script;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 351
    :catchall_0
    move-exception p0

    .line 352
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method
