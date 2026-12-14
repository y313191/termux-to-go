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

    .line 234
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 235
    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 236
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxClickStore;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 237
    return-void
.end method

.method public static copyOf(Lcom/termux/app/ux/UxClickStore$Script;)Lcom/termux/app/ux/UxClickStore$Script;
    .locals 0

    .line 424
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->toJsonObject(Lcom/termux/app/ux/UxClickStore$Script;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->fromJson(Lorg/json/JSONObject;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object p0

    return-object p0
.end method

.method public static find(Landroid/content/Context;J)Lcom/termux/app/ux/UxClickStore$Script;
    .locals 3

    .line 263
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

    .line 264
    iget-wide v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    cmp-long v1, v1, p1

    if-nez v1, :cond_0

    .line 265
    return-object v0

    .line 267
    :cond_0
    goto :goto_0

    .line 268
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/termux/app/ux/UxClickStore$Script;
    .locals 14

    .line 371
    if-nez p0, :cond_0

    .line 372
    const/4 p0, 0x0

    return-object p0

    .line 374
    :cond_0
    new-instance v0, Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {v0}, Lcom/termux/app/ux/UxClickStore$Script;-><init>()V

    .line 375
    const-string v1, "id"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    .line 376
    const-string v1, "name"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    .line 377
    const-string v1, "w"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->w:I

    .line 378
    const-string v1, "h"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/termux/app/ux/UxClickStore$Script;->h:I

    .line 379
    const-string v1, "points"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 380
    if-eqz p0, :cond_9

    .line 381
    move v1, v2

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_9

    .line 382
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 383
    if-nez v3, :cond_1

    .line 384
    goto/16 :goto_6

    .line 386
    :cond_1
    new-instance v4, Lcom/termux/app/ux/UxClickStore$Point;

    const-string v5, "x"

    invoke-virtual {v3, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v6, "y"

    invoke-virtual {v3, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const-string v7, "d"

    const/16 v8, 0x12c

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 387
    const-string v9, "t"

    invoke-virtual {v3, v9, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    const-string v10, "ex"

    invoke-virtual {v3, v10, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    const-string v11, "ey"

    invoke-virtual {v3, v11, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    .line 388
    const-string v12, "dur"

    invoke-virtual {v3, v12, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    move v13, v11

    move v11, v8

    move v8, v9

    move v9, v10

    move v10, v13

    invoke-direct/range {v4 .. v11}, Lcom/termux/app/ux/UxClickStore$Point;-><init>(IIIIIII)V

    .line 389
    const-string v5, "trail"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 390
    const/4 v6, 0x4

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lt v7, v6, :cond_3

    .line 391
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    new-array v8, v7, [I

    .line 392
    move v9, v2

    :goto_1
    if-ge v9, v7, :cond_2

    .line 393
    invoke-virtual {v5, v9, v2}, Lorg/json/JSONArray;->optInt(II)I

    move-result v10

    aput v10, v8, v9

    .line 392
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 395
    :cond_2
    iput-object v8, v4, Lcom/termux/app/ux/UxClickStore$Point;->trail:[I

    .line 397
    :cond_3
    const-string v5, "mt"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 398
    if-eqz v3, :cond_8

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v7, 0x2

    if-lt v5, v7, :cond_8

    .line 399
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    new-array v5, v5, [[I

    .line 400
    nop

    .line 401
    move v7, v2

    :goto_2
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_7

    .line 402
    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v8

    .line 403
    if-eqz v8, :cond_6

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v9, v6, :cond_4

    goto :goto_4

    .line 407
    :cond_4
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    new-array v10, v9, [I

    .line 408
    move v11, v2

    :goto_3
    if-ge v11, v9, :cond_5

    .line 409
    invoke-virtual {v8, v11, v2}, Lorg/json/JSONArray;->optInt(II)I

    move-result v12

    aput v12, v10, v11

    .line 408
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 411
    :cond_5
    aput-object v10, v5, v7

    .line 401
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 404
    :cond_6
    :goto_4
    nop

    .line 405
    move v3, v2

    goto :goto_5

    .line 401
    :cond_7
    const/4 v3, 0x1

    .line 413
    :goto_5
    if-eqz v3, :cond_8

    .line 414
    iput-object v5, v4, Lcom/termux/app/ux/UxClickStore$Point;->multiTrail:[[I

    .line 417
    :cond_8
    iget-object v3, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 381
    :goto_6
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 420
    :cond_9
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

    .line 184
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 187
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "scripts"

    const-string v2, "[]"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 190
    nop

    .line 192
    :try_start_1
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 193
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p0, v2, :cond_3

    .line 194
    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v2

    .line 195
    nop

    .line 196
    instance-of v3, v2, Lorg/json/JSONObject;

    if-eqz v3, :cond_0

    .line 197
    check-cast v2, Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/termux/app/ux/UxClickStore;->fromJson(Lorg/json/JSONObject;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object v2

    goto :goto_1

    .line 198
    :cond_0
    instance-of v3, v2, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v3, :cond_1

    .line 202
    :try_start_2
    new-instance v3, Lorg/json/JSONObject;

    check-cast v2, Ljava/lang/String;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/termux/app/ux/UxClickStore;->fromJson(Lorg/json/JSONObject;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 204
    goto :goto_1

    .line 203
    :catchall_0
    move-exception v2

    .line 206
    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_2

    :try_start_3
    iget-object v3, v2, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 207
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 193
    :cond_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 211
    :cond_3
    goto :goto_2

    .line 210
    :catchall_1
    move-exception p0

    .line 212
    :goto_2
    return-object v0

    .line 188
    :catchall_2
    move-exception p0

    .line 189
    return-object v0
.end method

.method public static loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;
    .locals 6

    .line 273
    new-instance v0, Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-direct {v0}, Lcom/termux/app/ux/UxClickStore$Settings;-><init>()V

    .line 275
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "settings"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 276
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 279
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 280
    const-string p0, "intervalMs"

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, p0, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    .line 281
    const-string p0, "unitIsMs"

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    .line 282
    const-string p0, "singleLoopForever"

    const/4 v3, 0x1

    invoke-virtual {v1, p0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    .line 283
    const-string p0, "singleLoopCount"

    const/16 v4, 0xa

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    .line 284
    const-string p0, "loopForever"

    invoke-virtual {v1, p0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    .line 285
    const-string p0, "loopCount"

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    .line 286
    const-string p0, "selectedConfigId"

    const-wide/16 v4, 0x0

    invoke-virtual {v1, p0, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    .line 287
    const-string p0, "markerX"

    const/4 v4, -0x1

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    .line 288
    const-string p0, "markerY"

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 289
    const-string p0, "showMarker"

    invoke-virtual {v1, p0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->showMarker:Z

    .line 290
    const-string p0, "menuX"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->menuX:I

    .line 291
    const-string p0, "menuY"

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->menuY:I

    .line 292
    const-string p0, "mode"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 294
    goto :goto_1

    .line 277
    :cond_1
    :goto_0
    return-object v0

    .line 293
    :catchall_0
    move-exception p0

    .line 295
    :goto_1
    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 180
    const-string v0, "uxclick"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static remove(Landroid/content/Context;J)V
    .locals 4

    .line 240
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 241
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 242
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxClickStore$Script;

    iget-wide v2, v2, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    cmp-long v2, v2, p1

    if-nez v2, :cond_0

    .line 243
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 244
    goto :goto_1

    .line 241
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 247
    :cond_1
    :goto_1
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxClickStore;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 248
    return-void
.end method

.method public static rename(Landroid/content/Context;JLjava/lang/String;)V
    .locals 5

    .line 251
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 252
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxClickStore$Script;

    .line 253
    iget-wide v3, v2, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    cmp-long v3, v3, p1

    if-nez v3, :cond_0

    .line 254
    iput-object p3, v2, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    .line 255
    goto :goto_1

    .line 257
    :cond_0
    goto :goto_0

    .line 258
    :cond_1
    :goto_1
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxClickStore;->saveAll(Landroid/content/Context;Ljava/util/List;)V

    .line 259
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

    .line 216
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 218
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

    .line 223
    new-instance v2, Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickStore;->toJson(Lcom/termux/app/ux/UxClickStore$Script;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 224
    goto :goto_0

    .line 228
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

    .line 230
    goto :goto_1

    .line 229
    :catchall_0
    move-exception p0

    .line 231
    :goto_1
    return-void
.end method

.method public static saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V
    .locals 4

    .line 301
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 302
    const-string v1, "intervalMs"

    iget-wide v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 303
    const-string v1, "unitIsMs"

    iget-boolean v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 304
    const-string v1, "singleLoopForever"

    iget-boolean v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 305
    const-string v1, "singleLoopCount"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 306
    const-string v1, "loopForever"

    iget-boolean v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 307
    const-string v1, "loopCount"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 308
    const-string v1, "selectedConfigId"

    iget-wide v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 309
    const-string v1, "markerX"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 310
    const-string v1, "markerY"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 311
    const-string v1, "showMarker"

    iget-boolean v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->showMarker:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 312
    const-string v1, "menuX"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->menuX:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 313
    const-string v1, "menuY"

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->menuY:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 314
    const-string v1, "mode"

    iget p1, p1, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 315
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

    .line 317
    goto :goto_0

    .line 316
    :catchall_0
    move-exception p0

    .line 318
    :goto_0
    return-void
.end method

.method public static toJson(Lcom/termux/app/ux/UxClickStore$Script;)Ljava/lang/String;
    .locals 13

    .line 322
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 323
    const-string v1, "id"

    iget-wide v2, p0, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 324
    const-string v1, "name"

    iget-object v2, p0, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 325
    const-string v1, "w"

    iget v2, p0, Lcom/termux/app/ux/UxClickStore$Script;->w:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 326
    const-string v1, "h"

    iget v2, p0, Lcom/termux/app/ux/UxClickStore$Script;->h:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 327
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 328
    iget-object p0, p0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxClickStore$Point;

    .line 329
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 330
    const-string v4, "x"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->x:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 331
    const-string v4, "y"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->y:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 332
    const-string v4, "d"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->d:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 333
    iget v4, v2, Lcom/termux/app/ux/UxClickStore$Point;->type:I

    if-eqz v4, :cond_0

    .line 336
    const-string v4, "t"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->type:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 337
    const-string v4, "ex"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->ex:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 338
    const-string v4, "ey"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->ey:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 339
    const-string v4, "dur"

    iget v5, v2, Lcom/termux/app/ux/UxClickStore$Point;->dur:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 343
    :cond_0
    invoke-virtual {v2}, Lcom/termux/app/ux/UxClickStore$Point;->hasTrail()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    .line 344
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 345
    iget-object v6, v2, Lcom/termux/app/ux/UxClickStore$Point;->trail:[I

    array-length v7, v6

    move v8, v5

    :goto_1
    if-ge v8, v7, :cond_1

    aget v9, v6, v8

    .line 346
    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 345
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 348
    :cond_1
    const-string v6, "trail"

    invoke-virtual {v3, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 350
    :cond_2
    invoke-virtual {v2}, Lcom/termux/app/ux/UxClickStore$Point;->hasMultiTrail()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 351
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 352
    iget-object v2, v2, Lcom/termux/app/ux/UxClickStore$Point;->multiTrail:[[I

    array-length v6, v2

    move v7, v5

    :goto_2
    if-ge v7, v6, :cond_4

    aget-object v8, v2, v7

    .line 353
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    .line 354
    array-length v10, v8

    move v11, v5

    :goto_3
    if-ge v11, v10, :cond_3

    aget v12, v8, v11

    .line 355
    invoke-virtual {v9, v12}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 354
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 357
    :cond_3
    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 352
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 359
    :cond_4
    const-string v2, "mt"

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 361
    :cond_5
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 362
    goto/16 :goto_0

    .line 363
    :cond_6
    const-string p0, "points"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 364
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 365
    :catchall_0
    move-exception p0

    .line 366
    const-string p0, "{}"

    return-object p0
.end method

.method private static toJsonObject(Lcom/termux/app/ux/UxClickStore$Script;)Lorg/json/JSONObject;
    .locals 1

    .line 429
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->toJson(Lcom/termux/app/ux/UxClickStore$Script;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 430
    :catchall_0
    move-exception p0

    .line 431
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method
