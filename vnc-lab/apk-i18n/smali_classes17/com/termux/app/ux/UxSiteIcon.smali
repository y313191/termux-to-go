.class public final Lcom/termux/app/ux/UxSiteIcon;
.super Ljava/lang/Object;
.source "UxSiteIcon.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxSiteIcon$Callback;
    }
.end annotation


# static fields
.field private static final ATTR:Ljava/util/regex/Pattern;

.field private static final FAILED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final ICON_MAX_PX:I = 0x60

.field private static final LINK_TAG:Ljava/util/regex/Pattern;

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_HTML:I = 0x18000

.field private static final MAX_ICON:I = 0x80000

.field private static final MEM:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final PENDING:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxSiteIcon$Callback;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final POOL:Ljava/util/concurrent/ExecutorService;

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 10; Mobile) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 56
    const-string v0, "<link\\b[^>]*>"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxSiteIcon;->LINK_TAG:Ljava/util/regex/Pattern;

    .line 57
    const-string v0, "([a-zA-Z:-]+)\\s*=\\s*(?:\"([^\"]*)\"|\'([^\']*)\'|([^\\s>]+))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxSiteIcon;->ATTR:Ljava/util/regex/Pattern;

    .line 60
    new-instance v0, Landroid/util/LruCache;

    const/16 v2, 0x30

    invoke-direct {v0, v2}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcom/termux/app/ux/UxSiteIcon;->MEM:Landroid/util/LruCache;

    .line 61
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxSiteIcon;->FAILED:Ljava/util/Set;

    .line 62
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxSiteIcon;->PENDING:Ljava/util/Map;

    .line 63
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxSiteIcon;->LOCK:Ljava/lang/Object;

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/termux/app/ux/UxSiteIcon;->MAIN:Landroid/os/Handler;

    .line 65
    new-instance v0, Lcom/termux/app/ux/UxSiteIcon$1;

    invoke-direct {v0}, Lcom/termux/app/ux/UxSiteIcon$1;-><init>()V

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxSiteIcon;->POOL:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 44
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxSiteIcon;->fetch(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Landroid/util/LruCache;
    .locals 1

    .line 44
    sget-object v0, Lcom/termux/app/ux/UxSiteIcon;->MEM:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$200()Ljava/util/Set;
    .locals 1

    .line 44
    sget-object v0, Lcom/termux/app/ux/UxSiteIcon;->FAILED:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$300()Ljava/lang/Object;
    .locals 1

    .line 44
    sget-object v0, Lcom/termux/app/ux/UxSiteIcon;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$400()Ljava/util/Map;
    .locals 1

    .line 44
    sget-object v0, Lcom/termux/app/ux/UxSiteIcon;->PENDING:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxSiteIcon$Callback;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 44
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxSiteIcon;->post(Lcom/termux/app/ux/UxSiteIcon$Callback;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private static add(Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 284
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 285
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 287
    :cond_0
    return-void
.end method

.method private static collectIconLinks(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 215
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 216
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 217
    sget-object v2, Lcom/termux/app/ux/UxSiteIcon;->LINK_TAG:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 218
    const/4 v2, 0x0

    move v3, v2

    .line 219
    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_11

    add-int/lit8 v4, v3, 0x1

    const/16 v5, 0xc8

    if-ge v3, v5, :cond_11

    .line 220
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v3

    .line 221
    sget-object v5, Lcom/termux/app/ux/UxSiteIcon;->ATTR:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 222
    nop

    .line 223
    nop

    .line 224
    const-string v5, ""

    move-object v6, v5

    move-object v7, v6

    .line 225
    :goto_1
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_6

    .line 226
    invoke-virtual {v3, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 227
    const/4 v9, 0x2

    invoke-virtual {v3, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_0

    invoke-virtual {v3, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    goto :goto_3

    .line 228
    :cond_0
    const/4 v9, 0x3

    invoke-virtual {v3, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_1

    goto :goto_2

    :cond_1
    const/4 v9, 0x4

    :goto_2
    invoke-virtual {v3, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    .line 229
    :goto_3
    if-nez v9, :cond_2

    .line 230
    goto :goto_1

    .line 232
    :cond_2
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    const-string v10, "&amp;"

    const-string v11, "&"

    invoke-virtual {v9, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    .line 233
    const-string v10, "rel"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 234
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    goto :goto_4

    .line 235
    :cond_3
    const-string v10, "href"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 236
    move-object v5, v9

    goto :goto_4

    .line 237
    :cond_4
    const-string v10, "type"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 238
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 240
    :cond_5
    :goto_4
    goto :goto_1

    .line 241
    :cond_6
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_10

    const-string v3, "icon"

    invoke-virtual {v6, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 242
    goto/16 :goto_8

    .line 244
    :cond_7
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 245
    const-string v6, "data:"

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_10

    const-string v6, "javascript:"

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 246
    goto/16 :goto_8

    .line 248
    :cond_8
    const-string v6, "svg"

    invoke-virtual {v7, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_10

    const-string v6, ".svg"

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_10

    const-string v6, ".svg?"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 249
    goto :goto_8

    .line 253
    :cond_9
    :try_start_0
    new-instance v6, Ljava/net/URL;

    new-instance v8, Ljava/net/URL;

    invoke-direct {v8, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v6, v8, v5}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 256
    nop

    .line 257
    const-string v6, "http"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_a

    .line 258
    goto :goto_8

    .line 260
    :cond_a
    const-string v6, ".ico"

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, ".ico?"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 261
    const-string v3, "x-icon"

    invoke-virtual {v7, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    const-string v3, "vnd.microsoft.icon"

    invoke-virtual {v7, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_b

    goto :goto_5

    :cond_b
    move v9, v2

    goto :goto_6

    :cond_c
    :goto_5
    nop

    .line 262
    :goto_6
    if-eqz v9, :cond_d

    .line 263
    invoke-interface {v1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 264
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 267
    :cond_d
    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 268
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 271
    :cond_e
    :goto_7
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    add-int/2addr v3, v5

    const/4 v5, 0x6

    if-lt v3, v5, :cond_f

    .line 272
    goto :goto_9

    .line 274
    :cond_f
    goto :goto_8

    .line 254
    :catchall_0
    move-exception v3

    .line 255
    nop

    .line 219
    :cond_10
    :goto_8
    move v3, v4

    goto/16 :goto_0

    .line 275
    :cond_11
    :goto_9
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_12

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 276
    invoke-static {p2, p1}, Lcom/termux/app/ux/UxSiteIcon;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 277
    goto :goto_a

    .line 278
    :cond_12
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_13

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 279
    invoke-static {p2, p1}, Lcom/termux/app/ux/UxSiteIcon;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 280
    goto :goto_b

    .line 281
    :cond_13
    return-void
.end method

.method private static decode([B)Landroid/graphics/Bitmap;
    .locals 4

    .line 353
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    array-length v1, p0

    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    goto :goto_3

    .line 356
    :cond_0
    const/4 v1, 0x0

    aget-byte v2, p0, v1

    if-nez v2, :cond_1

    const/4 v2, 0x1

    aget-byte v3, p0, v2

    if-nez v3, :cond_1

    const/4 v3, 0x2

    aget-byte v3, p0, v3

    if-ne v3, v2, :cond_1

    const/4 v3, 0x3

    aget-byte v3, p0, v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    move v2, v1

    .line 357
    :goto_0
    nop

    .line 358
    if-nez v2, :cond_2

    .line 360
    :try_start_0
    array-length v3, p0

    invoke-static {p0, v1, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 362
    goto :goto_1

    .line 361
    :catchall_0
    move-exception v1

    .line 364
    :cond_2
    :goto_1
    if-nez v0, :cond_3

    if-eqz v2, :cond_3

    .line 366
    :try_start_1
    invoke-static {p0}, Lcom/termux/app/ux/UxSiteIcon;->decodeIco([B)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 368
    goto :goto_2

    .line 367
    :catchall_1
    move-exception p0

    .line 370
    :cond_3
    :goto_2
    return-object v0

    .line 354
    :cond_4
    :goto_3
    return-object v0
.end method

.method private static decodeIco([B)Landroid/graphics/Bitmap;
    .locals 27

    .line 375
    move-object/from16 v0, p0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x6

    if-lt v1, v3, :cond_1c

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSiteIcon;->u16([BI)I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_0

    move-object/from16 v17, v2

    goto/16 :goto_b

    .line 378
    :cond_0
    const/4 v4, 0x4

    invoke-static {v0, v4}, Lcom/termux/app/ux/UxSiteIcon;->u16([BI)I

    move-result v6

    .line 379
    if-gtz v6, :cond_1

    .line 380
    return-object v2

    .line 382
    :cond_1
    nop

    .line 383
    nop

    .line 384
    nop

    .line 385
    const/4 v8, -0x1

    const-wide/16 v9, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    if-ge v11, v6, :cond_8

    .line 386
    mul-int/lit8 v13, v11, 0x10

    add-int/2addr v13, v3

    .line 387
    add-int/lit8 v14, v13, 0x10

    array-length v15, v0

    if-le v14, v15, :cond_2

    .line 388
    move/from16 v16, v1

    move-object/from16 v17, v2

    move/from16 v18, v4

    goto/16 :goto_2

    .line 390
    :cond_2
    aget-byte v14, v0, v13

    and-int/lit16 v14, v14, 0xff

    .line 391
    add-int/lit8 v15, v13, 0x1

    aget-byte v15, v0, v15

    and-int/lit16 v15, v15, 0xff

    .line 392
    const/16 v16, 0x100

    if-nez v14, :cond_3

    .line 393
    move/from16 v14, v16

    .line 395
    :cond_3
    if-nez v15, :cond_4

    .line 396
    move/from16 v15, v16

    .line 398
    :cond_4
    move/from16 v16, v1

    add-int/lit8 v1, v13, 0x6

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSiteIcon;->u16([BI)I

    move-result v1

    .line 399
    move-object/from16 v17, v2

    add-int/lit8 v2, v13, 0x8

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxSiteIcon;->u32([BI)I

    move-result v2

    .line 400
    add-int/lit8 v13, v13, 0xc

    invoke-static {v0, v13}, Lcom/termux/app/ux/UxSiteIcon;->u32([BI)I

    move-result v13

    .line 401
    if-lez v2, :cond_6

    if-ltz v13, :cond_6

    add-int v3, v13, v2

    move/from16 v18, v4

    array-length v4, v0

    if-le v3, v4, :cond_5

    .line 402
    move/from16 v19, v6

    goto :goto_1

    .line 405
    :cond_5
    int-to-long v3, v1

    const-wide/32 v19, 0x186a0

    mul-long v3, v3, v19

    mul-int/2addr v15, v14

    move/from16 v19, v6

    int-to-long v5, v15

    add-long/2addr v3, v5

    add-int/lit8 v14, v14, -0x30

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v5

    int-to-long v5, v5

    const-wide/16 v14, 0x64

    mul-long/2addr v5, v14

    sub-long/2addr v3, v5

    .line 406
    cmp-long v5, v3, v9

    if-lez v5, :cond_7

    .line 407
    nop

    .line 408
    nop

    .line 409
    move v12, v2

    move-wide v9, v3

    move v8, v13

    goto :goto_1

    .line 401
    :cond_6
    move/from16 v18, v4

    move/from16 v19, v6

    .line 385
    :cond_7
    :goto_1
    add-int/lit8 v11, v11, 0x1

    move/from16 v1, v16

    move-object/from16 v2, v17

    move/from16 v4, v18

    move/from16 v6, v19

    const/4 v3, 0x6

    const/4 v5, 0x1

    goto :goto_0

    :cond_8
    move/from16 v16, v1

    move-object/from16 v17, v2

    move/from16 v18, v4

    .line 412
    :goto_2
    if-gez v8, :cond_9

    .line 413
    return-object v17

    .line 415
    :cond_9
    array-length v2, v0

    add-int v3, v8, v12

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 417
    const/16 v3, 0x8

    if-lt v12, v3, :cond_a

    aget-byte v4, v0, v8

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x89

    if-ne v4, v5, :cond_a

    add-int/lit8 v4, v8, 0x1

    aget-byte v4, v0, v4

    const/16 v5, 0x50

    if-ne v4, v5, :cond_a

    add-int/lit8 v4, v8, 0x2

    aget-byte v4, v0, v4

    const/16 v5, 0x4e

    if-ne v4, v5, :cond_a

    add-int/lit8 v4, v8, 0x3

    aget-byte v4, v0, v4

    const/16 v5, 0x47

    if-ne v4, v5, :cond_a

    .line 420
    :try_start_0
    invoke-static {v0, v8, v12}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 421
    :catchall_0
    move-exception v0

    .line 422
    return-object v17

    .line 426
    :cond_a
    nop

    .line 427
    add-int/lit8 v4, v8, 0x28

    if-le v4, v2, :cond_b

    .line 428
    return-object v17

    .line 430
    :cond_b
    invoke-static {v0, v8}, Lcom/termux/app/ux/UxSiteIcon;->u32([BI)I

    move-result v4

    .line 431
    const/16 v5, 0x28

    if-ge v4, v5, :cond_c

    .line 432
    return-object v17

    .line 434
    :cond_c
    add-int/lit8 v5, v8, 0x4

    invoke-static {v0, v5}, Lcom/termux/app/ux/UxSiteIcon;->u32([BI)I

    move-result v5

    .line 435
    add-int/lit8 v6, v8, 0x8

    invoke-static {v0, v6}, Lcom/termux/app/ux/UxSiteIcon;->u32([BI)I

    move-result v6

    .line 436
    add-int/lit8 v9, v8, 0xe

    invoke-static {v0, v9}, Lcom/termux/app/ux/UxSiteIcon;->u16([BI)I

    move-result v9

    .line 437
    add-int/lit8 v10, v8, 0x10

    invoke-static {v0, v10}, Lcom/termux/app/ux/UxSiteIcon;->u32([BI)I

    move-result v10

    .line 438
    if-lez v5, :cond_1b

    const/16 v11, 0x200

    if-le v5, v11, :cond_d

    goto/16 :goto_a

    .line 441
    :cond_d
    div-int/lit8 v6, v6, 0x2

    .line 442
    if-lez v6, :cond_1a

    if-le v6, v11, :cond_e

    goto/16 :goto_9

    .line 445
    :cond_e
    const/4 v11, 0x3

    if-eqz v10, :cond_f

    if-eq v10, v11, :cond_f

    .line 446
    return-object v17

    .line 448
    :cond_f
    add-int/2addr v8, v4

    .line 449
    mul-int v4, v5, v6

    new-array v10, v4, [I

    .line 450
    const/16 v12, 0x20

    const/high16 v13, -0x1000000

    if-ne v9, v12, :cond_15

    .line 451
    mul-int/lit8 v9, v5, 0x4

    .line 452
    mul-int v12, v9, v6

    add-int/2addr v12, v8

    if-le v12, v2, :cond_10

    .line 453
    return-object v17

    .line 455
    :cond_10
    nop

    .line 456
    const/4 v2, 0x0

    const/4 v12, 0x0

    :goto_3
    if-ge v2, v6, :cond_13

    .line 457
    add-int/lit8 v14, v6, -0x1

    sub-int/2addr v14, v2

    mul-int/2addr v14, v9

    add-int/2addr v14, v8

    .line 458
    const/4 v15, 0x0

    :goto_4
    if-ge v15, v5, :cond_12

    .line 459
    mul-int/lit8 v16, v15, 0x4

    add-int v16, v14, v16

    aget-byte v1, v0, v16

    and-int/lit16 v1, v1, 0xff

    .line 460
    add-int/lit8 v17, v16, 0x1

    move/from16 v19, v3

    aget-byte v3, v0, v17

    and-int/lit16 v3, v3, 0xff

    .line 461
    add-int/lit8 v17, v16, 0x2

    aget-byte v7, v0, v17

    and-int/lit16 v7, v7, 0xff

    .line 462
    add-int/lit8 v16, v16, 0x3

    move/from16 v21, v11

    aget-byte v11, v0, v16

    and-int/lit16 v11, v11, 0xff

    .line 463
    if-eqz v11, :cond_11

    .line 464
    const/4 v12, 0x1

    .line 466
    :cond_11
    mul-int v16, v2, v5

    add-int v16, v16, v15

    shl-int/lit8 v11, v11, 0x18

    shl-int/lit8 v7, v7, 0x10

    or-int/2addr v7, v11

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v3, v7

    or-int/2addr v1, v3

    aput v1, v10, v16

    .line 458
    add-int/lit8 v15, v15, 0x1

    move/from16 v3, v19

    move/from16 v11, v21

    goto :goto_4

    .line 456
    :cond_12
    move/from16 v19, v3

    move/from16 v21, v11

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 469
    :cond_13
    if-nez v12, :cond_14

    .line 470
    const/4 v7, 0x0

    :goto_5
    if-ge v7, v4, :cond_14

    .line 471
    aget v0, v10, v7

    or-int/2addr v0, v13

    aput v0, v10, v7

    .line 470
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 474
    :cond_14
    goto :goto_8

    :cond_15
    move/from16 v19, v3

    move/from16 v21, v11

    const/16 v1, 0x18

    if-ne v9, v1, :cond_19

    .line 475
    mul-int/lit8 v1, v5, 0x3

    add-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x4

    mul-int/lit8 v1, v1, 0x4

    .line 476
    mul-int v3, v1, v6

    add-int/2addr v3, v8

    if-le v3, v2, :cond_16

    .line 477
    return-object v17

    .line 479
    :cond_16
    const/4 v2, 0x0

    :goto_6
    if-ge v2, v6, :cond_18

    .line 480
    add-int/lit8 v3, v6, -0x1

    sub-int/2addr v3, v2

    mul-int/2addr v3, v1

    add-int/2addr v3, v8

    .line 481
    const/4 v4, 0x0

    :goto_7
    if-ge v4, v5, :cond_17

    .line 482
    mul-int/lit8 v7, v4, 0x3

    add-int/2addr v7, v3

    aget-byte v9, v0, v7

    and-int/lit16 v9, v9, 0xff

    .line 483
    add-int/lit8 v11, v7, 0x1

    aget-byte v11, v0, v11

    and-int/lit16 v11, v11, 0xff

    .line 484
    add-int/lit8 v7, v7, 0x2

    aget-byte v7, v0, v7

    and-int/lit16 v7, v7, 0xff

    .line 485
    mul-int v12, v2, v5

    add-int/2addr v12, v4

    shl-int/lit8 v7, v7, 0x10

    or-int/2addr v7, v13

    shl-int/lit8 v11, v11, 0x8

    or-int/2addr v7, v11

    or-int/2addr v7, v9

    aput v7, v10, v12

    .line 481
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 479
    :cond_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 488
    :cond_18
    nop

    .line 491
    :goto_8
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v19

    .line 492
    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v21, 0x0

    move/from16 v25, v5

    move/from16 v22, v5

    move/from16 v26, v6

    move-object/from16 v20, v10

    invoke-virtual/range {v19 .. v26}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 493
    return-object v19

    .line 489
    :cond_19
    return-object v17

    .line 443
    :cond_1a
    :goto_9
    return-object v17

    .line 439
    :cond_1b
    :goto_a
    return-object v17

    .line 375
    :cond_1c
    move-object/from16 v17, v2

    .line 376
    :goto_b
    return-object v17
.end method

.method private static diskName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 537
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[^a-zA-Z0-9._-]"

    const-string v2, "_"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".png"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static download(Ljava/lang/String;I)[B
    .locals 7

    .line 291
    nop

    .line 292
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x5

    const/4 v3, 0x0

    if-ge v1, v2, :cond_d

    .line 293
    nop

    .line 295
    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 296
    invoke-virtual {v2}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p0

    .line 297
    const-string v4, "http"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "https"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 298
    nop

    .line 341
    nop

    .line 298
    return-object v3

    .line 300
    :cond_0
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    .line 301
    :try_start_1
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 302
    const/16 v4, 0xfa0

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 303
    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 304
    const-string v4, "User-Agent"

    const-string v5, "Mozilla/5.0 (Linux; Android 10; Mobile) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36"

    invoke-virtual {p0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    const-string v4, "Accept"

    const-string v5, "*/*"

    invoke-virtual {p0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 306
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    .line 307
    const/16 v5, 0x12c

    if-lt v4, v5, :cond_5

    const/16 v5, 0x190

    if-ge v4, v5, :cond_5

    .line 308
    const-string v4, "Location"

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 309
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_3

    .line 312
    :cond_1
    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, v2, v4}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    .line 341
    if-eqz p0, :cond_2

    .line 343
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 345
    :goto_1
    goto :goto_2

    .line 344
    :catchall_0
    move-exception p0

    goto :goto_1

    .line 292
    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x1

    move-object p0, v2

    goto :goto_0

    .line 310
    :cond_3
    :goto_3
    nop

    .line 341
    if-eqz p0, :cond_4

    .line 343
    :try_start_3
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 345
    goto :goto_4

    .line 344
    :catchall_1
    move-exception p0

    .line 310
    :cond_4
    :goto_4
    return-object v3

    .line 315
    :cond_5
    const/16 v1, 0xc8

    if-eq v4, v1, :cond_7

    .line 316
    nop

    .line 341
    if-eqz p0, :cond_6

    .line 343
    :try_start_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 345
    goto :goto_5

    .line 344
    :catchall_2
    move-exception p0

    .line 316
    :cond_6
    :goto_5
    return-object v3

    .line 318
    :cond_7
    :try_start_5
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    .line 320
    :try_start_6
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 321
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 323
    move v5, v0

    .line 324
    :goto_6
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    if-lez v6, :cond_a

    .line 325
    add-int/2addr v5, v6

    .line 326
    if-le v5, p1, :cond_9

    .line 327
    nop

    .line 334
    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 336
    goto :goto_7

    .line 335
    :catchall_3
    move-exception p1

    .line 341
    :goto_7
    if-eqz p0, :cond_8

    .line 343
    :try_start_8
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 345
    goto :goto_8

    .line 344
    :catchall_4
    move-exception p0

    .line 327
    :cond_8
    :goto_8
    return-object v3

    .line 329
    :cond_9
    :try_start_9
    invoke-virtual {v2, v4, v0, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_6

    .line 331
    :cond_a
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    .line 334
    :try_start_a
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 336
    goto :goto_9

    .line 335
    :catchall_5
    move-exception v0

    .line 341
    :goto_9
    if-eqz p0, :cond_b

    .line 343
    :try_start_b
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 345
    goto :goto_a

    .line 344
    :catchall_6
    move-exception p0

    .line 331
    :cond_b
    :goto_a
    return-object p1

    .line 333
    :catchall_7
    move-exception p1

    .line 334
    :try_start_c
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    .line 336
    goto :goto_b

    .line 335
    :catchall_8
    move-exception v0

    .line 337
    :goto_b
    :try_start_d
    throw p1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    .line 338
    :catchall_9
    move-exception p1

    goto :goto_c

    :catchall_a
    move-exception p0

    move-object p0, v3

    .line 339
    :goto_c
    nop

    .line 341
    if-eqz p0, :cond_c

    .line 343
    :try_start_e
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    .line 345
    goto :goto_d

    .line 344
    :catchall_b
    move-exception p0

    .line 339
    :cond_c
    :goto_d
    return-object v3

    .line 349
    :cond_d
    return-object v3
.end method

.method private static fetch(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 7

    .line 162
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "site_icons"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/termux/app/ux/UxSiteIcon;->diskName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 163
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-lez p0, :cond_1

    .line 164
    nop

    .line 166
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    goto :goto_0

    .line 167
    :catchall_0
    move-exception p0

    move-object p0, v1

    .line 169
    :goto_0
    if-eqz p0, :cond_0

    .line 170
    return-object p0

    .line 173
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 175
    :cond_1
    const/4 p0, 0x0

    if-eqz p2, :cond_2

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "http://"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    move v2, p0

    .line 176
    :goto_1
    const-string v3, "http"

    if-eqz v2, :cond_3

    move-object v2, v3

    goto :goto_2

    :cond_3
    const-string v2, "https"

    .line 178
    :goto_2
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 179
    if-eqz p2, :cond_4

    invoke-virtual {p2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 180
    const v3, 0x18000

    invoke-static {p2, v3}, Lcom/termux/app/ux/UxSiteIcon;->download(Ljava/lang/String;I)[B

    move-result-object v3

    .line 181
    if-eqz v3, :cond_4

    .line 182
    new-instance v5, Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-static {v6}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-direct {v5, v3, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v5, p2, v4}, Lcom/termux/app/ux/UxSiteIcon;->collectIconLinks(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 186
    :cond_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, "://"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v5, "/apple-touch-icon.png"

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Lcom/termux/app/ux/UxSiteIcon;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 187
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "https://"

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Lcom/termux/app/ux/UxSiteIcon;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 188
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v5, "/favicon.png"

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Lcom/termux/app/ux/UxSiteIcon;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 189
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Lcom/termux/app/ux/UxSiteIcon;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 190
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "/favicon.ico"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Lcom/termux/app/ux/UxSiteIcon;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 191
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/termux/app/ux/UxSiteIcon;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 193
    nop

    .line 194
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 195
    const/16 v2, 0x8

    if-lt p0, v2, :cond_5

    .line 196
    goto :goto_4

    .line 198
    :cond_5
    add-int/lit8 p0, p0, 0x1

    .line 199
    const/high16 v2, 0x80000

    invoke-static {p2, v2}, Lcom/termux/app/ux/UxSiteIcon;->download(Ljava/lang/String;I)[B

    move-result-object p2

    .line 200
    if-nez p2, :cond_6

    .line 201
    goto :goto_3

    .line 203
    :cond_6
    invoke-static {p2}, Lcom/termux/app/ux/UxSiteIcon;->decode([B)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 204
    if-nez p2, :cond_7

    .line 205
    goto :goto_3

    .line 207
    :cond_7
    invoke-static {p2}, Lcom/termux/app/ux/UxSiteIcon;->shrink(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 208
    invoke-static {v0, p0}, Lcom/termux/app/ux/UxSiteIcon;->saveDisk(Ljava/io/File;Landroid/graphics/Bitmap;)V

    .line 209
    return-object p0

    .line 211
    :cond_8
    :goto_4
    return-object v1
.end method

.method public static host(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 78
    const-string v0, ""

    if-nez p0, :cond_0

    .line 79
    return-object v0

    .line 82
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 83
    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 84
    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return-object v0

    .line 85
    :catchall_0
    move-exception p0

    .line 86
    return-object v0
.end method

.method public static load(Landroid/content/Context;Ljava/lang/String;Lcom/termux/app/ux/UxSiteIcon$Callback;)V
    .locals 4

    .line 92
    if-eqz p0, :cond_6

    if-nez p2, :cond_0

    goto :goto_1

    .line 95
    :cond_0
    invoke-static {p1}, Lcom/termux/app/ux/UxSiteIcon;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 96
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 97
    return-void

    .line 99
    :cond_1
    sget-object v1, Lcom/termux/app/ux/UxSiteIcon;->MEM:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 100
    if-eqz v1, :cond_2

    .line 101
    invoke-static {p2, v1}, Lcom/termux/app/ux/UxSiteIcon;->post(Lcom/termux/app/ux/UxSiteIcon$Callback;Landroid/graphics/Bitmap;)V

    .line 102
    return-void

    .line 104
    :cond_2
    sget-object v1, Lcom/termux/app/ux/UxSiteIcon;->FAILED:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 105
    return-void

    .line 107
    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 108
    nop

    .line 109
    sget-object v1, Lcom/termux/app/ux/UxSiteIcon;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 110
    :try_start_0
    sget-object v2, Lcom/termux/app/ux/UxSiteIcon;->PENDING:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 111
    if-nez v2, :cond_4

    .line 112
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 113
    sget-object v3, Lcom/termux/app/ux/UxSiteIcon;->PENDING:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    const/4 v3, 0x1

    goto :goto_0

    .line 111
    :cond_4
    const/4 v3, 0x0

    .line 116
    :goto_0
    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 118
    if-nez v3, :cond_5

    .line 119
    return-void

    .line 121
    :cond_5
    nop

    .line 122
    sget-object p2, Lcom/termux/app/ux/UxSiteIcon;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/termux/app/ux/UxSiteIcon$2;

    invoke-direct {v1, p0, v0, p1}, Lcom/termux/app/ux/UxSiteIcon$2;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 148
    return-void

    .line 117
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 93
    :cond_6
    :goto_1
    return-void
.end method

.method private static post(Lcom/termux/app/ux/UxSiteIcon$Callback;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 151
    sget-object v0, Lcom/termux/app/ux/UxSiteIcon;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxSiteIcon$3;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxSiteIcon$3;-><init>(Lcom/termux/app/ux/UxSiteIcon$Callback;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 159
    return-void
.end method

.method private static saveDisk(Ljava/io/File;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 516
    nop

    .line 518
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 519
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_0

    .line 521
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 523
    :cond_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 524
    :try_start_1
    sget-object p0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v0, 0x64

    invoke-virtual {p1, p0, v0, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 527
    nop

    .line 529
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    goto :goto_1

    .line 525
    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p0

    .line 527
    :goto_0
    if-eqz v0, :cond_1

    .line 529
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 531
    :goto_1
    goto :goto_2

    .line 530
    :catchall_2
    move-exception p0

    goto :goto_1

    .line 534
    :cond_1
    :goto_2
    return-void
.end method

.method private static shrink(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 4

    .line 497
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 498
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 499
    if-lez v0, :cond_3

    if-gtz v1, :cond_0

    goto :goto_0

    .line 502
    :cond_0
    const/16 v2, 0x60

    if-gt v0, v2, :cond_1

    if-gt v1, v2, :cond_1

    .line 503
    return-object p0

    .line 505
    :cond_1
    int-to-float v0, v0

    const/high16 v2, 0x42c00000    # 96.0f

    div-float v3, v2, v0

    int-to-float v1, v1

    div-float/2addr v2, v1

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 506
    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v3, 0x1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 507
    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 508
    invoke-static {p0, v0, v1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 509
    if-eq v0, p0, :cond_2

    .line 510
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 512
    :cond_2
    return-object v0

    .line 500
    :cond_3
    :goto_0
    return-object p0
.end method

.method private static u16([BI)I
    .locals 1

    .line 541
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)I
    .locals 2

    .line 545
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method
