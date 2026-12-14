.class public final Lcom/termux/app/ux/UxUpdateCard;
.super Landroid/widget/LinearLayout;
.source "UxUpdateCard.java"

# interfaces
.implements Lcom/termux/app/ux/UxDownloader$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxUpdateCard$CheckTask;
    }
.end annotation


# static fields
.field private static final API_LATEST:Ljava/lang/String; = "https://api.github.com/repos/y313191/termux-to-go/releases/latest"

.field private static final APKMIRROR_FALLBACK:Ljava/lang/String; = "https://github.com/y313191/termux-to-go/releases/latest"

.field private static final OWNER:Ljava/lang/String; = "y313191"

.field private static final REPO:Ljava/lang/String; = "termux-to-go"

.field private static final TAG:Ljava/lang/String; = "UxUpdateCard"


# instance fields
.field private actionMode:I

.field private activeTask:Lcom/termux/app/ux/UxDownloader$Task;

.field private button:Landroid/widget/TextView;

.field private checking:Z

.field private downloadUrl:Ljava/lang/String;

.field private listenerRegistered:Z

.field private progressBar:Landroid/widget/ProgressBar;

.field private progressText:Landroid/widget/TextView;

.field private remoteVersion:Ljava/lang/String;

.field private statusText:Landroid/widget/TextView;

.field private versionText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 66
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/termux/app/ux/UxUpdateCard;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 67
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 56
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->remoteVersion:Ljava/lang/String;

    .line 75
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxUpdateCard;->setOrientation(I)V

    .line 76
    invoke-direct {p0}, Lcom/termux/app/ux/UxUpdateCard;->buildUi()V

    .line 77
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxUpdateCard;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/termux/app/ux/UxUpdateCard;->onButtonClick()V

    return-void
.end method

.method static synthetic access$1002(Lcom/termux/app/ux/UxUpdateCard;I)I
    .locals 0

    .line 36
    iput p1, p0, Lcom/termux/app/ux/UxUpdateCard;->actionMode:I

    return p1
.end method

