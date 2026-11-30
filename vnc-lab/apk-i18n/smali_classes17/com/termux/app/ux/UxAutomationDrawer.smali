.class public Lcom/termux/app/ux/UxAutomationDrawer;
.super Landroid/widget/ScrollView;
.source "UxAutomationDrawer.java"


# static fields
.field private static final SUROOT:Ljava/lang/String; = ".suroot"


# instance fields
.field private accent:I

.field private content:Landroid/widget/LinearLayout;

.field private countLabel:Landroid/widget/TextView;

.field private listBox:Landroid/widget/LinearLayout;

.field private stroke:I

.field private surface:I

.field private textDim:I

.field private textMain:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 51
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->init()V

    .line 52
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->init()V

    .line 57
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 60
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 61
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->init()V

    .line 62
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxAutomationDrawer;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->reload()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxAutomationDrawer;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->openLinux()V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxAutomationDrawer;)Ljava/util/List;
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->scan()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxAutomationDrawer;Ljava/util/List;Landroid/content/Context;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxAutomationDrawer;->fill(Ljava/util/List;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxAutomationDrawer;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/termux/app/ux/UxAutomationDrawer;->showRowMenu(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxAutomationDrawer;)Ljava/lang/String;
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->homePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxAutomationDrawer;Ljava/io/File;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutomationDrawer;->deleteTree(Ljava/io/File;)V

    return-void
.end method

.method private containerRow([Ljava/lang/String;Landroid/content/Context;)Landroid/view/View;
    .locals 13

    .line 251
    const/4 v0, 0x0

    aget-object v4, p1, v0

    .line 252
    const/4 v1, 0x1

    aget-object v5, p1, v1

    .line 253
    const/4 v2, 0x2

    aget-object v6, p1, v2

    .line 254
    array-length v2, p1

    const/4 v3, 0x4

    if-le v2, v3, :cond_0

    const-string v2, "1"

    aget-object v3, p1, v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 256
    :goto_0
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 257
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 258
    const/16 v2, 0x10

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 259
    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->surface:I

    const/high16 v7, 0x41400000    # 12.0f

    iget v9, p0, Lcom/termux/app/ux/UxAutomationDrawer;->stroke:I

    invoke-direct {p0, v2, v7, v9}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 260
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v7

    const/high16 v9, 0x41100000    # 9.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v10

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v11

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v12

    invoke-virtual {v8, v7, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 261
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ux_drawer_container_"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, "-"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 263
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 264
    const-string v10, "\u25cf"

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 265
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 266
    if-eqz v3, :cond_1

    const v9, -0xd057b1

    goto :goto_1

    :cond_1
    const v9, -0x4bacf7

    :goto_1
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 267
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 269
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 270
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 271
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    invoke-direct {v9, v0, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 272
    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 273
    invoke-virtual {v8, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 276
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/termux/app/ux/UxAutomationDrawer;->prettyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 277
    const/high16 v10, 0x41480000    # 12.5f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 278
    iget v10, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 279
    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 280
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 281
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 283
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 284
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v3, :cond_2

    const-string v10, ""

    goto :goto_2

    :cond_2
    const-string v10, "\u5f85\u4fee\u590d \u00b7 "

    :goto_2
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 285
    const/4 v10, 0x3

    aget-object v12, p1, v10

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_3

    move-object p1, v6

    goto :goto_3

    :cond_3
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    aget-object p1, p1, v10

    invoke-virtual {v12, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v10, " \u00b7 "

    invoke-virtual {p1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3
    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 284
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 286
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 287
    iget p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 v2, 0xcc

    invoke-direct {p0, p1, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 288
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 290
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 291
    if-eqz v3, :cond_4

    const-string v1, "\u8fdb\u5165"

    goto :goto_4

    :cond_4
    const-string v1, "\u4fee\u590d"

    :goto_4
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 292
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 293
    iget v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 294
    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v7

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v2

    invoke-virtual {p1, v1, v7, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 295
    invoke-virtual {v8, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 297
    new-instance v1, Lcom/termux/app/ux/UxAutomationDrawer$4;

    move-object v2, p0

    move-object v7, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, p2

    invoke-direct/range {v1 .. v7}, Lcom/termux/app/ux/UxAutomationDrawer$4;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;ZLandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 306
    new-instance v1, Lcom/termux/app/ux/UxAutomationDrawer$5;

    invoke-direct/range {v1 .. v6}, Lcom/termux/app/ux/UxAutomationDrawer$5;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 313
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 314
    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 315
    invoke-virtual {v8, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    return-object v8
.end method

.method private deleteTree(Ljava/io/File;)V
    .locals 4

    .line 366
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 369
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 370
    if-eqz v0, :cond_1

    .line 371
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 372
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->deleteTree(Ljava/io/File;)V

    .line 371
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 376
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 377
    return-void

    .line 367
    :cond_2
    :goto_1
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 470
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private duSize(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    .line 381
    const-string v0, ""

    :try_start_0
    new-instance v1, Ljava/lang/ProcessBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->prefixPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/bin/du"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "-sh"

    .line 382
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v2, v3, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 385
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 386
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 387
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 388
    nop

    .line 390
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 391
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 392
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_1

    .line 393
    goto :goto_0

    .line 395
    :cond_1
    const/16 v1, 0x9

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 396
    if-lez v1, :cond_2

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    const-string v1, "\\s+"

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    .line 397
    :goto_1
    goto :goto_2

    .line 390
    :cond_3
    move-object v1, v0

    .line 399
    :goto_2
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 400
    return-object v1

    .line 401
    :catchall_0
    move-exception p1

    .line 402
    return-object v0
.end method

.method private fill(Ljava/util/List;Landroid/content/Context;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 234
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 235
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 236
    const-string p2, "\u8fd8\u6ca1\u6709\u5bb9\u5668\uff0c\u70b9\u4e0a\u9762\u88c5\u4e00\u4e2a"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 237
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 238
    iget p2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 v0, 0xa0

    invoke-direct {p0, p2, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 239
    const/4 p2, 0x0

    const v0, 0x3f99999a    # 1.2f

    invoke-virtual {p1, p2, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 240
    const/high16 p2, 0x40800000    # 4.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p2

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v2

    invoke-virtual {p1, v0, v1, p2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 241
    iget-object p2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    return-void

    .line 244
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->countLabel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5b89\u88c5 \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 246
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->listBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, p2}, Lcom/termux/app/ux/UxAutomationDrawer;->containerRow([Ljava/lang/String;Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 247
    goto :goto_0

    .line 248
    :cond_1
    return-void
.end method

.method private homePath()Ljava/lang/String;
    .locals 1

    .line 417
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->homePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private init()V
    .locals 12

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->resolveTheme()V

    .line 68
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->setVerticalScrollBarEnabled(Z)V

    .line 69
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->setFillViewport(Z)V

    .line 71
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    .line 72
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 73
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    const/high16 v7, 0x41800000    # 16.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v8

    invoke-virtual {v1, v4, v6, v3, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 74
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 79
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 80
    iget-object v3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 83
    const-string v8, "\u81ea\u52a8\u5316"

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 85
    const-string v8, "sans-serif-medium"

    invoke-static {v8, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 86
    iget v8, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 87
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v0, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 90
    const-string v8, "\u5237\u65b0"

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    const/high16 v8, 0x41380000    # 11.5f

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 92
    iget v8, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v10

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v11

    invoke-virtual {v3, v8, v10, v0, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 94
    new-instance v8, Lcom/termux/app/ux/UxAutomationDrawer$1;

    invoke-direct {v8, p0}, Lcom/termux/app/ux/UxAutomationDrawer$1;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 102
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 103
    const-string v3, "\u4f1a\u8bdd\u53ef\u5728\u5e95\u90e8\u6807\u7b7e\u680f\u5207\u6362"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    const/high16 v3, 0x41280000    # 10.5f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 105
    iget v3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 v8, 0xb0

    invoke-direct {p0, v3, v8}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 106
    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    const/high16 v8, 0x41200000    # 10.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v8

    invoke-virtual {v1, v0, v3, v0, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 107
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/termux/app/ux/UxAutomationDrawer$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAutomationDrawer$2;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;)V

    const-string v3, ">_"

    const-string v8, "Linux \u5bb9\u5668"

    const-string v10, "Debian / Alpine \u00b7 proot \u514d root"

    invoke-direct {p0, v3, v8, v10, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->countLabel:Landroid/widget/TextView;

    .line 120
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->countLabel:Landroid/widget/TextView;

    const-string v1, "\u5df2\u5b89\u88c5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->countLabel:Landroid/widget/TextView;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 122
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->countLabel:Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 v3, 0xc0

    invoke-direct {p0, v1, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->countLabel:Landroid/widget/TextView;

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v1

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v5

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v7

    invoke-virtual {v0, v1, v3, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 124
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->countLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 126
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->listBox:Landroid/widget/LinearLayout;

    .line 127
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 128
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->listBox:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->reload()V

    .line 131
    return-void
.end method

.method private openLinux()V
    .locals 3

    .line 354
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 355
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 356
    const-string v2, "com.termux.app.ux.UxLinuxActivity"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 357
    instance-of v2, v0, Landroid/app/Activity;

    if-nez v2, :cond_0

    .line 358
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 360
    :cond_0
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 361
    return-void
.end method

.method private prefixPath()Ljava/lang/String;
    .locals 1

    .line 421
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->prefixPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static prettyName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 407
    const-string v0, "alpine"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 408
    const-string p0, "Alpine"

    return-object p0

    .line 410
    :cond_0
    const-string v0, "debian"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 411
    const-string p0, "Debian"

    return-object p0

    .line 413
    :cond_1
    return-object p0
.end method

.method private reload()V
    .locals 3

    .line 176
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->listBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 177
    return-void

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 180
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->countLabel:Landroid/widget/TextView;

    const-string v1, "\u5df2\u5b89\u88c5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 181
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 182
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxAutomationDrawer$3;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxAutomationDrawer$3;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;Landroid/content/Context;)V

    const-string v0, "ux-drawer-scan"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 193
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 194
    return-void
.end method

.method private resolveTheme()V
    .locals 3

    .line 425
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 427
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0xd0b09

    goto :goto_1

    :cond_1
    const v1, -0xeeebe8

    :goto_1
    const-string v2, "termuxActivityDrawerImageTint"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    .line 428
    if-eqz v0, :cond_2

    const v1, -0x675d4d

    goto :goto_2

    :cond_2
    const v1, -0x948d80

    :goto_2
    const-string v2, "uxTextSecondary"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    .line 429
    const-string v1, "colorPrimary"

    const v2, -0xc47d0a

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    .line 430
    if-eqz v0, :cond_3

    const v1, -0xe8e5e1

    goto :goto_3

    :cond_3
    const/4 v1, -0x1

    :goto_3
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->surface:I

    .line 431
    if-eqz v0, :cond_4

    const v0, -0xd9d4cd

    goto :goto_4

    :cond_4
    const v0, -0x191714

    :goto_4
    const-string v1, "uxDivider"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->stroke:I

    .line 432
    return-void
.end method

.method private round(IFI)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 456
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 457
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 458
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 459
    if-eqz p3, :cond_0

    .line 460
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 462
    :cond_0
    return-object v0
.end method

.method private scan()Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 198
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 199
    new-instance v1, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->homePath()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".suroot"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 201
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "scan base="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " exists="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " kids="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 202
    if-nez v2, :cond_0

    const/4 v3, -0x1

    goto :goto_0

    :cond_0
    array-length v3, v2

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 201
    const-string v3, "UxDrawer"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    if-nez v2, :cond_1

    .line 204
    return-object v0

    .line 206
    :cond_1
    array-length v1, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v1, :cond_8

    aget-object v5, v2, v4

    .line 207
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_2

    .line 208
    goto :goto_3

    .line 210
    :cond_2
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 211
    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 212
    goto :goto_3

    .line 214
    :cond_3
    const/16 v7, 0x2d

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 215
    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 216
    if-lez v8, :cond_7

    if-gt v7, v8, :cond_4

    .line 217
    goto :goto_3

    .line 219
    :cond_4
    invoke-static {v5}, Lcom/termux/app/ux/UxLinuxActivity;->hasRootfs(Ljava/io/File;)Z

    move-result v9

    if-nez v9, :cond_5

    .line 220
    goto :goto_3

    .line 222
    :cond_5
    invoke-virtual {v6, v3, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 223
    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 224
    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 227
    new-instance v7, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "start-"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ".sh"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v7, v5, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_6

    const-string v7, "1"

    goto :goto_2

    :cond_6
    const-string v7, "0"

    .line 228
    :goto_2
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutomationDrawer;->duSize(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v9, v8, v6, v5, v7}, [Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    :cond_7
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 230
    :cond_8
    return-object v0
.end method

.method private showRowMenu(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 321
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 322
    invoke-static {p2}, Lcom/termux/app/ux/UxAutomationDrawer;->prettyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u6253\u5f00 Linux \u5bb9\u5668\u9875\u9762"

    const-string v2, "\u5220\u9664\u8fd9\u4e2a\u5bb9\u5668"

    const-string v3, "\u8fdb\u5165\u5bb9\u5668"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxAutomationDrawer$6;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/termux/app/ux/UxAutomationDrawer$6;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 349
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 350
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 351
    return-void
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 436
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 437
    if-nez p1, :cond_0

    .line 438
    return p2

    .line 440
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 441
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 442
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 444
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 446
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 447
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 451
    :cond_2
    goto :goto_0

    .line 450
    :catchall_0
    move-exception p1

    .line 452
    :goto_0
    return p2
.end method

.method private tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 7

    .line 134
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 135
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 136
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 137
    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    const/16 v3, 0x14

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v2, v3, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 138
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 139
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    new-instance p4, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p4, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 142
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 144
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 145
    iget p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 146
    const/16 p1, 0x11

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 147
    iget p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    const/16 v3, 0x1f

    invoke-direct {p0, p1, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result p1

    invoke-direct {p0, p1, v2, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 148
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-direct {p1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p1, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 151
    const/4 p4, 0x1

    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 152
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p4, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 153
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v2

    iput v2, p4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 154
    invoke-virtual {v0, p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    new-instance p4, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    const/high16 p2, 0x41580000    # 13.5f

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 159
    const-string p2, "sans-serif-medium"

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 160
    iget p2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 161
    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    new-instance p2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p2, p4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 164
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    const/high16 p3, 0x41280000    # 10.5f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 166
    iget p3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 p4, 0xcc

    invoke-direct {p0, p3, p4}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 167
    const/high16 p3, 0x40000000    # 2.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p3

    invoke-virtual {p2, v1, p3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 168
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    return-object v0
.end method

.method private withAlpha(II)I
    .locals 1

    .line 466
    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method
