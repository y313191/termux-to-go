.class public final Lcom/termux/app/ux/UxRuleEngine;
.super Ljava/lang/Object;
.source "UxRuleEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxRuleEngine$Found;
    }
.end annotation


# static fields
.field private static final MAX_DEPTH:I = 0x10

.field private static final MAX_NODES:I = 0x1f4


# instance fields
.field private cfg:Lcom/termux/app/ux/UxRuleStore$Config;

.field private final handler:Landroid/os/Handler;

.field private lastEventAt:J

.field private final lastFire:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private scanPkg:Ljava/lang/String;

.field private scanQueued:Z

.field private final scanRunnable:Ljava/lang/Runnable;

.field private selfClickUntil:J

.field private final service:Landroid/accessibilityservice/AccessibilityService;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->handler:Landroid/os/Handler;

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->lastFire:Ljava/util/HashMap;

    .line 32
    new-instance v0, Lcom/termux/app/ux/UxRuleEngine$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxRuleEngine$1;-><init>(Lcom/termux/app/ux/UxRuleEngine;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->scanRunnable:Ljava/lang/Runnable;

    .line 41
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->scanPkg:Ljava/lang/String;

    .line 42
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxRuleEngine;->scanQueued:Z

    .line 43
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/termux/app/ux/UxRuleEngine;->lastEventAt:J

    .line 45
    iput-wide v0, p0, Lcom/termux/app/ux/UxRuleEngine;->selfClickUntil:J

    .line 48
    iput-object p1, p0, Lcom/termux/app/ux/UxRuleEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 49
    invoke-virtual {p0}, Lcom/termux/app/ux/UxRuleEngine;->reload()V

    .line 50
    return-void
.end method

.method static synthetic access$002(Lcom/termux/app/ux/UxRuleEngine;Z)Z
    .locals 0

    .line 24
    iput-boolean p1, p0, Lcom/termux/app/ux/UxRuleEngine;->scanQueued:Z

    return p1
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxRuleEngine;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/termux/app/ux/UxRuleEngine;->scan()V

    return-void
.end method

.method private coolingDown(Lcom/termux/app/ux/UxRuleStore$Rule;J)Z
    .locals 3

    .line 233
    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->lastFire:Ljava/util/HashMap;

    monitor-enter v0

    .line 234
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxRuleEngine;->lastFire:Ljava/util/HashMap;

    iget v2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 235
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    sub-long/2addr p2, v1

    iget p1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->cooldownMs:I

    int-to-long v1, p1

    cmp-long p1, p2, v1

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit v0

    return p1

    .line 236
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private find(Landroid/view/accessibility/AccessibilityNodeInfo;J)Lcom/termux/app/ux/UxRuleEngine$Found;
    .locals 16

    .line 188
    move-object/from16 v1, p0

    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    .line 189
    new-instance v3, Ljava/util/ArrayDeque;

    invoke-direct {v3}, Ljava/util/ArrayDeque;-><init>()V

    .line 190
    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 191
    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 192
    const/4 v0, 0x0

    .line 193
    :goto_0
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b

    const/16 v5, 0x1f4

    if-ge v0, v5, :cond_b

    .line 194
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 195
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 196
    if-nez v6, :cond_0

    .line 197
    goto :goto_0

    .line 199
    :cond_0
    add-int/lit8 v8, v0, 0x1

    .line 201
    :try_start_0
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 202
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v9, ""

    if-nez v0, :cond_1

    move-object v0, v9

    goto :goto_1

    :cond_1
    :try_start_1
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 203
    :goto_1
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v10

    if-nez v10, :cond_2

    .line 204
    move-object v10, v9

    goto :goto_2

    :cond_2
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    .line 205
    :goto_2
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_3

    .line 206
    goto :goto_3

    :cond_3
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v9

    .line 207
    :goto_3
    const/4 v11, 0x0

    :goto_4
    iget-object v12, v1, Lcom/termux/app/ux/UxRuleEngine;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-object v12, v12, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v11, v12, :cond_7

    .line 208
    iget-object v12, v1, Lcom/termux/app/ux/UxRuleEngine;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-object v12, v12, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/termux/app/ux/UxRuleStore$Rule;

    .line 209
    iget-boolean v13, v12, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    if-eqz v13, :cond_5

    iget-object v13, v1, Lcom/termux/app/ux/UxRuleEngine;->scanPkg:Ljava/lang/String;

    iget-object v14, v12, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-static {v12, v0, v10, v9}, Lcom/termux/app/ux/UxRuleEngine;->matches(Lcom/termux/app/ux/UxRuleStore$Rule;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v13, :cond_4

    .line 210
    move-wide/from16 v13, p2

    goto :goto_5

    .line 212
    :cond_4
    move-wide/from16 v13, p2

    :try_start_2
    invoke-direct {v1, v12, v13, v14}, Lcom/termux/app/ux/UxRuleEngine;->coolingDown(Lcom/termux/app/ux/UxRuleStore$Rule;J)Z

    move-result v15

    if-nez v15, :cond_6

    .line 213
    new-instance v0, Lcom/termux/app/ux/UxRuleEngine$Found;

    invoke-direct {v0, v6, v12}, Lcom/termux/app/ux/UxRuleEngine$Found;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/termux/app/ux/UxRuleStore$Rule;)V

    return-object v0

    .line 209
    :cond_5
    move-wide/from16 v13, p2

    .line 207
    :cond_6
    :goto_5
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_7
    move-wide/from16 v13, p2

    goto :goto_6

    .line 201
    :cond_8
    move-wide/from16 v13, p2

    .line 217
    :goto_6
    const/16 v0, 0x10

    if-ge v7, v0, :cond_a

    .line 218
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v9

    if-ge v0, v9, :cond_a

    if-ge v8, v5, :cond_a

    .line 219
    invoke-virtual {v6, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v9

    .line 220
    if-eqz v9, :cond_9

    .line 221
    invoke-virtual {v2, v9}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 222
    add-int/lit8 v9, v7, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 218
    :cond_9
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 226
    :catchall_0
    move-exception v0

    goto :goto_8

    .line 227
    :cond_a
    goto :goto_8

    .line 226
    :catchall_1
    move-exception v0

    move-wide/from16 v13, p2

    .line 228
    :goto_8
    move v0, v8

    goto/16 :goto_0

    .line 229
    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method private fire(Lcom/termux/app/ux/UxRuleStore$Rule;Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/termux/app/ux/UxClickService;J)V
    .locals 7

    .line 265
    iget-object v1, p0, Lcom/termux/app/ux/UxRuleEngine;->lastFire:Ljava/util/HashMap;

    monitor-enter v1

    .line 266
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->lastFire:Ljava/util/HashMap;

    iget v2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 268
    const-wide/16 v0, 0x4b0

    add-long/2addr p4, v0

    iput-wide p4, p0, Lcom/termux/app/ux/UxRuleEngine;->selfClickUntil:J

    .line 269
    nop

    .line 270
    iget v2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->x1:I

    .line 271
    iget v3, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->y1:I

    .line 272
    iget p4, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    if-nez p4, :cond_0

    .line 273
    invoke-virtual {p3, v2, v3}, Lcom/termux/app/ux/UxClickService;->tapAt(II)Z

    move-result p2

    goto :goto_1

    .line 274
    :cond_0
    iget p4, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    const/4 p5, 0x1

    if-ne p4, p5, :cond_1

    .line 275
    iget v4, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->x2:I

    iget v5, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->y2:I

    iget v6, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->durationMs:I

    move-object v1, p3

    invoke-virtual/range {v1 .. v6}, Lcom/termux/app/ux/UxClickService;->swipeAt(IIIII)Z

    move-result p2

    goto :goto_1

    .line 276
    :cond_1
    move-object v1, p3

    iget p3, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    const/4 p4, 0x2

    if-ne p3, p4, :cond_2

    .line 277
    iget p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->durationMs:I

    invoke-virtual {v1, v2, v3, p2}, Lcom/termux/app/ux/UxClickService;->longPressAt(III)Z

    move-result p2

    goto :goto_1

    .line 280
    :cond_2
    const/16 p3, 0x10

    :try_start_1
    invoke-virtual {p2, p3}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 282
    goto :goto_0

    .line 281
    :catchall_0
    move-exception v0

    const/4 p3, 0x0

    .line 283
    :goto_0
    if-nez p3, :cond_3

    .line 284
    new-instance p4, Landroid/graphics/Rect;

    invoke-direct {p4}, Landroid/graphics/Rect;-><init>()V

    .line 285
    invoke-virtual {p2, p4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 286
    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result p2

    if-lez p2, :cond_3

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result p2

    if-lez p2, :cond_3

    .line 287
    invoke-virtual {p4}, Landroid/graphics/Rect;->centerX()I

    move-result p2

    invoke-virtual {p4}, Landroid/graphics/Rect;->centerY()I

    move-result p3

    invoke-virtual {v1, p2, p3}, Lcom/termux/app/ux/UxClickService;->tapAt(II)Z

    move-result p2

    goto :goto_1

    .line 291
    :cond_3
    move p2, p3

    :goto_1
    const-string p3, "UxRule"

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "FIRE id="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget p5, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->id:I

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, " action="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget p5, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, " pkg="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget-object p5, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, " kw="

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget-object p1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->keyword:Ljava/lang/String;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, " ok="

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    return-void

    .line 267
    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method private hasRulesFor(Ljava/lang/String;)Z
    .locals 4

    .line 106
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxRuleEngine;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-object v2, v2, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 107
    iget-object v2, p0, Lcom/termux/app/ux/UxRuleEngine;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-object v2, v2, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxRuleStore$Rule;

    .line 108
    iget-boolean v3, v2, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    if-eqz v3, :cond_0

    iget-object v2, v2, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 109
    const/4 p1, 0x1

    return p1

    .line 106
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 112
    :cond_1
    return v0
.end method

.method private static hit(Ljava/lang/String;Lcom/termux/app/ux/UxRuleStore$Rule;)Z
    .locals 3

    .line 253
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 256
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 257
    iget-object v1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->keyword:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 258
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    .line 259
    return v0

    .line 261
    :cond_1
    iget-boolean p1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->exact:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    :goto_0
    return p0

    .line 254
    :cond_3
    :goto_1
    return v0
.end method

.method private static matches(Lcom/termux/app/ux/UxRuleStore$Rule;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 240
    iget v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->field:I

    if-nez v0, :cond_0

    .line 241
    invoke-static {p1, p0}, Lcom/termux/app/ux/UxRuleEngine;->hit(Ljava/lang/String;Lcom/termux/app/ux/UxRuleStore$Rule;)Z

    move-result p0

    return p0

    .line 243
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->field:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 244
    invoke-static {p2, p0}, Lcom/termux/app/ux/UxRuleEngine;->hit(Ljava/lang/String;Lcom/termux/app/ux/UxRuleStore$Rule;)Z

    move-result p0

    return p0

    .line 246
    :cond_1
    iget v0, p0, Lcom/termux/app/ux/UxRuleStore$Rule;->field:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 247
    invoke-static {p3, p0}, Lcom/termux/app/ux/UxRuleEngine;->hit(Ljava/lang/String;Lcom/termux/app/ux/UxRuleStore$Rule;)Z

    move-result p0

    return p0

    .line 249
    :cond_2
    invoke-static {p1, p0}, Lcom/termux/app/ux/UxRuleEngine;->hit(Ljava/lang/String;Lcom/termux/app/ux/UxRuleStore$Rule;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-static {p2, p0}, Lcom/termux/app/ux/UxRuleEngine;->hit(Ljava/lang/String;Lcom/termux/app/ux/UxRuleStore$Rule;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-static {p3, p0}, Lcom/termux/app/ux/UxRuleEngine;->hit(Ljava/lang/String;Lcom/termux/app/ux/UxRuleStore$Rule;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :cond_4
    :goto_0
    return v1
.end method

.method private scan()V
    .locals 10

    .line 116
    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxRuleStore$Config;->enabled:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-object v0, v0, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->scanPkg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 119
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v4

    .line 120
    if-eqz v4, :cond_d

    invoke-virtual {v4}, Lcom/termux/app/ux/UxClickService;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_5

    .line 123
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 125
    nop

    .line 126
    nop

    .line 128
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 129
    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityService;->getWindows()Ljava/util/List;

    move-result-object v0

    .line 130
    const/4 v1, 0x0

    if-eqz v0, :cond_7

    .line 131
    const/4 v2, 0x0

    move-object v2, v1

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v3, v7, :cond_8

    if-nez v1, :cond_8

    .line 132
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 133
    if-eqz v7, :cond_6

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityWindowInfo;->getType()I

    move-result v8

    const/4 v9, 0x2

    if-ne v8, v9, :cond_2

    .line 134
    goto :goto_2

    .line 136
    :cond_2
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 137
    if-nez v7, :cond_3

    .line 138
    goto :goto_2

    .line 140
    :cond_3
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v8

    .line 141
    if-eqz v8, :cond_5

    iget-object v9, p0, Lcom/termux/app/ux/UxRuleEngine;->scanPkg:Ljava/lang/String;

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_1

    .line 145
    :cond_4
    invoke-direct {p0, v7, v5, v6}, Lcom/termux/app/ux/UxRuleEngine;->find(Landroid/view/accessibility/AccessibilityNodeInfo;J)Lcom/termux/app/ux/UxRuleEngine$Found;

    move-result-object v8

    .line 146
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 147
    if-eqz v8, :cond_6

    .line 148
    iget-object v1, v8, Lcom/termux/app/ux/UxRuleEngine$Found;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 149
    iget-object v2, v8, Lcom/termux/app/ux/UxRuleEngine$Found;->rule:Lcom/termux/app/ux/UxRuleStore$Rule;

    goto :goto_2

    .line 142
    :cond_5
    :goto_1
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 143
    nop

    .line 131
    :cond_6
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 130
    :cond_7
    move-object v2, v1

    .line 153
    :cond_8
    if-nez v1, :cond_b

    .line 154
    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 155
    if-eqz v0, :cond_b

    .line 156
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v3

    .line 157
    if-eqz v3, :cond_a

    iget-object v7, p0, Lcom/termux/app/ux/UxRuleEngine;->scanPkg:Ljava/lang/String;

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 158
    invoke-direct {p0, v0, v5, v6}, Lcom/termux/app/ux/UxRuleEngine;->find(Landroid/view/accessibility/AccessibilityNodeInfo;J)Lcom/termux/app/ux/UxRuleEngine$Found;

    move-result-object v3

    .line 159
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 160
    if-eqz v3, :cond_9

    .line 161
    iget-object v0, v3, Lcom/termux/app/ux/UxRuleEngine$Found;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 162
    iget-object v1, v3, Lcom/termux/app/ux/UxRuleEngine$Found;->rule:Lcom/termux/app/ux/UxRuleStore$Rule;

    move-object v2, v1

    move-object v1, v0

    .line 164
    :cond_9
    move-object v3, v1

    goto :goto_3

    .line 165
    :cond_a
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 169
    :cond_b
    move-object v3, v1

    :goto_3
    if-eqz v3, :cond_c

    if-eqz v2, :cond_c

    .line 170
    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/termux/app/ux/UxRuleEngine;->fire(Lcom/termux/app/ux/UxRuleStore$Rule;Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/termux/app/ux/UxClickService;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    :cond_c
    goto :goto_4

    .line 172
    :catchall_0
    move-exception v0

    .line 173
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "scan error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UxRule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    :goto_4
    return-void

    .line 121
    :cond_d
    :goto_5
    return-void

    .line 117
    :cond_e
    :goto_6
    return-void
.end method


# virtual methods
.method public onEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 7

    .line 67
    if-eqz p1, :cond_8

    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxRuleStore$Config;->enabled:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-object v0, v0, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 70
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v0

    .line 71
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 72
    return-void

    .line 74
    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    .line 75
    const/16 v1, 0x20

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2

    const/16 v1, 0x800

    if-eq v0, v1, :cond_2

    if-eq v0, v2, :cond_2

    .line 78
    return-void

    .line 80
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 81
    if-ne v0, v2, :cond_3

    iget-wide v0, p0, Lcom/termux/app/ux/UxRuleEngine;->selfClickUntil:J

    cmp-long v5, v3, v0

    if-gez v5, :cond_3

    .line 82
    return-void

    .line 84
    :cond_3
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p1

    .line 85
    if-nez p1, :cond_4

    .line 86
    return-void

    .line 88
    :cond_4
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 89
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRuleEngine;->hasRulesFor(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 90
    return-void

    .line 92
    :cond_5
    iput-object p1, p0, Lcom/termux/app/ux/UxRuleEngine;->scanPkg:Ljava/lang/String;

    .line 95
    iget-wide v0, p0, Lcom/termux/app/ux/UxRuleEngine;->lastEventAt:J

    sub-long v0, v3, v0

    const-wide/16 v5, 0x78

    cmp-long p1, v0, v5

    if-gez p1, :cond_6

    iget-boolean p1, p0, Lcom/termux/app/ux/UxRuleEngine;->scanQueued:Z

    if-eqz p1, :cond_6

    .line 96
    return-void

    .line 98
    :cond_6
    iput-wide v3, p0, Lcom/termux/app/ux/UxRuleEngine;->lastEventAt:J

    .line 99
    iget-boolean p1, p0, Lcom/termux/app/ux/UxRuleEngine;->scanQueued:Z

    if-nez p1, :cond_7

    .line 100
    iput-boolean v2, p0, Lcom/termux/app/ux/UxRuleEngine;->scanQueued:Z

    .line 101
    iget-object p1, p0, Lcom/termux/app/ux/UxRuleEngine;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->scanRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x50

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 103
    :cond_7
    return-void

    .line 68
    :cond_8
    :goto_0
    return-void
.end method

.method public reload()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/termux/app/ux/UxRuleStore;->load(Landroid/content/Context;)Lcom/termux/app/ux/UxRuleStore$Config;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    .line 54
    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->lastFire:Ljava/util/HashMap;

    monitor-enter v0

    .line 55
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxRuleEngine;->lastFire:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 56
    monitor-exit v0

    .line 57
    return-void

    .line 56
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public shutdown()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxRuleEngine;->scanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxRuleEngine;->scanQueued:Z

    .line 62
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxRuleEngine;->scanPkg:Ljava/lang/String;

    .line 63
    return-void
.end method
