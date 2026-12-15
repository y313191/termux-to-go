.class public final Lcom/termux/app/ux/UxDialog;
.super Ljava/lang/Object;
.source "UxDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxDialog$Opts;,
        Lcom/termux/app/ux/UxDialog$RowClick;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method static synthetic access$000(Landroid/app/Dialog;)V
    .locals 0

    .line 30
    invoke-static {p0}, Lcom/termux/app/ux/UxDialog;->safeDismiss(Landroid/app/Dialog;)V

    return-void
.end method

.method private static btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 317
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 318
    const/16 v1, 0xa

    if-eqz p1, :cond_0

    .line 319
    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    .line 321
    :cond_0
    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 323
    :goto_0
    return-object v0
.end method

.method private static buildDialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;
    .locals 4

    .line 273
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 274
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 275
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 277
    invoke-static {p1}, Lcom/termux/app/ux/UxPageAnim;->installClickFeedback(Landroid/view/View;)V

    .line 279
    :try_start_0
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 280
    if-eqz p1, :cond_0

    .line 281
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 282
    const/16 v2, 0x140

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    const/4 v2, -0x2

    invoke-virtual {p1, p0, v2}, Landroid/view/Window;->setLayout(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    :cond_0
    goto :goto_0

    .line 284
    :catchall_0
    move-exception p0

    .line 286
    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 287
    return-object v0
.end method

.method private static card(Landroid/app/Activity;II)Landroid/widget/LinearLayout;
    .locals 4

    .line 260
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 261
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 262
    const/16 v2, 0x14

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    .line 263
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 264
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 265
    const/16 v3, 0x10

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 266
    invoke-virtual {v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 267
    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v2, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 268
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 269
    return-object v0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 360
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

.method public static list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    .locals 16

    .line 142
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

    .line 143
    const-string v8, "uxDivider"

    const v9, -0x1b1b19

    invoke-static {v0, v8, v9}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v8

    .line 144
    const-string v9, "uxText"

    sget v10, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v0, v9, v10}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v9

    .line 145
    const-string v10, "uxTextSecondary"

    sget v11, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-static {v0, v10, v11}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v10

    .line 147
    invoke-static {v0, v6, v8}, Lcom/termux/app/ux/UxDialog;->card(Landroid/app/Activity;II)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 149
    const/4 v11, 0x2

    const/4 v12, 0x1

    const/4 v13, -0x2

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_0

    .line 150
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 151
    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v14, v11, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 153
    invoke-virtual {v14, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 154
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v14, v1, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 155
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    :cond_0
    const/16 v1, 0x8

    if-eqz v2, :cond_4

    array-length v15, v2

    if-nez v15, :cond_1

    goto/16 :goto_2

    .line 167
    :cond_1
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 168
    invoke-virtual {v15, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 169
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 170
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 171
    invoke-virtual {v6, v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-array v1, v12, [Landroid/app/Dialog;

    .line 175
    const/4 v11, 0x0

    :goto_0
    array-length v7, v2

    if-ge v11, v7, :cond_5

    .line 176
    nop

    .line 177
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 178
    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 179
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

    .line 180
    invoke-static {v0}, Lcom/termux/app/ux/UxDialog;->selectableBg(Landroid/app/Activity;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 182
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 183
    aget-object v12, p2, v11

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    const/high16 v12, 0x41600000    # 14.0f

    const/4 v13, 0x2

    invoke-virtual {v2, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 185
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 186
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/4 v14, -0x1

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    if-eqz v3, :cond_2

    array-length v2, v3

    if-ge v11, v2, :cond_2

    aget-object v2, v3, v11

    if-eqz v2, :cond_2

    aget-object v2, v3, v11

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 189
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 190
    aget-object v12, v3, v11

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 191
    const/high16 v12, 0x41400000    # 12.0f

    const/4 v13, 0x2

    invoke-virtual {v2, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 192
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 193
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 194
    const/4 v13, 0x2

    invoke-static {v0, v13}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 195
    invoke-virtual {v7, v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    :cond_2
    if-lez v11, :cond_3

    .line 200
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 201
    invoke-virtual {v2, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 202
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, 0x1

    invoke-static {v0, v13}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v14

    const/4 v13, -0x1

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 199
    :cond_3
    const/4 v13, -0x1

    .line 204
    :goto_1
    new-instance v2, Lcom/termux/app/ux/UxDialog$3;

    move-object/from16 v12, p4

    invoke-direct {v2, v1, v12, v11}, Lcom/termux/app/ux/UxDialog$3;-><init>([Landroid/app/Dialog;Lcom/termux/app/ux/UxDialog$RowClick;I)V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v2, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, p2

    const/4 v7, -0x1

    const/4 v12, 0x1

    const/4 v13, -0x2

    goto/16 :goto_0

    .line 159
    :cond_4
    :goto_2
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 160
    const-string v3, "\uff08\u7a7a\uff09"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    const/high16 v12, 0x41600000    # 14.0f

    const/4 v13, 0x2

    invoke-virtual {v2, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 162
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 163
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v3, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 164
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 165
    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    nop

    .line 218
    :cond_5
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

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v2, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 222
    const/16 v3, 0x10

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 223
    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    invoke-static {v0, v6}, Lcom/termux/app/ux/UxDialog;->buildDialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v2

    .line 227
    if-eqz v5, :cond_6

    .line 228
    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v6

    .line 229
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 230
    new-instance v5, Lcom/termux/app/ux/UxDialog$4;

    move-object/from16 v7, p7

    invoke-direct {v5, v2, v7}, Lcom/termux/app/ux/UxDialog$4;-><init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 239
    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 227
    :cond_6
    const/4 v3, 0x0

    .line 241
    :goto_3
    if-eqz v4, :cond_7

    .line 242
    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v5

    .line 243
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    new-instance v4, Lcom/termux/app/ux/UxDialog$5;

    invoke-direct {v4, v2}, Lcom/termux/app/ux/UxDialog$5;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    invoke-static {v0, v3}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    :cond_7
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 254
    return-object v2
.end method

.method public static message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;
    .locals 9

    .line 55
    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p3, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {p3}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 57
    :goto_0
    const-string v0, "uxSurface"

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v0

    .line 58
    const-string v2, "uxDivider"

    const v3, -0x1b1b19

    invoke-static {p0, v2, v3}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v2

    .line 59
    const-string v3, "uxText"

    sget v4, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {p0, v3, v4}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v3

    .line 60
    const-string v4, "uxTextSecondary"

    sget v5, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-static {p0, v4, v5}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v4

    .line 62
    invoke-static {p0, v0, v2}, Lcom/termux/app/ux/UxDialog;->card(Landroid/app/Activity;II)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 64
    const/4 v2, 0x2

    const/4 v5, 0x1

    const/4 v6, -0x2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    .line 65
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 66
    invoke-virtual {v7, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    const/high16 v8, 0x41880000    # 17.0f

    invoke-virtual {v7, v2, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 68
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 69
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v7, v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 70
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    :cond_1
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 74
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 75
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v3, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 77
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 78
    const/4 p2, 0x0

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-virtual {v3, p2, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 79
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 80
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 81
    const/16 p1, 0x8

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p1

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 83
    :cond_2
    invoke-virtual {v0, v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    :cond_3
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxDialog;->buildDialog(Landroid/app/Activity;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object p1

    .line 89
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 90
    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 91
    const v3, 0x800015

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 92
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 93
    const/16 v1, 0x10

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 94
    invoke-virtual {v0, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    iget-object v0, p3, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 98
    invoke-static {p0, v5}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 99
    iget-object v1, p3, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    new-instance v1, Lcom/termux/app/ux/UxDialog$1;

    invoke-direct {v1, p1, p3}, Lcom/termux/app/ux/UxDialog$1;-><init>(Landroid/app/Dialog;Lcom/termux/app/ux/UxDialog$Opts;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    invoke-static {p0, v5}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    :cond_4
    iget-object v0, p3, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 114
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxDialog;->pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 115
    iget-object v1, p3, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    new-instance v1, Lcom/termux/app/ux/UxDialog$2;

    invoke-direct {v1, p1, p3}, Lcom/termux/app/ux/UxDialog$2;-><init>(Landroid/app/Dialog;Lcom/termux/app/ux/UxDialog$Opts;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxDialog;->btnLp(Landroid/app/Activity;Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {p2, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    :cond_5
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 129
    return-object p1
.end method

.method private static pillButton(Landroid/app/Activity;Z)Landroid/widget/TextView;
    .locals 8

    .line 291
    const-string v0, "uxText"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v0

    .line 292
    const-string v1, "uxSurface"

    const/4 v2, -0x1

    invoke-static {p0, v1, v2}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v1

    .line 293
    const-string v2, "uxDivider"

    const v3, -0x1b1b19

    invoke-static {p0, v2, v3}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v2

    .line 295
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 296
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 297
    const/4 v4, 0x2

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 298
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 299
    const/16 v4, 0x10

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v4

    .line 300
    const/16 v6, 0x9

    invoke-static {p0, v6}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {p0, v6}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {v3, v4, v7, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 302
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 303
    const/16 v6, 0x3e7

    invoke-static {p0, v6}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 304
    if-eqz p1, :cond_0

    .line 305
    invoke-virtual {v4, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 306
    const-string p1, "uxBg"

    sget v0, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-static {p0, p1, v0}, Lcom/termux/app/ux/UxDialog;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 308
    :cond_0
    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 309
    invoke-static {p0, v5}, Lcom/termux/app/ux/UxDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-static {v5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v4, p0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 310
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 312
    :goto_0
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 313
    return-object v3
.end method

.method private static safeDismiss(Landroid/app/Dialog;)V
    .locals 0

    .line 365
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 367
    goto :goto_0

    .line 366
    :catchall_0
    move-exception p0

    .line 368
    :goto_0
    return-void
.end method

.method private static selectableBg(Landroid/app/Activity;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 328
    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 329
    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz v1, :cond_0

    .line 331
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 334
    :cond_0
    goto :goto_0

    .line 333
    :catchall_0
    move-exception p0

    .line 335
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static themeColor(Landroid/app/Activity;Ljava/lang/String;I)I
    .locals 3

    .line 340
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 341
    if-nez p1, :cond_0

    .line 342
    return p2

    .line 344
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 345
    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 346
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 348
    iget p0, v0, Landroid/util/TypedValue;->data:I

    return p0

    .line 350
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 351
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 355
    :cond_2
    goto :goto_0

    .line 354
    :catchall_0
    move-exception p0

    .line 356
    :goto_0
    return p2
.end method