.method static synthetic access$1102(Lcom/termux/app/ux/UxUpdateCard;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->remoteVersion:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1202(Lcom/termux/app/ux/UxUpdateCard;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->downloadUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1300(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxUpdateCard;->jsonString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/termux/app/ux/UxUpdateCard;->findApkUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Ljava/lang/String;)J
    .locals 2

    .line 36
    invoke-static {p0}, Lcom/termux/app/ux/UxUpdateCard;->versionValue(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxUpdateCard;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/termux/app/ux/UxUpdateCard;->startDownload()V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-static {p0}, Lcom/termux/app/ux/UxUpdateCard;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/termux/app/ux/UxUpdateCard;->shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$502(Lcom/termux/app/ux/UxUpdateCard;Z)Z
    .locals 0

    .line 36
    iput-boolean p1, p0, Lcom/termux/app/ux/UxUpdateCard;->checking:Z

    return p1
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxUpdateCard;)Ljava/lang/String;
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/termux/app/ux/UxUpdateCard;->versionLine()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxUpdateCard;)Landroid/widget/TextView;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/termux/app/ux/UxUpdateCard;->versionText:Landroid/widget/TextView;

    return-object p0
.end method

.method private buildUi()V
    .locals 16

    .line 100
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/termux/app/ux/UxUpdateCard;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 101
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 103
    invoke-static {v1}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/termux/app/ux/UxUpdateCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 104
    invoke-virtual {v0, v2, v2, v2, v2}, Lcom/termux/app/ux/UxUpdateCard;->setPadding(IIII)V

    .line 107
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 108
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 109
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 110
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Lcom/termux/app/ux/UxUpdateCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 114
    const-string v7, "\u68c0\u67e5\u66f4\u65b0"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    const/high16 v8, 0x41880000    # 17.0f

    const/4 v9, 0x2

    invoke-virtual {v4, v9, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 116
    invoke-direct {v0}, Lcom/termux/app/ux/UxUpdateCard;->textMain()I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 117
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 118
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v3, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 121
    invoke-static {}, Lcom/termux/app/ux/UxUpdateVersion;->get()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v4, v9, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 123
    invoke-direct {v0}, Lcom/termux/app/ux/UxUpdateCard;->textMain()I

    move-result v10

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 124
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->bodyFace()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 125
    invoke-static {v4}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 126
    const/16 v10, 0x11

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 127
    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v1, v11}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x40400000    # 3.0f

    invoke-static {v1, v13}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v14

    .line 128
    invoke-static {v1, v11}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v1, v13}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v10

    .line 127
    invoke-virtual {v4, v12, v14, v15, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 129
    invoke-static {v1, v3}, Lcom/termux/app/ux/UxTokens;->pill(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 130
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->versionText:Landroid/widget/TextView;

    .line 134
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->versionText:Landroid/widget/TextView;

    invoke-direct {v0}, Lcom/termux/app/ux/UxUpdateCard;->versionLine()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->versionText:Landroid/widget/TextView;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v2, v9, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 136
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->versionText:Landroid/widget/TextView;

    invoke-direct {v0}, Lcom/termux/app/ux/UxUpdateCard;->textMain()I

    move-result v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 137
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->versionText:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->bodyFace()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 138
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->versionText:Landroid/widget/TextView;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 139
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 141
    invoke-static {v1, v11}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 142
    iget-object v10, v0, Lcom/termux/app/ux/UxUpdateCard;->versionText:Landroid/widget/TextView;

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->versionText:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxUpdateCard;->addView(Landroid/view/View;)V

    .line 145
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    .line 146
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    const-string v10, "\u70b9\u51fb\u68c0\u67e5\u662f\u5426\u6709\u65b0\u7248\u672c"

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    invoke-virtual {v2, v9, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 148
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    invoke-direct {v0}, Lcom/termux/app/ux/UxUpdateCard;->textDim()I

    move-result v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 149
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->bodyFace()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 150
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 152
    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v1, v10}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 153
    iget-object v10, v0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxUpdateCard;->addView(Landroid/view/View;)V

    .line 157
    new-instance v2, Landroid/widget/ProgressBar;

    const/4 v10, 0x0

    const v12, 0x1010078

    invoke-direct {v2, v1, v10, v12}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    .line 158
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    const/16 v10, 0x64

    invoke-virtual {v2, v10}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 159
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 160
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    sget v3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 161
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    sget v3, Lcom/termux/app/ux/UxTokens;->TRACK:I

    .line 162
    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    .line 161
    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 163
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 164
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 166
    invoke-static {v1, v11}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 167
    iget-object v10, v0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v10, v2}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxUpdateCard;->addView(Landroid/view/View;)V

    .line 170
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    .line 171
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    invoke-virtual {v2, v9, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 172
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    invoke-direct {v0}, Lcom/termux/app/ux/UxUpdateCard;->textDim()I

    move-result v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 173
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->bodyFace()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 174
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 175
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 176
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 178
    invoke-static {v1, v13}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 179
    iget-object v3, v0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxUpdateCard;->addView(Landroid/view/View;)V

    .line 182
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    .line 183
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    invoke-virtual {v2, v9, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 185
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    invoke-direct {v0}, Lcom/termux/app/ux/UxUpdateCard;->buttonFg()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 186
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v5, 0x1

    invoke-virtual {v2, v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 187
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 188
    iget-object v2, v0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    invoke-direct {v0}, Lcom/termux/app/ux/UxUpdateCard;->buttonBg()I

    move-result v3

    const/16 v5, 0x3e7

    invoke-static {v1, v3, v5}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 189
    invoke-static {v1, v8}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 190
    iget-object v3, v0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    div-int/lit8 v5, v2, 0x2

    invoke-virtual {v3, v2, v5, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 191
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 193
    invoke-static {v1, v4}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 194
    iget-object v1, v0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    iget-object v1, v0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    new-instance v2, Lcom/termux/app/ux/UxUpdateCard$1;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxUpdateCard$1;-><init>(Lcom/termux/app/ux/UxUpdateCard;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 201
    iget-object v1, v0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxUpdateCard;->addView(Landroid/view/View;)V

    .line 202
    return-void
.end method

.method private buttonBg()I
    .locals 1

    .line 297
    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    return v0
.end method

.method private buttonFg()I
    .locals 1

    .line 301
    sget v0, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    return v0
.end method

.method private checkUpdate()V
    .locals 3

    .line 345
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v0

    invoke-virtual {p0}, Lcom/termux/app/ux/UxUpdateCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxLocalProxy;->start(Landroid/content/Context;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 347
    goto :goto_0

    .line 346
    :catchall_0
    move-exception v0

    .line 348
    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxUpdateCard;->checking:Z

    .line 349
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 350
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    const-string v2, "\u68c0\u67e5\u4e2d\u2026"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    const-string v2, "\u6b63\u5728\u8fde\u63a5 GitHub\u2026"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 352
    new-instance v0, Lcom/termux/app/ux/UxUpdateCard$CheckTask;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/termux/app/ux/UxUpdateCard$CheckTask;-><init>(Lcom/termux/app/ux/UxUpdateCard;Lcom/termux/app/ux/UxUpdateCard$1;)V

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxUpdateCard$CheckTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 353
    return-void
.end method

.method private confirmDownload()V
    .locals 5

    .line 356
    new-instance v0, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {v0}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 357
    const-string v1, "\u4e0b\u8f7d\u5b89\u88c5"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 358
    const-string v1, "\u53d6\u6d88"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 359
    new-instance v1, Lcom/termux/app/ux/UxUpdateCard$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxUpdateCard$2;-><init>(Lcom/termux/app/ux/UxUpdateCard;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 365
    invoke-virtual {p0}, Lcom/termux/app/ux/UxUpdateCard;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u73b0\u65b0\u7248\u672c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxUpdateCard;->remoteVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5f53\u524d "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 366
    invoke-static {}, Lcom/termux/app/ux/UxUpdateVersion;->get()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff0c\u662f\u5426\u4e0b\u8f7d\u5e76\u5b89\u88c5 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/termux/app/ux/UxUpdateCard;->remoteVersion:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff1f\n\u4e0b\u8f7d\u7ecf\u5185\u7f6e\u6d4f\u89c8\u5668\u4e0b\u8f7d\u5668\uff08\u8d70\u4ee3\u7406 / hosts\uff09\uff0c\u5b8c\u6210\u540e\u81ea\u52a8\u5524\u8d77\u5b89\u88c5\u3002"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 365
    invoke-static {v1, v2, v3, v0}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 369
    return-void
.end method

.method private static findApkUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 542
    nop

    .line 543
    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, v1

    .line 545
    :goto_0
    const-string v3, "\"name\""

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    .line 546
    const-string v4, "\"browser_download_url\""

    invoke-virtual {p0, v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 547
    if-gez v3, :cond_0

    if-gez v0, :cond_0

    .line 548
    nop

    .line 561
    return-object v1

    .line 550
    :cond_0
    if-ltz v3, :cond_2

    if-ltz v0, :cond_1

    if-ge v3, v0, :cond_2

    .line 551
    :cond_1
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "name"

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxUpdateCard;->jsonString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 552
    add-int/lit8 v3, v3, 0x6

    move v0, v3

    goto :goto_1

    .line 554
    :cond_2
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "browser_download_url"

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxUpdateCard;->jsonString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 555
    if-eqz v3, :cond_3

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".apk"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 556
    return-object v3

    .line 558
    :cond_3
    add-int/lit8 v0, v0, 0x16

    .line 560
    :goto_1
    goto :goto_0
.end method

.method private static httpGet(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 464
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxUpdateCard;->httpGetVia(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 465
    :catchall_0
    move-exception v0

    .line 466
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxUpdateCard;->httpGetVia(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static httpGetVia(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 471
    nop

    .line 473
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 474
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxDownloader;->openProxied(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    move-object v0, p0

    goto :goto_0

    .line 476
    :cond_0
    new-instance p1, Ljava/net/URL;

    invoke-direct {p1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 477
    const/16 p1, 0x2ee0

    :try_start_1
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 478
    const/16 p1, 0x4e20

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, p0

    .line 480
    :goto_0
    :try_start_2
    const-string p0, "GET"

    invoke-virtual {v0, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 481
    const-string p0, "Accept"

    const-string p1, "application/vnd.github+json"

    invoke-virtual {v0, p0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    .line 483
    const/16 p1, 0xc8

    if-lt p0, p1, :cond_2

    const/16 p1, 0x12c

    if-ge p0, p1, :cond_2

    .line 486
    new-instance p0, Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 487
    invoke-static {p0}, Lcom/termux/app/ux/UxUpdateCard;->readAll(Ljava/io/InputStream;)[B

    move-result-object p1

    .line 488
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 489
    new-instance p0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 491
    if-eqz v0, :cond_1

    .line 492
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 489
    :cond_1
    return-object p0

    .line 484
    :cond_2
    :try_start_3
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 491
    :catchall_0
    move-exception p1

    move-object v0, p0

    move-object p0, p1

    goto :goto_1

    :catchall_1
    move-exception p0

    :goto_1
    if-eqz v0, :cond_3

    .line 492
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 494
    :cond_3
    throw p0
.end method

.method private static humanSize(J)Ljava/lang/String;
    .locals 4

    .line 450
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 451
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 453
    :cond_0
    const-wide/32 v2, 0x100000

    cmp-long v2, p0, v2

    if-gez v2, :cond_1

    .line 454
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-long/2addr p0, v0

    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " KB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 456
    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static jsonString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 509
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 510
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 511
    const/4 v1, 0x0

    if-gez v0, :cond_0

    .line 512
    return-object v1

    .line 514
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    const/16 p1, 0x3a

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    .line 515
    if-gez p1, :cond_1

    .line 516
    return-object v1

    .line 518
    :cond_1
    add-int/lit8 p1, p1, 0x1

    .line 519
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_2

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 520
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 522
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_7

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x22

    if-eq v0, v2, :cond_3

    goto :goto_2

    .line 525
    :cond_3
    add-int/lit8 p1, p1, 0x1

    move v0, p1

    .line 526
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_6

    .line 527
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 528
    const/16 v4, 0x5c

    if-ne v3, v4, :cond_4

    .line 529
    add-int/lit8 v0, v0, 0x2

    .line 530
    goto :goto_1

    .line 532
    :cond_4
    if-ne v3, v2, :cond_5

    .line 533
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 535
    :cond_5
    add-int/lit8 v0, v0, 0x1

    .line 536
    goto :goto_1

    .line 537
    :cond_6
    return-object v1

    .line 523
    :cond_7
    :goto_2
    return-object v1
.end method

.method private onButtonClick()V
    .locals 2

    .line 307
    iget-boolean v0, p0, Lcom/termux/app/ux/UxUpdateCard;->checking:Z

    if-eqz v0, :cond_0

    .line 308
    return-void

    .line 310
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    iget v0, v0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    iget v0, v0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-nez v0, :cond_2

    .line 313
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-static {v0}, Lcom/termux/app/ux/UxDownloader;->cancel(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 314
    return-void

    .line 316
    :cond_2
    iget v0, p0, Lcom/termux/app/ux/UxUpdateCard;->actionMode:I

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->downloadUrl:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 317
    invoke-direct {p0}, Lcom/termux/app/ux/UxUpdateCard;->confirmDownload()V

    goto :goto_0

    .line 318
    :cond_3
    iget v0, p0, Lcom/termux/app/ux/UxUpdateCard;->actionMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    .line 319
    invoke-direct {p0}, Lcom/termux/app/ux/UxUpdateCard;->openReleasePage()V

    goto :goto_0

    .line 321
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxUpdateCard;->checkUpdate()V

    .line 323
    :goto_0
    return-void
.end method

.method private openReleasePage()V
    .locals 4

    .line 328
    const-string v0, "https://github.com/y313191/termux-to-go/releases/latest"

    :try_start_0
    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->requestOpenUrl(Ljava/lang/String;)V

    .line 329
    invoke-virtual {p0}, Lcom/termux/app/ux/UxUpdateCard;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxShellActivity;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 339
    goto :goto_0

    .line 330
    :catchall_0
    move-exception v1

    .line 333
    :try_start_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 334
    const/high16 v0, 0x10000000

    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 335
    invoke-virtual {p0}, Lcom/termux/app/ux/UxUpdateCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 338
    goto :goto_0

    .line 336
    :catchall_1
    move-exception v0

    .line 337
    invoke-virtual {p0}, Lcom/termux/app/ux/UxUpdateCard;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6253\u5f00\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Lcom/termux/app/ux/UxUpdateCard;->shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 340
    :goto_0
    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 498
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 499
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 501
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 502
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 504
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static shortMsg(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    .line 630
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 631
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 632
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 634
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x50

    if-le p0, v1, :cond_2

    .line 635
    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 637
    :cond_2
    return-object v0
.end method

.method private showProgress(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 4

    .line 433
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 434
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 435
    invoke-virtual {p1}, Lcom/termux/app/ux/UxDownloader$Task;->percent()I

    move-result v0

    .line 436
    if-ltz v0, :cond_0

    .line 437
    iget-object v2, p0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 438
    iget-object v1, p0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 439
    iget-object v1, p0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "% \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxUpdateCard;->humanSize(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " / "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p1, Lcom/termux/app/ux/UxDownloader$Task;->total:J

    .line 440
    invoke-static {v2, v3}, Lcom/termux/app/ux/UxUpdateCard;->humanSize(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 439
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 442
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 443
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    iget-wide v1, p1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxUpdateCard;->humanSize(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 446
    :goto_0
    goto :goto_1

    .line 445
    :catchall_0
    move-exception p1

    .line 447
    :goto_1
    return-void
.end method

.method private startDownload()V
    .locals 4

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "termux-to-go-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxUpdateCard;->remoteVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".apk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 373
    invoke-virtual {p0}, Lcom/termux/app/ux/UxUpdateCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxUpdateCard;->downloadUrl:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v1, v2, v0, v3}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    .line 375
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    const-string v1, "\u53d6\u6d88\u4e0b\u8f7d"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 377
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4e0b\u8f7d\u4e2d\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxUpdateCard;->remoteVersion:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 378
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxUpdateCard;->showProgress(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 379
    return-void
.end method

.method private syncFromActiveTask()V
    .locals 2

    .line 421
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    if-nez v0, :cond_0

    .line 422
    return-void

    .line 424
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    iget v0, v0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    iget v0, v0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-nez v0, :cond_1

    goto :goto_0

    .line 427
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxUpdateCard;->onState(Lcom/termux/app/ux/UxDownloader$Task;)V

    goto :goto_1

    .line 425
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxUpdateCard;->showProgress(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 429
    :goto_1
    return-void
.end method

.method private textDim()I
    .locals 1

    .line 293
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    return v0
.end method

.method private textMain()I
    .locals 1

    .line 289
    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    return v0
.end method

.method private versionLine()Ljava/lang/String;
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->remoteVersion:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5f53\u524d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/UxUpdateVersion;->get()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   \u2192   \u6700\u65b0 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxUpdateCard;->remoteVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 208
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5f53\u524d\u7248\u672c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/UxUpdateVersion;->get()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static versionValue(Ljava/lang/String;)J
    .locals 8

    .line 220
    const-wide/16 v0, -0x1

    if-nez p0, :cond_0

    .line 221
    return-wide v0

    .line 223
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 225
    const-string v2, "-v"

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    .line 227
    const/4 v3, 0x1

    if-ltz v2, :cond_1

    .line 228
    add-int/lit8 v2, v2, 0x2

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 229
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v4, "v"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 230
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 232
    :cond_2
    nop

    .line 236
    :goto_0
    nop

    .line 237
    const/16 v2, 0x2e

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 238
    const/16 v4, 0x39

    const/16 v5, 0x30

    const/4 v6, 0x0

    if-ltz v2, :cond_5

    .line 240
    :try_start_0
    invoke-virtual {p0, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1

    .line 243
    nop

    .line 244
    add-int/2addr v2, v3

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 246
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 247
    move v2, v6

    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 248
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 249
    if-lt v3, v5, :cond_3

    if-gt v3, v4, :cond_3

    .line 250
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 247
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 255
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_4

    .line 256
    goto :goto_2

    .line 259
    :cond_4
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 262
    move v6, p0

    goto :goto_2

    .line 260
    :catch_0
    move-exception p0

    .line 261
    nop

    .line 264
    :goto_2
    goto :goto_4

    .line 241
    :catch_1
    move-exception p0

    .line 242
    return-wide v0

    .line 266
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 267
    move v3, v6

    :goto_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v3, v7, :cond_6

    .line 268
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 269
    if-lt v7, v5, :cond_6

    if-gt v7, v4, :cond_6

    .line 270
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 267
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 275
    :cond_6
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_7

    .line 276
    return-wide v0

    .line 279
    :cond_7
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    .line 282
    nop

    .line 284
    :goto_4
    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    int-to-long v2, v6

    add-long/2addr v0, v2

    return-wide v0

    .line 280
    :catch_2
    move-exception p0

    .line 281
    return-wide v0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    .line 81
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 82
    invoke-static {p0}, Lcom/termux/app/ux/UxDownloader;->addListener(Lcom/termux/app/ux/UxDownloader$Listener;)V

    .line 83
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxUpdateCard;->listenerRegistered:Z

    .line 85
    invoke-direct {p0}, Lcom/termux/app/ux/UxUpdateCard;->syncFromActiveTask()V

    .line 86
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 90
    iget-boolean v0, p0, Lcom/termux/app/ux/UxUpdateCard;->listenerRegistered:Z

    if-eqz v0, :cond_0

    .line 91
    invoke-static {p0}, Lcom/termux/app/ux/UxDownloader;->removeListener(Lcom/termux/app/ux/UxDownloader$Listener;)V

    .line 92
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxUpdateCard;->listenerRegistered:Z

    .line 94
    :cond_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 95
    return-void
.end method

.method public onProgress(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 1

    .line 385
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    if-ne p1, v0, :cond_0

    .line 386
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxUpdateCard;->showProgress(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 388
    :cond_0
    return-void
.end method

.method public onState(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 5

    .line 392
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->activeTask:Lcom/termux/app/ux/UxDownloader$Task;

    if-eq p1, v0, :cond_0

    .line 393
    return-void

    .line 395
    :cond_0
    iget v0, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 396
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 397
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u4e0b\u8f7d\u5b8c\u6210 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p1, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxUpdateCard;->humanSize(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 398
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    const-string v0, "\u4e0b\u8f7d\u5b8c\u6210\uff0c\u51c6\u5907\u5b89\u88c5\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 399
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    const-string v0, "\u91cd\u65b0\u5b89\u88c5"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 400
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    goto/16 :goto_1

    .line 401
    :cond_1
    iget v0, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v1, 0x3

    const/16 v3, 0x8

    if-ne v0, v1, :cond_3

    .line 402
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 403
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 404
    iget-object v0, p0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u4e0b\u8f7d\u5931\u8d25\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Lcom/termux/app/ux/UxDownloader$Task;->error:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string p1, "\u672a\u77e5\u9519\u8bef"

    goto :goto_0

    :cond_2
    iget-object p1, p1, Lcom/termux/app/ux/UxDownloader$Task;->error:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    const-string v0, "\u91cd\u8bd5\u4e0b\u8f7d"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 406
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    goto :goto_1

    .line 407
    :cond_3
    iget v0, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_4

    .line 408
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 409
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->progressText:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 410
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    const-string v0, "\u5df2\u53d6\u6d88\u4e0b\u8f7d"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 411
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    const-string v0, "\u91cd\u65b0\u4e0b\u8f7d"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 412
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    goto :goto_1

    .line 413
    :cond_4
    iget p1, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-ne p1, v2, :cond_5

    .line 414
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->statusText:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4e0b\u8f7d\u4e2d\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxUpdateCard;->remoteVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 415
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    const-string v0, "\u53d6\u6d88\u4e0b\u8f7d"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 416
    iget-object p1, p0, Lcom/termux/app/ux/UxUpdateCard;->button:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 418
    :cond_5
    :goto_1
    return-void
.end method
