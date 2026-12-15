.class public final Lcom/termux/app/ux/UxDialog;
.super Ljava/lang/Object;
.source "UxDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxDialog$Opts;,
        Lcom/termux/app/ux/UxDialog$InputsClick;,
        Lcom/termux/app/ux/UxDialog$MultiClick;,
        Lcom/termux/app/ux/UxDialog$RowClick;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    return-void
.end method

.method static synthetic access$000(Landroid/app/Dialog;)V
    .locals 0

    .line 33
    invoke-static {p0}, Lcom/termux/app/ux/UxDialog;->safeDismiss(Landroid/app/Dialog;)V

    return-void
.end method

.method private static btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 554
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 555
    const/16 v1, 0xa

    if-eqz p1, :cond_0

    .line 556
    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    .line 558
    :cond_0
    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 560
    :goto_0
    return-object v0
.end method

.method private static buildDialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;
    .locals 4

    .line 510
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 511
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 512
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 514
    invoke-static {p1}, Lcom/termux/app/ux/UxPageAnim;->installClickFeedback(Landroid/view/View;)V

    .line 516
    :try_start_0
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 517
    if-eqz p1, :cond_0

    .line 518
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 519
    const/16 v2, 0x140

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    const/4 v2, -0x2

    invoke-virtual {p1, p0, v2}, Landroid/view/Window;->setLayout(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 522
    :cond_0
    goto :goto_0

    .line 521
    :catchall_0
    move-exception p0

    .line 523
    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 524
    return-object v0
.end method

.method private static card(Landroid/app/Activity;II)Landroid/widget/LinearLayout;
    .locals 4

    .line 497
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 498
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 499
    const/16 v2, 0x14

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    .line 500
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 501
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 502
    const/16 v3, 0x10

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 503
    invoke-virtual {v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 504
    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v2, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 505
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 506
    return-object v0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 597
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static inputs(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[ZLjava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$InputsClick;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 20

    .line 151
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    const-string v9, "uxSurface"

    const/4 v10, -0x1

    invoke-static {v0, v9, v10}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v9

    .line 152
    const-string v11, "uxDivider"

    const v12, -0x1b1b19

    invoke-static {v0, v11, v12}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v11

    .line 153
    const-string v12, "uxText"

    sget v13, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v0, v12, v13}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v12

    .line 154
    const-string v13, "uxTextSecondary"

    sget v14, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-static {v0, v13, v14}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v13

    .line 155
    const-string v14, "uxSurface2"

    const v15, -0x111112

    invoke-static {v0, v14, v15}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v14

    .line 157
    invoke-static {v0, v9, v11}, Lcom/termux/app/ux/UxDialog;->card(Landroid/app/Activity;II)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 159
    const/4 v15, 0x2

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_0

    .line 160
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 161
    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 162
    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v10, v15, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 163
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 164
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v15, 0x1

    invoke-virtual {v10, v1, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 165
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v15, -0x2

    invoke-direct {v1, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    :cond_0
    const/high16 v1, 0x41600000    # 14.0f

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_2

    .line 168
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 169
    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 170
    const/4 v2, 0x2

    invoke-virtual {v8, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 171
    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 172
    const/4 v2, 0x0

    const/high16 v10, 0x3fa00000    # 1.25f

    invoke-virtual {v8, v2, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 173
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v15, -0x2

    invoke-direct {v2, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 174
    if-eqz p1, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1

    .line 175
    const/16 v10, 0x8

    invoke-static {v0, v10}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v10

    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 177
    :cond_1
    invoke-virtual {v9, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    :cond_2
    if-nez v3, :cond_3

    const/4 v8, 0x0

    goto :goto_0

    :cond_3
    array-length v8, v3

    .line 181
    :goto_0
    new-array v10, v8, [Landroid/widget/EditText;

    .line 182
    const/4 v15, 0x0

    :goto_1
    if-ge v15, v8, :cond_9

    .line 183
    aget-object v18, v3, v15

    if-eqz v18, :cond_4

    aget-object v18, v3, v15

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->isEmpty()Z

    move-result v18

    if-nez v18, :cond_4

    .line 184
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 185
    aget-object v2, v3, v15

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 186
    const/high16 v2, 0x41400000    # 12.0f

    const/4 v3, 0x2

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 187
    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 188
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v19, v8

    const/4 v3, -0x2

    const/4 v8, -0x1

    invoke-direct {v2, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 189
    const/16 v3, 0xc

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 190
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 183
    :cond_4
    move/from16 v19, v8

    .line 192
    :goto_2
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 193
    if-eqz v4, :cond_5

    array-length v2, v4

    if-ge v15, v2, :cond_5

    aget-object v2, v4, v15

    if-eqz v2, :cond_5

    .line 194
    aget-object v2, v4, v15

    goto :goto_3

    :cond_5
    const-string v2, ""

    .line 195
    :goto_3
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 196
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 197
    const/high16 v2, 0x41600000    # 14.0f

    const/4 v3, 0x2

    invoke-virtual {v1, v3, v2}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 198
    invoke-virtual {v1, v12}, Landroid/widget/EditText;->setTextColor(I)V

    .line 199
    invoke-virtual {v1, v13}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 200
    if-eqz v5, :cond_6

    array-length v8, v5

    if-ge v15, v8, :cond_6

    aget-boolean v8, v5, v15

    if-eqz v8, :cond_6

    const/4 v8, 0x1

    goto :goto_4

    :cond_6
    const/4 v8, 0x0

    .line 201
    :goto_4
    nop

    .line 202
    if-eqz v8, :cond_7

    const/16 v17, 0x80

    goto :goto_5

    :cond_7
    const/16 v17, 0x0

    :goto_5
    const/16 v16, 0x1

    or-int/lit8 v2, v17, 0x1

    .line 201
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 203
    if-eqz v8, :cond_8

    .line 204
    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 206
    :cond_8
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 207
    invoke-virtual {v2, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 208
    const/16 v8, 0xa

    invoke-static {v0, v8}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 209
    const/4 v3, 0x1

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-virtual {v2, v8, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 210
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 211
    const/16 v3, 0xc

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    const/16 v8, 0xa

    invoke-static {v0, v8}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-static {v0, v8}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-virtual {v1, v2, v4, v3, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 212
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v8, -0x1

    invoke-direct {v2, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 213
    const/4 v3, 0x6

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 214
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    aput-object v1, v10, v15

    .line 182
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v8, v19

    const/high16 v1, 0x41600000    # 14.0f

    goto/16 :goto_1

    .line 218
    :cond_9
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 219
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 220
    const v2, 0x800015

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 221
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v15, -0x2

    invoke-direct {v2, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 222
    const/16 v3, 0x10

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 223
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    invoke-static {v0, v9}, Lcom/termux/app/ux/UxDialog;->buildDialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v2

    .line 227
    if-eqz v6, :cond_a

    .line 228
    const/4 v15, 0x1

    invoke-static {v0, v15}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 229
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 230
    new-instance v4, Lcom/termux/app/ux/UxDialog$3;

    move-object/from16 v5, p8

    invoke-direct {v4, v10, v2, v5}, Lcom/termux/app/ux/UxDialog$3;-><init>([Landroid/widget/EditText;Landroid/app/Dialog;Lcom/termux/app/ux/UxDialog$InputsClick;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    invoke-static {v0, v15}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    :cond_a
    if-eqz v7, :cond_b

    .line 247
    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 248
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 249
    new-instance v5, Lcom/termux/app/ux/UxDialog$4;

    move-object/from16 v8, p9

    invoke-direct {v5, v2, v8}, Lcom/termux/app/ux/UxDialog$4;-><init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 258
    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6

    .line 246
    :cond_b
    move-object/from16 v8, p9

    .line 260
    :goto_6
    if-eqz v8, :cond_c

    .line 261
    new-instance v0, Lcom/termux/app/ux/UxDialog$5;

    invoke-direct {v0, v8, v2}, Lcom/termux/app/ux/UxDialog$5;-><init>(Landroid/content/DialogInterface$OnClickListener;Landroid/app/Dialog;)V

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 268
    :cond_c
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 269
    return-object v2
.end method

.method public static list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 16

    .line 379
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    const-string v6, "uxSurface"

    const/4 v7, -0x1

    invoke-static {v0, v6, v7}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v6

    .line 380
    const-string v8, "uxDivider"

    const v9, -0x1b1b19

    invoke-static {v0, v8, v9}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v8

    .line 381
    const-string v9, "uxText"

    sget v10, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v0, v9, v10}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v9

    .line 382
    const-string v10, "uxTextSecondary"

    sget v11, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-static {v0, v10, v11}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v10

    .line 384
    invoke-static {v0, v6, v8}, Lcom/termux/app/ux/UxDialog;->card(Landroid/app/Activity;II)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 386
    const/4 v11, 0x2

    const/4 v12, 0x1

    const/4 v13, -0x2

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_0

    .line 387
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 388
    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v14, v11, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 390
    invoke-virtual {v14, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 391
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v14, v1, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 392
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    :cond_0
    const/16 v1, 0x8

    if-eqz v2, :cond_4

    array-length v15, v2

    if-nez v15, :cond_1

    goto/16 :goto_2

    .line 404
    :cond_1
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 405
    invoke-virtual {v15, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 406
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 407
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 408
    invoke-virtual {v6, v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    new-array v1, v12, [Landroid/app/Dialog;

    .line 412
    const/4 v11, 0x0

    :goto_0
    array-length v7, v2

    if-ge v11, v7, :cond_5

    .line 413
    nop

    .line 414
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 415
    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 416
    const/16 v12, 0xa

    invoke-static {v0, v12}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-static {v0, v12}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-static {v0, v12}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {v0, v12}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v12

    invoke-virtual {v7, v13, v14, v2, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 417
    invoke-static {v0}, Lcom/termux/app/ux/UxDialog;->selectableBg(Landroid/app/Activity;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 419
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 420
    aget-object v12, p2, v11

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 421
    const/high16 v12, 0x41600000    # 14.0f

    const/4 v13, 0x2

    invoke-virtual {v2, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 422
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 423
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/4 v14, -0x1

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    if-eqz v3, :cond_2

    array-length v2, v3

    if-ge v11, v2, :cond_2

    aget-object v2, v3, v11

    if-eqz v2, :cond_2

    aget-object v2, v3, v11

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 426
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 427
    aget-object v12, v3, v11

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 428
    const/high16 v12, 0x41400000    # 12.0f

    const/4 v13, 0x2

    invoke-virtual {v2, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 429
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 430
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 431
    const/4 v13, 0x2

    invoke-static {v0, v13}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 432
    invoke-virtual {v7, v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 436
    :cond_2
    if-lez v11, :cond_3

    .line 437
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 438
    invoke-virtual {v2, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 439
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, 0x1

    invoke-static {v0, v13}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v14

    const/4 v13, -0x1

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 436
    :cond_3
    const/4 v13, -0x1

    .line 441
    :goto_1
    new-instance v2, Lcom/termux/app/ux/UxDialog$9;

    move-object/from16 v12, p4

    invoke-direct {v2, v1, v12, v11}, Lcom/termux/app/ux/UxDialog$9;-><init>([Landroid/app/Dialog;Lcom/termux/app/ux/UxDialog$RowClick;I)V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 450
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v2, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 412
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, p2

    const/4 v7, -0x1

    const/4 v12, 0x1

    const/4 v13, -0x2

    goto/16 :goto_0

    .line 396
    :cond_4
    :goto_2
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 397
    const-string v3, "\uff08\u7a7a\uff09"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 398
    const/high16 v12, 0x41600000    # 14.0f

    const/4 v13, 0x2

    invoke-virtual {v2, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 399
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 400
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v3, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 401
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 402
    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 403
    nop

    .line 455
    :cond_5
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 456
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 457
    const v2, 0x800015

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 458
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v2, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 459
    const/16 v3, 0x10

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 460
    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 462
    invoke-static {v0, v6}, Lcom/termux/app/ux/UxDialog;->buildDialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v2

    .line 464
    if-eqz v5, :cond_6

    .line 465
    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v6

    .line 466
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 467
    new-instance v5, Lcom/termux/app/ux/UxDialog$10;

    move-object/from16 v7, p7

    invoke-direct {v5, v2, v7}, Lcom/termux/app/ux/UxDialog$10;-><init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 476
    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 464
    :cond_6
    const/4 v3, 0x0

    .line 478
    :goto_3
    if-eqz v4, :cond_7

    .line 479
    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v5

    .line 480
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 481
    new-instance v4, Lcom/termux/app/ux/UxDialog$11;

    invoke-direct {v4, v2}, Lcom/termux/app/ux/UxDialog$11;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 487
    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 490
    :cond_7
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 491
    return-object v2
.end method

.method public static message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;
    .locals 9

    .line 58
    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p3, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {p3}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 60
    :goto_0
    const-string v0, "uxSurface"

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v0

    .line 61
    const-string v2, "uxDivider"

    const v3, -0x1b1b19

    invoke-static {p0, v2, v3}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v2

    .line 62
    const-string v3, "uxText"

    sget v4, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {p0, v3, v4}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v3

    .line 63
    const-string v4, "uxTextSecondary"

    sget v5, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-static {p0, v4, v5}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v4

    .line 65
    invoke-static {p0, v0, v2}, Lcom/termux/app/ux/UxDialog;->card(Landroid/app/Activity;II)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 67
    const/4 v2, 0x2

    const/4 v5, 0x1

    const/4 v6, -0x2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    .line 68
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 69
    invoke-virtual {v7, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    const/high16 v8, 0x41880000    # 17.0f

    invoke-virtual {v7, v2, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 71
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v7, v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 73
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    :cond_1
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 77
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v3, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 80
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 81
    const/4 p2, 0x0

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-virtual {v3, p2, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 82
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 83
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 84
    const/16 p1, 0x8

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p1

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 86
    :cond_2
    invoke-virtual {v0, v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    :cond_3
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxDialog;->buildDialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object p1

    .line 92
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 93
    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 94
    const v3, 0x800015

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 95
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 96
    const/16 v1, 0x10

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 97
    invoke-virtual {v0, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    iget-object v0, p3, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 101
    invoke-static {p0, v5}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 102
    iget-object v1, p3, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    new-instance v1, Lcom/termux/app/ux/UxDialog$1;

    invoke-direct {v1, p1, p3}, Lcom/termux/app/ux/UxDialog$1;-><init>(Landroid/app/Dialog;Lcom/termux/app/ux/UxDialog$Opts;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    invoke-static {p0, v5}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    :cond_4
    iget-object v0, p3, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 117
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 118
    iget-object v1, p3, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    new-instance v1, Lcom/termux/app/ux/UxDialog$2;

    invoke-direct {v1, p1, p3}, Lcom/termux/app/ux/UxDialog$2;-><init>(Landroid/app/Dialog;Lcom/termux/app/ux/UxDialog$Opts;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {p2, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    :cond_5
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 132
    return-object p1
.end method

.method public static multiChoice(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[ZLjava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$MultiClick;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 16

    .line 284
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p7

    const-string v7, "uxSurface"

    const/4 v8, -0x1

    invoke-static {v0, v7, v8}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v7

    .line 285
    const-string v9, "uxDivider"

    const v10, -0x1b1b19

    invoke-static {v0, v9, v10}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v9

    .line 286
    const-string v10, "uxText"

    sget v11, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v0, v10, v11}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v10

    .line 287
    const-string v11, "uxTextSecondary"

    sget v12, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-static {v0, v11, v12}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    .line 289
    invoke-static {v0, v7, v9}, Lcom/termux/app/ux/UxDialog;->card(Landroid/app/Activity;II)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 290
    const/4 v9, 0x2

    const/4 v11, -0x2

    const/4 v12, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_0

    .line 291
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 292
    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 293
    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v13, v9, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 294
    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 295
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v13, v1, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 296
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 298
    :cond_0
    if-nez v2, :cond_1

    const/4 v13, 0x0

    goto :goto_0

    :cond_1
    array-length v13, v2

    .line 299
    :goto_0
    new-array v14, v13, [Landroid/widget/CheckBox;

    .line 300
    const/4 v15, 0x0

    :goto_1
    if-ge v15, v13, :cond_3

    .line 301
    new-instance v12, Landroid/widget/CheckBox;

    invoke-direct {v12, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 302
    aget-object v1, v2, v15

    invoke-virtual {v12, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 303
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v12, v9, v1}, Landroid/widget/CheckBox;->setTextSize(IF)V

    .line 304
    invoke-virtual {v12, v10}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 305
    if-eqz v3, :cond_2

    array-length v1, v3

    if-ge v15, v1, :cond_2

    aget-boolean v1, v3, v15

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v12, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 306
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 307
    const/4 v9, 0x6

    invoke-static {v0, v9}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v9

    iput v9, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 308
    invoke-virtual {v7, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 309
    aput-object v12, v14, v15

    .line 300
    add-int/lit8 v15, v15, 0x1

    const/4 v9, 0x2

    const/4 v12, 0x1

    goto :goto_1

    .line 311
    :cond_3
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 312
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 313
    const v2, 0x800015

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 314
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 315
    const/16 v3, 0x10

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 316
    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    invoke-static {v0, v7}, Lcom/termux/app/ux/UxDialog;->buildDialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v2

    .line 319
    if-eqz v4, :cond_4

    .line 320
    const/4 v3, 0x1

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v7

    .line 321
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 322
    new-instance v4, Lcom/termux/app/ux/UxDialog$6;

    move-object/from16 v8, p6

    invoke-direct {v4, v14, v2, v8}, Lcom/termux/app/ux/UxDialog$6;-><init>([Landroid/widget/CheckBox;Landroid/app/Dialog;Lcom/termux/app/ux/UxDialog$MultiClick;)V

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 341
    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    :cond_4
    if-eqz v5, :cond_5

    .line 344
    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 345
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 346
    new-instance v5, Lcom/termux/app/ux/UxDialog$7;

    invoke-direct {v5, v2, v6}, Lcom/termux/app/ux/UxDialog$7;-><init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 357
    :cond_5
    if-eqz v6, :cond_6

    .line 358
    new-instance v0, Lcom/termux/app/ux/UxDialog$8;

    invoke-direct {v0, v6, v2}, Lcom/termux/app/ux/UxDialog$8;-><init>(Landroid/content/DialogInterface$OnClickListener;Landroid/app/Dialog;)V

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 365
    :cond_6
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 366
    return-object v2
.end method

.method private static pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;
    .locals 8

    .line 528
    const-string v0, "uxText"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v0

    .line 529
    const-string v1, "uxSurface"

    const/4 v2, -0x1

    invoke-static {p0, v1, v2}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v1

    .line 530
    const-string v2, "uxDivider"

    const v3, -0x1b1b19

    invoke-static {p0, v2, v3}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v2

    .line 532
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 533
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 534
    const/4 v4, 0x2

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 535
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 536
    const/16 v4, 0x10

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v4

    .line 537
    const/16 v6, 0x9

    invoke-static {p0, v6}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {p0, v6}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {v3, v4, v7, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 539
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 540
    const/16 v6, 0x3e7

    invoke-static {p0, v6}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 541
    if-eqz p1, :cond_0

    .line 542
    invoke-virtual {v4, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 543
    const-string p1, "uxBg"

    sget v0, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-static {p0, p1, v0}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 545
    :cond_0
    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 546
    invoke-static {p0, v5}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-static {v5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v4, p0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 547
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 549
    :goto_0
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 550
    return-object v3
.end method

.method private static safeDismiss(Landroid/app/Dialog;)V
    .locals 0

    .line 602
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 604
    goto :goto_0

    .line 603
    :catchall_0
    move-exception p0

    .line 605
    :goto_0
    return-void
.end method

.method private static selectableBg(Landroid/app/Activity;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 565
    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 566
    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz v1, :cond_0

    .line 568
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 571
    :cond_0
    goto :goto_0

    .line 570
    :catchall_0
    move-exception p0

    .line 572
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static themeColor(Landroid/app/Activity;Ljava/lang/String;I)I
    .locals 3

    .line 577
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 578
    if-nez p1, :cond_0

    .line 579
    return p2

    .line 581
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 582
    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 583
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 585
    iget p0, v0, Landroid/util/TypedValue;->data:I

    return p0

    .line 587
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 588
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 592
    :cond_2
    goto :goto_0

    .line 591
    :catchall_0
    move-exception p0

    .line 593
    :goto_0
    return p2
.end method
