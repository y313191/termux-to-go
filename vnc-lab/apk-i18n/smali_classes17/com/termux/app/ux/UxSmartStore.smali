.class public Lcom/termux/app/ux/UxSmartStore;
.super Ljava/lang/Object;
.source "UxSmartStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxSmartStore$Task;,
        Lcom/termux/app/ux/UxSmartStore$Step;
    }
.end annotation


# static fields
.field private static final KEY_SETTINGS:Ljava/lang/String; = "settings"

.field private static final KEY_TASKS:Ljava/lang/String; = "tasks"

.field private static final PREFS:Ljava/lang/String; = "uxsmart"

.field public static final TYPE_BACK:I = 0x3

.field public static final TYPE_CLICK:I = 0x0

.field public static final TYPE_SWIPE:I = 0x1

.field public static final TYPE_WAIT:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Landroid/content/Context;Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 2

    .line 209
    invoke-static {p0}, Lcom/termux/app/ux/UxSmartStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 210
    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 211
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxSmartStore;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 212
    return-void
.end method

.method public static copyOf(Lcom/termux/app/ux/UxSmartStore$Task;)Lcom/termux/app/ux/UxSmartStore$Task;
    .locals 0

    .line 248
    invoke-static {p0}, Lcom/termux/app/ux/UxSmartStore;->toJson(Lcom/termux/app/ux/UxSmartStore$Task;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/termux/app/ux/UxSmartStore;->fromJson(Lorg/json/JSONObject;)Lcom/termux/app/ux/UxSmartStore$Task;

    move-result-object p0

    return-object p0
.end method

.method public static find(Landroid/content/Context;J)Lcom/termux/app/ux/UxSmartStore$Task;
    .locals 4

    .line 239
    invoke-static {p0}, Lcom/termux/app/ux/UxSmartStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxSmartStore$Task;

    .line 240
    iget-wide v1, v0, Lcom/termux/app/ux/UxSmartStore$Task;->id:J

    cmp-long v3, v1, p1

    if-nez v3, :cond_0

    .line 241
    return-object v0

    .line 243
    :cond_0
    goto :goto_0

    .line 244
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static varargs firstNonEmpty([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 329
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 330
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 331
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 329
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 334
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/termux/app/ux/UxSmartStore$Task;
    .locals 11

    .line 287
    const-string v0, "timeout"

    const-string v1, "pkg"

    const-string v2, ""

    const/4 v3, 0x0

    if-nez p0, :cond_0

    .line 288
    return-object v3

    .line 291
    :cond_0
    :try_start_0
    new-instance v4, Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-direct {v4}, Lcom/termux/app/ux/UxSmartStore$Task;-><init>()V

    .line 292
    const-string v5, "id"

    const-wide/16 v6, 0x0

    invoke-virtual {p0, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/termux/app/ux/UxSmartStore$Task;->id:J

    .line 293
    const-string v5, "name"

    invoke-virtual {p0, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    .line 294
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/termux/app/ux/UxSmartStore$Task;->pkg:Ljava/lang/String;

    .line 295
    const-string v5, "fallback"

    const/4 v6, 0x1

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, v4, Lcom/termux/app/ux/UxSmartStore$Task;->fallbackCoord:Z

    .line 296
    const/16 v5, 0x1770

    invoke-virtual {p0, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, v4, Lcom/termux/app/ux/UxSmartStore$Task;->timeout:I

    .line 297
    const-string v5, "steps"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 298
    if-eqz p0, :cond_2

    .line 299
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_2

    .line 300
    invoke-virtual {p0, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 301
    if-nez v7, :cond_1

    .line 302
    goto :goto_1

    .line 304
    :cond_1
    new-instance v8, Lcom/termux/app/ux/UxSmartStore$Step;

    invoke-direct {v8}, Lcom/termux/app/ux/UxSmartStore$Step;-><init>()V

    .line 305
    const-string v9, "type"

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    .line 306
    invoke-virtual {v7, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->pkg:Ljava/lang/String;

    .line 307
    const-string v9, "win"

    invoke-virtual {v7, v9, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    .line 308
    const-string v9, "viewId"

    invoke-virtual {v7, v9, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    .line 309
    const-string v9, "text"

    invoke-virtual {v7, v9, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    .line 310
    const-string v9, "desc"

    invoke-virtual {v7, v9, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    .line 311
    const-string v9, "cls"

    invoke-virtual {v7, v9, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->cls:Ljava/lang/String;

    .line 312
    const-string v9, "x"

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    .line 313
    const-string v9, "y"

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    .line 314
    const-string v9, "x2"

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->x2:I

    .line 315
    const-string v9, "y2"

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->y2:I

    .line 316
    const-string v9, "dur"

    const/16 v10, 0x12c

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->dur:I

    .line 317
    const-string v9, "delay"

    const/16 v10, 0x190

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v8, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    .line 318
    invoke-virtual {v7, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    iput v7, v8, Lcom/termux/app/ux/UxSmartStore$Step;->timeout:I

    .line 319
    iget-object v7, v4, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 299
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 322
    :cond_2
    return-object v4

    .line 323
    :catchall_0
    move-exception p0

    .line 324
    return-object v3
.end method

.method public static load(Landroid/content/Context;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxSmartStore$Task;",
            ">;"
        }
    .end annotation

    .line 178
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 180
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxSmartStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "tasks"

    const-string v2, "[]"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 181
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 182
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p0, v2, :cond_2

    .line 183
    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 184
    if-nez v2, :cond_0

    .line 185
    goto :goto_1

    .line 187
    :cond_0
    invoke-static {v2}, Lcom/termux/app/ux/UxSmartStore;->fromJson(Lorg/json/JSONObject;)Lcom/termux/app/ux/UxSmartStore$Task;

    move-result-object v2

    .line 188
    if-eqz v2, :cond_1

    iget-object v3, v2, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 189
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    :cond_1
    :goto_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 193
    :cond_2
    goto :goto_2

    .line 192
    :catchall_0
    move-exception p0

    .line 194
    :goto_2
    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 174
    const-string v0, "uxsmart"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static remove(Landroid/content/Context;J)V
    .locals 5

    .line 228
    invoke-static {p0}, Lcom/termux/app/ux/UxSmartStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 229
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 230
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxSmartStore$Task;

    iget-wide v2, v2, Lcom/termux/app/ux/UxSmartStore$Task;->id:J

    cmp-long v4, v2, p1

    if-nez v4, :cond_0

    .line 231
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 232
    goto :goto_1

    .line 229
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 235
    :cond_1
    :goto_1
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxSmartStore;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 236
    return-void
.end method

.method public static saveAll(Landroid/content/Context;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxSmartStore$Task;",
            ">;)V"
        }
    .end annotation

    .line 199
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 200
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxSmartStore$Task;

    .line 201
    invoke-static {v1}, Lcom/termux/app/ux/UxSmartStore;->toJson(Lcom/termux/app/ux/UxSmartStore$Task;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 202
    goto :goto_0

    .line 203
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/UxSmartStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "tasks"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    goto :goto_1

    .line 204
    :catchall_0
    move-exception p0

    .line 206
    :goto_1
    return-void
.end method

.method public static toJson(Lcom/termux/app/ux/UxSmartStore$Task;)Lorg/json/JSONObject;
    .locals 8

    .line 254
    const-string v0, "timeout"

    const-string v1, "pkg"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 256
    :try_start_0
    const-string v3, "id"

    iget-wide v4, p0, Lcom/termux/app/ux/UxSmartStore$Task;->id:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 257
    const-string v3, "name"

    iget-object v4, p0, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 258
    iget-object v3, p0, Lcom/termux/app/ux/UxSmartStore$Task;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 259
    const-string v3, "fallback"

    iget-boolean v4, p0, Lcom/termux/app/ux/UxSmartStore$Task;->fallbackCoord:Z

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 260
    iget v3, p0, Lcom/termux/app/ux/UxSmartStore$Task;->timeout:I

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 261
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 262
    iget-object p0, p0, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/termux/app/ux/UxSmartStore$Step;

    .line 263
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 264
    const-string v6, "type"

    iget v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 265
    iget-object v6, v4, Lcom/termux/app/ux/UxSmartStore$Step;->pkg:Ljava/lang/String;

    invoke-virtual {v5, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 266
    const-string v6, "win"

    iget-object v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 267
    const-string v6, "viewId"

    iget-object v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 268
    const-string v6, "text"

    iget-object v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 269
    const-string v6, "desc"

    iget-object v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 270
    const-string v6, "cls"

    iget-object v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->cls:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 271
    const-string v6, "x"

    iget v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 272
    const-string v6, "y"

    iget v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 273
    const-string v6, "x2"

    iget v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->x2:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 274
    const-string v6, "y2"

    iget v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->y2:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 275
    const-string v6, "dur"

    iget v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->dur:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 276
    const-string v6, "delay"

    iget v7, v4, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 277
    iget v4, v4, Lcom/termux/app/ux/UxSmartStore$Step;->timeout:I

    invoke-virtual {v5, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 278
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 279
    goto :goto_0

    .line 280
    :cond_0
    const-string p0, "steps"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 282
    goto :goto_1

    .line 281
    :catchall_0
    move-exception p0

    .line 283
    :goto_1
    return-object v2
.end method

.method public static update(Landroid/content/Context;Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 8

    .line 215
    invoke-static {p0}, Lcom/termux/app/ux/UxSmartStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 216
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 217
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxSmartStore$Task;

    iget-wide v3, v3, Lcom/termux/app/ux/UxSmartStore$Task;->id:J

    iget-wide v5, p1, Lcom/termux/app/ux/UxSmartStore$Task;->id:J

    cmp-long v7, v3, v5

    if-nez v7, :cond_0

    .line 218
    invoke-interface {v0, v2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 219
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxSmartStore;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 220
    return-void

    .line 216
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 223
    :cond_1
    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 224
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxSmartStore;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 225
    return-void
.end method
