.class public Lcom/termux/app/ux/UxSshView;
.super Ljava/lang/Object;
.source "UxSshView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxSshView$Host;
    }
.end annotation


# static fields
.field private static final AUTH_KEY:Ljava/lang/String; = "key"

.field private static final AUTH_PWD:Ljava/lang/String; = "pwd"

.field private static final KEY_HOSTS:Ljava/lang/String; = "hosts"

.field private static final PREFS:Ljava/lang/String; = "uxssh"


# instance fields
.field private accent:I

.field private final act:Lcom/termux/app/ux/UxShellActivity;

.field private auth:Ljava/lang/String;

.field private cancelBtn:Landroid/widget/TextView;

.field private cardBg:I

.field private chipKey:Landroid/widget/TextView;

.field private chipPwd:Landroid/widget/TextView;

.field private content:Landroid/widget/LinearLayout;

.field private editingId:Ljava/lang/String;

.field private emptyHint:Landroid/widget/TextView;

.field private formCard:Landroid/widget/LinearLayout;

.field private formTitle:Landroid/widget/TextView;

.field private hostEt:Landroid/widget/EditText;

.field private final hosts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxSshView$Host;",
            ">;"
        }
    .end annotation
.end field

.field private inputBg:I

.field private keyEt:Landroid/widget/EditText;

.field private keyLabel:Landroid/widget/TextView;

.field private listBox:Landroid/widget/LinearLayout;

.field private nameEt:Landroid/widget/EditText;

.field private pageBg:I

.field private passEt:Landroid/widget/EditText;

.field private passLabel:Landroid/widget/TextView;

.field private portEt:Landroid/widget/EditText;

.field private saveBtn:Landroid/widget/TextView;

.field private scroll:Landroid/widget/ScrollView;

.field private stroke:I

.field private textDim:I

.field private textMain:I

.field private userEt:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxSshView;->hosts:Ljava/util/List;

    .line 75
    const-string v0, "pwd"

    iput-object v0, p0, Lcom/termux/app/ux/UxSshView;->auth:Ljava/lang/String;

    .line 87
    iput-object p1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    .line 88
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->build()V

    .line 89
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->openForm(Lcom/termux/app/ux/UxSshView$Host;)V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxSshView;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->setAuth(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxSshView;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->persist()V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxSshView;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->renderList()V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxSshView;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxSshView;Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxSshView;->probe(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->launch(Lcom/termux/app/ux/UxSshView$Host;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;ILjava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxSshView;->unreachable(Lcom/termux/app/ux/UxSshView$Host;ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxSshView;)Lcom/termux/app/ux/UxShellActivity;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    return-object p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxSshView;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->closeForm()V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxSshView;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->saveForm()V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxSshView;)Landroid/widget/LinearLayout;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxSshView;)Landroid/widget/ScrollView;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/termux/app/ux/UxSshView;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->connect(Lcom/termux/app/ux/UxSshView$Host;)V

    return-void
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->hostMenu(Lcom/termux/app/ux/UxSshView$Host;)V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->testConnection(Lcom/termux/app/ux/UxSshView$Host;)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxSshView;)Ljava/util/List;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/termux/app/ux/UxSshView;->hosts:Ljava/util/List;

    return-object p0
.end method

.method private build()V
    .locals 14

    .line 113
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->resolveTheme()V

    .line 115
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSshView;->scroll:Landroid/widget/ScrollView;

    .line 116
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->scroll:Landroid/widget/ScrollView;

    iget v1, p0, Lcom/termux/app/ux/UxSshView;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 117
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 118
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->scroll:Landroid/widget/ScrollView;

    const-string v2, "ux_ssh_view"

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 120
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSshView;->content:Landroid/widget/LinearLayout;

    .line 121
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 122
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->content:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 123
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->scroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 127
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 128
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v3

    const/high16 v7, 0x41b00000    # 22.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v7

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v2

    invoke-virtual {v0, v3, v7, v8, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 129
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 130
    const-string v3, "SSH \u7ec8\u7aef"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 132
    const-string v3, "sans-serif"

    invoke-static {v3, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 133
    iget v3, p0, Lcom/termux/app/ux/UxSshView;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 134
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 135
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 137
    const-string v3, "\u4fdd\u5b58\u5e38\u7528\u4e3b\u673a\uff0c\u4e00\u952e\u767b\u5f55"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 139
    iget v3, p0, Lcom/termux/app/ux/UxSshView;->textDim:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 140
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/4 v11, 0x3

    move-object v7, p0

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    iget-object v2, v7, Lcom/termux/app/ux/UxSshView;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    const-string v0, "\u5df2\u4fdd\u5b58\u7684\u4e3b\u673a"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSshView;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 145
    iget-object v2, v7, Lcom/termux/app/ux/UxSshView;->content:Landroid/widget/LinearLayout;

    const/4 v12, 0x4

    const/4 v13, 0x6

    const/4 v10, 0x4

    const/16 v11, 0x10

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v7, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v7, Lcom/termux/app/ux/UxSshView;->listBox:Landroid/widget/LinearLayout;

    .line 148
    iget-object v0, v7, Lcom/termux/app/ux/UxSshView;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 149
    iget-object v0, v7, Lcom/termux/app/ux/UxSshView;->content:Landroid/widget/LinearLayout;

    iget-object v2, v7, Lcom/termux/app/ux/UxSshView;->listBox:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, v7, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v7, Lcom/termux/app/ux/UxSshView;->emptyHint:Landroid/widget/TextView;

    .line 152
    iget-object v0, v7, Lcom/termux/app/ux/UxSshView;->emptyHint:Landroid/widget/TextView;

    const-string v2, "\u8fd8\u6ca1\u6709\u4fdd\u5b58\u7684\u4e3b\u673a\uff0c\u70b9\u4e0b\u9762\u7684\u6309\u94ae\u6dfb\u52a0"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 153
    iget-object v0, v7, Lcom/termux/app/ux/UxSshView;->emptyHint:Landroid/widget/TextView;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 154
    iget-object v0, v7, Lcom/termux/app/ux/UxSshView;->emptyHint:Landroid/widget/TextView;

    iget v2, v7, Lcom/termux/app/ux/UxSshView;->textDim:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 155
    iget-object v0, v7, Lcom/termux/app/ux/UxSshView;->emptyHint:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 156
    iget-object v0, v7, Lcom/termux/app/ux/UxSshView;->emptyHint:Landroid/widget/TextView;

    iget v3, v7, Lcom/termux/app/ux/UxSshView;->cardBg:I

    const/16 v4, 0x10

    iget v6, v7, Lcom/termux/app/ux/UxSshView;->stroke:I

    invoke-direct {p0, v3, v4, v1, v6}, Lcom/termux/app/ux/UxSshView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 157
    iget-object v0, v7, Lcom/termux/app/ux/UxSshView;->emptyHint:Landroid/widget/TextView;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v4

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v8

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v9

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v6

    invoke-virtual {v0, v4, v8, v9, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 158
    iget-object v0, v7, Lcom/termux/app/ux/UxSshView;->content:Landroid/widget/LinearLayout;

    iget-object v4, v7, Lcom/termux/app/ux/UxSshView;->emptyHint:Landroid/widget/TextView;

    const/4 v12, 0x0

    const/16 v13, 0xa

    const/4 v8, -0x1

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/16 v11, 0x8

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    new-instance v0, Landroid/widget/TextView;

    iget-object v4, v7, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 162
    const-string v4, "\uff0b  \u65b0\u5efa SSH \u4e3b\u673a"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 163
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 164
    const-string v3, "sans-serif-medium"

    invoke-static {v3, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 165
    iget v3, v7, Lcom/termux/app/ux/UxSshView;->accent:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 166
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 167
    invoke-virtual {v0, v5, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 168
    iget v2, v7, Lcom/termux/app/ux/UxSshView;->cardBg:I

    const/16 v3, 0xe

    iget v4, v7, Lcom/termux/app/ux/UxSshView;->stroke:I

    invoke-direct {p0, v2, v3, v1, v4}, Lcom/termux/app/ux/UxSshView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/high16 v2, 0x33000000

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxSshView;->ripple(Landroid/graphics/drawable/GradientDrawable;I)Landroid/graphics/drawable/RippleDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 169
    new-instance v1, Lcom/termux/app/ux/UxSshView$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSshView$1;-><init>(Lcom/termux/app/ux/UxSshView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 174
    iget-object v1, v7, Lcom/termux/app/ux/UxSshView;->content:Landroid/widget/LinearLayout;

    const/high16 v2, 0x42300000    # 44.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v9

    const/4 v13, 0x0

    const/16 v11, 0xe

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->buildForm()V

    .line 178
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->reload()V

    .line 179
    return-void
.end method

.method private buildForm()V
    .locals 15

    .line 182
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    .line 183
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 184
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    iget v2, p0, Lcom/termux/app/ux/UxSshView;->cardBg:I

    const/16 v3, 0x10

    iget v4, p0, Lcom/termux/app/ux/UxSshView;->stroke:I

    invoke-direct {p0, v2, v3, v7, v4}, Lcom/termux/app/ux/UxSshView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 185
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v2

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v3

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v4

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 186
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 188
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView;->formTitle:Landroid/widget/TextView;

    .line 189
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formTitle:Landroid/widget/TextView;

    const-string v2, "\u65b0\u5efa\u4e3b\u673a"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formTitle:Landroid/widget/TextView;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 191
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formTitle:Landroid/widget/TextView;

    const-string v2, "sans-serif"

    invoke-static {v2, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 192
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formTitle:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxSshView;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 193
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->formTitle:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    const-string v1, "\u540d\u79f0\uff08\u53ef\u7559\u7a7a\uff09"

    const/4 v9, 0x0

    invoke-direct {p0, v1, v7, v9}, Lcom/termux/app/ux/UxSshView;->field(Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView;->nameEt:Landroid/widget/EditText;

    .line 196
    iget-object v10, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    const-string v1, "\u540d\u79f0"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0xc

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 197
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->nameEt:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 199
    const-string v1, "192.168.10.2"

    invoke-direct {p0, v1, v7, v9}, Lcom/termux/app/ux/UxSshView;->field(Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView;->hostEt:Landroid/widget/EditText;

    .line 200
    const-string v1, "22"

    const/4 v2, 0x2

    invoke-direct {p0, v1, v2, v9}, Lcom/termux/app/ux/UxSshView;->field(Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView;->portEt:Landroid/widget/EditText;

    .line 201
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 204
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 205
    const-string v3, "\u4e3b\u673a / IP"

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v11, -0x2

    invoke-direct {v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->hostEt:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 208
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 209
    const-string v4, "\u7aef\u53e3"

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSshView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    iget-object v4, p0, Lcom/termux/app/ux/UxSshView;->portEt:Landroid/widget/EditText;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 212
    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 213
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 215
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 216
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 217
    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    const-string v1, "root"

    invoke-direct {p0, v1, v7, v9}, Lcom/termux/app/ux/UxSshView;->field(Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView;->userEt:Landroid/widget/EditText;

    .line 221
    iget-object v13, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    const-string v1, "\u7528\u6237\u540d"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v14

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0xc

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->userEt:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    iget-object v13, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    const-string v1, "\u8ba4\u8bc1\u65b9\u5f0f"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v14

    const/4 v6, 0x6

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v4, 0xe

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 226
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 227
    iget v2, p0, Lcom/termux/app/ux/UxSshView;->inputBg:I

    const/16 v3, 0xc

    invoke-direct {p0, v2, v3, v9, v9}, Lcom/termux/app/ux/UxSshView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 228
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v2

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 229
    const-string v2, "\u5bc6\u7801"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/termux/app/ux/UxSshView;->chipPwd:Landroid/widget/TextView;

    .line 230
    const-string v3, "\u5bc6\u94a5"

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/termux/app/ux/UxSshView;->chipKey:Landroid/widget/TextView;

    .line 231
    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->chipPwd:Landroid/widget/TextView;

    new-instance v4, Lcom/termux/app/ux/UxSshView$2;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxSshView$2;-><init>(Lcom/termux/app/ux/UxSshView;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 236
    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->chipKey:Landroid/widget/TextView;

    new-instance v4, Lcom/termux/app/ux/UxSshView$3;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxSshView$3;-><init>(Lcom/termux/app/ux/UxSshView;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->chipPwd:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42080000    # 34.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v6

    invoke-direct {v4, v9, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->chipKey:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v5

    invoke-direct {v4, v9, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    const-string v1, "password"

    const/16 v3, 0x81

    invoke-direct {p0, v1, v3, v9}, Lcom/termux/app/ux/UxSshView;->field(Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView;->passEt:Landroid/widget/EditText;

    .line 246
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView;->passLabel:Landroid/widget/TextView;

    .line 247
    iget-object v13, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    iget-object v14, p0, Lcom/termux/app/ux/UxSshView;->passLabel:Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0xc

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->passEt:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    const-string v1, "$HOME/.ssh/id_ed25519"

    invoke-direct {p0, v1, v7, v9}, Lcom/termux/app/ux/UxSshView;->field(Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView;->keyEt:Landroid/widget/EditText;

    .line 251
    const-string v1, "\u79c1\u94a5\u8def\u5f84"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView;->keyLabel:Landroid/widget/TextView;

    .line 252
    iget-object v13, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    iget-object v14, p0, Lcom/termux/app/ux/UxSshView;->keyLabel:Landroid/widget/TextView;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->keyEt:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    new-instance v13, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v13, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 256
    const-string v1, "\u5bc6\u7801\u53ea\u4fdd\u5b58\u5728\u672c\u673a\u5e94\u7528\u79c1\u6709\u76ee\u5f55\uff1b\u9996\u6b21\u8fde\u63a5\u4f1a\u81ea\u52a8\u5b89\u88c5 sshpass \u5b9e\u73b0\u514d\u8f93\u5165\u767b\u5f55\u3002"

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 258
    iget v1, p0, Lcom/termux/app/ux/UxSshView;->textDim:I

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 259
    iget-object v14, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    const/4 v6, 0x0

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v4, 0xa

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v14, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 261
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 262
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 263
    iget v2, p0, Lcom/termux/app/ux/UxSshView;->stroke:I

    iget v3, p0, Lcom/termux/app/ux/UxSshView;->textMain:I

    const-string v4, "\u53d6\u6d88"

    invoke-direct {p0, v4, v2, v3, v9}, Lcom/termux/app/ux/UxSshView;->pill(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/termux/app/ux/UxSshView;->cancelBtn:Landroid/widget/TextView;

    .line 264
    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->cancelBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/termux/app/ux/UxSshView$4;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxSshView$4;-><init>(Lcom/termux/app/ux/UxSshView;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 269
    const-string v2, "\u4fdd\u5b58"

    iget v3, p0, Lcom/termux/app/ux/UxSshView;->accent:I

    invoke-direct {p0, v2, v3, v10, v7}, Lcom/termux/app/ux/UxSshView;->pill(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/termux/app/ux/UxSshView;->saveBtn:Landroid/widget/TextView;

    .line 270
    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->saveBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/termux/app/ux/UxSshView$5;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxSshView$5;-><init>(Lcom/termux/app/ux/UxSshView;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 275
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42300000    # 44.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v4

    invoke-direct {v2, v9, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 276
    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 277
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 278
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v3

    invoke-direct {v4, v9, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 279
    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 280
    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->cancelBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 281
    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->saveBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 284
    iget-object v7, p0, Lcom/termux/app/ux/UxSshView;->content:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0xc

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    const-string v1, "pwd"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->setAuth(Ljava/lang/String;)V

    .line 286
    return-void
.end method

.method private chip(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 817
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 818
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 819
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 820
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 821
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 822
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 823
    return-object v0
.end method

.method private closeForm()V
    .locals 2

    .line 311
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 312
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxSshView;->editingId:Ljava/lang/String;

    .line 313
    return-void
.end method

.method private connect(Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 3

    .line 500
    iget-object v0, p1, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 504
    :cond_0
    iget-object v0, p1, Lcom/termux/app/ux/UxSshView$Host;->port:Ljava/lang/String;

    const/16 v1, 0x16

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxSshView;->parseInt(Ljava/lang/String;I)I

    move-result v0

    .line 505
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6b63\u5728\u68c0\u6d4b "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->toast(Ljava/lang/String;)V

    .line 506
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxSshView$11;

    invoke-direct {v2, p0, p1, v0}, Lcom/termux/app/ux/UxSshView$11;-><init>(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 519
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 520
    return-void

    .line 501
    :cond_1
    :goto_0
    const-string p1, "\u4e3b\u673a\u5730\u5740\u4e3a\u7a7a"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->toast(Ljava/lang/String;)V

    .line 502
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 869
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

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

.method private field(Ljava/lang/String;IZ)Landroid/widget/EditText;
    .locals 3

    .line 781
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 782
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 783
    iget p1, p0, Lcom/termux/app/ux/UxSshView;->textDim:I

    const/16 v1, 0xcc

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/UxSshView;->withAlpha(II)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 784
    iget p1, p0, Lcom/termux/app/ux/UxSshView;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 785
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 786
    xor-int/lit8 p1, p3, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 787
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 788
    iget p1, p0, Lcom/termux/app/ux/UxSshView;->inputBg:I

    const/16 p2, 0xc

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3, p3}, Lcom/termux/app/ux/UxSshView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 789
    const/high16 p1, 0x41400000    # 12.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result p2

    const/high16 v1, 0x41300000    # 11.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result p1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v1

    invoke-virtual {v0, p2, v2, p1, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 790
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setIncludeFontPadding(Z)V

    .line 791
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 p3, -0x2

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 792
    const/high16 p2, 0x40000000    # 2.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 793
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 794
    return-object v0
.end method

.method private hostCard(Lcom/termux/app/ux/UxSshView$Host;)Landroid/view/View;
    .locals 14

    .line 413
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 414
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 415
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 416
    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v7

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 417
    iget v4, p0, Lcom/termux/app/ux/UxSshView;->cardBg:I

    iget v5, p0, Lcom/termux/app/ux/UxSshView;->stroke:I

    const/4 v6, 0x1

    invoke-direct {p0, v4, v2, v6, v5}, Lcom/termux/app/ux/UxSshView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/high16 v4, 0x22000000

    invoke-direct {p0, v2, v4}, Lcom/termux/app/ux/UxSshView;->ripple(Landroid/graphics/drawable/GradientDrawable;I)Landroid/graphics/drawable/RippleDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 418
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 419
    new-instance v2, Lcom/termux/app/ux/UxSshView$7;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/UxSshView$7;-><init>(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 424
    new-instance v2, Lcom/termux/app/ux/UxSshView$8;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/UxSshView$8;-><init>(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 431
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 432
    const-string v4, ">_"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 433
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 434
    const-string v4, "monospace"

    invoke-static {v4, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 435
    iget v4, p0, Lcom/termux/app/ux/UxSshView;->accent:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 436
    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 437
    iget v4, p0, Lcom/termux/app/ux/UxSshView;->accent:I

    const/16 v5, 0x22

    invoke-direct {p0, v4, v5}, Lcom/termux/app/ux/UxSshView;->withAlpha(II)I

    move-result v4

    const/16 v5, 0xd

    invoke-direct {p0, v4, v5, v1, v1}, Lcom/termux/app/ux/UxSshView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 438
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42280000    # 42.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v5

    invoke-direct {v4, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 440
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 441
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 442
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 443
    iget-object v5, p1, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 444
    const/high16 v5, 0x41680000    # 14.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 445
    iget v5, p0, Lcom/termux/app/ux/UxSshView;->textMain:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 446
    const-string v5, "sans-serif-medium"

    invoke-static {v5, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 447
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 448
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 449
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 450
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 451
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p1, Lcom/termux/app/ux/UxSshView$Host;->user:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "@"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, p1, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ":"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, p1, Lcom/termux/app/ux/UxSshView$Host;->port:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u00b7 "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 452
    const-string v7, "key"

    iget-object v8, p1, Lcom/termux/app/ux/UxSshView$Host;->auth:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    const-string v7, "\u5bc6\u94a5"

    goto :goto_0

    :cond_0
    const-string v7, "\u5bc6\u7801"

    :goto_0
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 451
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 453
    const/high16 v5, 0x41380000    # 11.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 454
    iget v5, p0, Lcom/termux/app/ux/UxSshView;->textDim:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 455
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 456
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 457
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/4 v11, 0x3

    move-object v7, p0

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 458
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v4, v1, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 459
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 460
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 461
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 463
    iget v2, v7, Lcom/termux/app/ux/UxSshView;->accent:I

    const/4 v3, -0x1

    const-string v4, "\u8fde\u63a5"

    invoke-direct {p0, v4, v2, v3, v6}, Lcom/termux/app/ux/UxSshView;->pill(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 464
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v1

    invoke-virtual {v2, v4, v5, v3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 465
    new-instance v1, Lcom/termux/app/ux/UxSshView$9;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxSshView$9;-><init>(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 470
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 471
    return-object v0
.end method

.method private hostMenu(Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 4

    .line 475
    const-string v0, "\u7f16\u8f91"

    const-string v1, "\u5220\u9664"

    const-string v2, "\u8fde\u63a5"

    const-string v3, "\u6d4b\u8bd5\u8fde\u63a5"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 476
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    .line 477
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxSshView$10;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/UxSshView$10;-><init>(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    .line 478
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 494
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 495
    return-void
.end method

.method private inDoubleQuotes(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 673
    const-string v0, "\\"

    const-string v1, "\\\\"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\""

    const-string v1, "\\\""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private inSingleQuotes(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 669
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\'\\\'\'"

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 798
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 799
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 800
    const/high16 p1, 0x41300000    # 11.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 801
    iget p1, p0, Lcom/termux/app/ux/UxSshView;->textDim:I

    const/16 v1, 0xf0

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/UxSshView;->withAlpha(II)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 802
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 803
    return-object v0
.end method

.method private launch(Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 4

    .line 524
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".uxssh"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 525
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    .line 526
    const-string p1, "\u65e0\u6cd5\u521b\u5efa ~/.uxssh \u76ee\u5f55"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->toast(Ljava/lang/String;)V

    .line 527
    return-void

    .line 529
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ssh_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lcom/termux/app/ux/UxSshView$Host;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".sh"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 531
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 532
    new-instance v2, Ljava/io/OutputStreamWriter;

    const-string v3, "UTF-8"

    invoke-direct {v2, v0, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 533
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->scriptFor(Lcom/termux/app/ux/UxSshView$Host;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 534
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->flush()V

    .line 535
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 539
    nop

    .line 540
    const/4 p1, 0x1

    invoke-virtual {v1, p1, p1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 541
    invoke-virtual {v1, p1, p1}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 542
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sh ~/.uxssh/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/termux/app/ux/UxShellActivity;->runInTerminal(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    return-void

    .line 536
    :catchall_0
    move-exception p1

    .line 537
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5199\u5165\u8fde\u63a5\u811a\u672c\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->toast(Ljava/lang/String;)V

    .line 538
    return-void
.end method

.method private load()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxSshView$Host;",
            ">;"
        }
    .end annotation

    .line 679
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 680
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "uxssh"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 681
    const-string v2, "hosts"

    const-string v4, ""

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 682
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    .line 686
    :cond_0
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 687
    nop

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v3, v1, :cond_3

    .line 688
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 689
    if-nez v1, :cond_1

    .line 690
    goto/16 :goto_1

    .line 692
    :cond_1
    new-instance v5, Lcom/termux/app/ux/UxSshView$Host;

    invoke-direct {v5}, Lcom/termux/app/ux/UxSshView$Host;-><init>()V

    .line 693
    const-string v6, "id"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/termux/app/ux/UxSshView$Host;->id:Ljava/lang/String;

    .line 694
    const-string v6, "name"

    invoke-virtual {v1, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    .line 695
    const-string v6, "host"

    invoke-virtual {v1, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    .line 696
    const-string v6, "port"

    const-string v7, "22"

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/termux/app/ux/UxSshView$Host;->port:Ljava/lang/String;

    .line 697
    const-string v6, "user"

    const-string v7, "root"

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/termux/app/ux/UxSshView$Host;->user:Ljava/lang/String;

    .line 698
    const-string v6, "auth"

    const-string v7, "pwd"

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/termux/app/ux/UxSshView$Host;->auth:Ljava/lang/String;

    .line 699
    const-string v6, "password"

    invoke-virtual {v1, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/termux/app/ux/UxSshView$Host;->password:Ljava/lang/String;

    .line 700
    const-string v6, "keyPath"

    const-string v7, "$HOME/.ssh/id_ed25519"

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v5, Lcom/termux/app/ux/UxSshView$Host;->keyPath:Ljava/lang/String;

    .line 701
    iget-object v1, v5, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 702
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v5, Lcom/termux/app/ux/UxSshView$Host;->user:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "@"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v6, v5, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v5, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    .line 704
    :cond_2
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 687
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 707
    :cond_3
    goto :goto_2

    .line 706
    :catchall_0
    move-exception v1

    .line 708
    :goto_2
    return-object v0

    .line 683
    :cond_4
    :goto_3
    return-object v0
.end method

.method private marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 844
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 845
    int-to-float p1, p3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result p1

    int-to-float p2, p4

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result p2

    int-to-float p3, p5

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result p3

    int-to-float p4, p6

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result p4

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 846
    return-object v0
.end method

.method private openForm(Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 3

    .line 291
    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lcom/termux/app/ux/UxSshView$Host;->id:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Lcom/termux/app/ux/UxSshView;->editingId:Ljava/lang/String;

    .line 292
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->formTitle:Landroid/widget/TextView;

    if-nez p1, :cond_1

    const-string v1, "\u65b0\u5efa\u4e3b\u673a"

    goto :goto_1

    :cond_1
    const-string v1, "\u7f16\u8f91\u4e3b\u673a"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 293
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->saveBtn:Landroid/widget/TextView;

    if-nez p1, :cond_2

    const-string v1, "\u4fdd\u5b58"

    goto :goto_2

    :cond_2
    const-string v1, "\u66f4\u65b0"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 294
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->nameEt:Landroid/widget/EditText;

    const-string v1, ""

    if-nez p1, :cond_3

    move-object v2, v1

    goto :goto_3

    :cond_3
    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    :goto_3
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 295
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->hostEt:Landroid/widget/EditText;

    if-nez p1, :cond_4

    move-object v2, v1

    goto :goto_4

    :cond_4
    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    :goto_4
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 296
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->portEt:Landroid/widget/EditText;

    if-eqz p1, :cond_6

    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->port:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_5

    :cond_5
    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->port:Ljava/lang/String;

    goto :goto_6

    :cond_6
    :goto_5
    const-string v2, "22"

    :goto_6
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 297
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->userEt:Landroid/widget/EditText;

    if-nez p1, :cond_7

    const-string v2, "root"

    goto :goto_7

    :cond_7
    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->user:Ljava/lang/String;

    :goto_7
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 298
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->passEt:Landroid/widget/EditText;

    if-nez p1, :cond_8

    goto :goto_8

    :cond_8
    iget-object v1, p1, Lcom/termux/app/ux/UxSshView$Host;->password:Ljava/lang/String;

    :goto_8
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 299
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->keyEt:Landroid/widget/EditText;

    if-eqz p1, :cond_a

    iget-object v1, p1, Lcom/termux/app/ux/UxSshView$Host;->keyPath:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_9

    :cond_9
    iget-object v1, p1, Lcom/termux/app/ux/UxSshView$Host;->keyPath:Ljava/lang/String;

    goto :goto_a

    :cond_a
    :goto_9
    const-string v1, "$HOME/.ssh/id_ed25519"

    :goto_a
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 300
    if-nez p1, :cond_b

    const-string p1, "pwd"

    goto :goto_b

    :cond_b
    iget-object p1, p1, Lcom/termux/app/ux/UxSshView$Host;->auth:Ljava/lang/String;

    :goto_b
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->setAuth(Ljava/lang/String;)V

    .line 301
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 302
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView;->scroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/termux/app/ux/UxSshView$6;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxSshView$6;-><init>(Lcom/termux/app/ux/UxSshView;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 307
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView;->hostEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 308
    return-void
.end method

.method private parseInt(Ljava/lang/String;I)I
    .locals 0

    .line 874
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 875
    :catchall_0
    move-exception p1

    .line 876
    return p2
.end method

.method private persist()V
    .locals 6

    .line 712
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 714
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->hosts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxSshView$Host;

    .line 715
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 716
    const-string v4, "id"

    iget-object v5, v2, Lcom/termux/app/ux/UxSshView$Host;->id:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 717
    const-string v4, "name"

    iget-object v5, v2, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 718
    const-string v4, "host"

    iget-object v5, v2, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 719
    const-string v4, "port"

    iget-object v5, v2, Lcom/termux/app/ux/UxSshView$Host;->port:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 720
    const-string v4, "user"

    iget-object v5, v2, Lcom/termux/app/ux/UxSshView$Host;->user:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 721
    const-string v4, "auth"

    iget-object v5, v2, Lcom/termux/app/ux/UxSshView$Host;->auth:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 722
    const-string v4, "password"

    iget-object v5, v2, Lcom/termux/app/ux/UxSshView$Host;->password:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 723
    const-string v4, "keyPath"

    iget-object v2, v2, Lcom/termux/app/ux/UxSshView$Host;->keyPath:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 724
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 725
    goto :goto_0

    .line 727
    :cond_0
    goto :goto_1

    .line 726
    :catchall_0
    move-exception v1

    .line 728
    :goto_1
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "uxssh"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 729
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "hosts"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 730
    return-void
.end method

.method private pill(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 2

    .line 827
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 828
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 829
    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 830
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 831
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 832
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 833
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 834
    const-string p3, "sans-serif-medium"

    invoke-static {p3, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 835
    const/16 p3, 0xc

    if-eqz p4, :cond_0

    .line 836
    invoke-direct {p0, p2, p3, v1, v1}, Lcom/termux/app/ux/UxSshView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    const p2, 0x33ffffff

    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxSshView;->ripple(Landroid/graphics/drawable/GradientDrawable;I)Landroid/graphics/drawable/RippleDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 838
    :cond_0
    iget p4, p0, Lcom/termux/app/ux/UxSshView;->cardBg:I

    invoke-direct {p0, p4, p3, p1, p2}, Lcom/termux/app/ux/UxSshView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    const/high16 p2, 0x22000000

    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxSshView;->ripple(Landroid/graphics/drawable/GradientDrawable;I)Landroid/graphics/drawable/RippleDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 840
    :goto_0
    return-object v0
.end method

.method private probe(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 565
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    .line 567
    :try_start_0
    new-instance v1, Ljava/net/InetSocketAddress;

    invoke-direct {v1, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_0
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 568
    nop

    .line 583
    :try_start_1
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 585
    goto :goto_0

    .line 584
    :catchall_0
    move-exception p1

    .line 568
    :goto_0
    const/4 p1, 0x0

    return-object p1

    .line 578
    :catchall_1
    move-exception p1

    .line 579
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    .line 580
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8fde\u63a5\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    :cond_1
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    .line 583
    :try_start_3
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 585
    goto :goto_1

    .line 584
    :catchall_2
    move-exception p2

    .line 580
    :goto_1
    return-object p1

    .line 576
    :catch_0
    move-exception p2

    .line 577
    :try_start_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u65e0\u6cd5\u89e3\u6790\u4e3b\u673a\u540d "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff0c\u8bf7\u68c0\u67e5\u5730\u5740\u62fc\u5199\u3002"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    .line 583
    :try_start_5
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 585
    goto :goto_2

    .line 584
    :catchall_3
    move-exception p2

    .line 577
    :goto_2
    return-object p1

    .line 573
    :catch_1
    move-exception v1

    .line 574
    :try_start_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8fde\u63a5 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u8d85\u65f6\u3002\nIP \u4e0d\u53ef\u8fbe\uff0c\u6216\u88ab\u9632\u706b\u5899/\u7f51\u6bb5\u9694\u79bb\u62e6\u622a\u3002"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 583
    :try_start_7
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 585
    goto :goto_3

    .line 584
    :catchall_4
    move-exception p2

    .line 574
    :goto_3
    return-object p1

    .line 569
    :catch_2
    move-exception p1

    .line 570
    :try_start_8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7aef\u53e3 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u88ab\u62d2\u7edd\uff08Connection refused\uff09\u3002\n\u4e3b\u673a\u5728\u7ebf\uff0c\u4f46\u6ca1\u6709\u670d\u52a1\u5728\u76d1\u542c\u8be5\u7aef\u53e3 \u2014\u2014 \u76ee\u6807\u673a sshd \u6ca1\u542f\u52a8\uff0c\u6216\u8005\u7aef\u53e3\u586b\u9519\u4e86\u3002\n\u53ef\u5728\u76ee\u6807\u673a\u6267\u884c\uff1asudo systemctl start ssh && sudo systemctl enable ssh"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 583
    :try_start_9
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 585
    goto :goto_4

    .line 584
    :catchall_5
    move-exception p2

    .line 570
    :goto_4
    return-object p1

    .line 582
    :catchall_6
    move-exception p1

    .line 583
    :try_start_a
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 585
    goto :goto_5

    .line 584
    :catchall_7
    move-exception p2

    .line 586
    :goto_5
    throw p1
.end method

.method private reload()V
    .locals 2

    .line 395
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->hosts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 396
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->hosts:Ljava/util/List;

    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->load()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 397
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->renderList()V

    .line 398
    return-void
.end method

.method private renderChip(Landroid/widget/TextView;Z)V
    .locals 3

    .line 327
    if-nez p1, :cond_0

    .line 328
    return-void

    .line 330
    :cond_0
    if-eqz p2, :cond_1

    iget v0, p0, Lcom/termux/app/ux/UxSshView;->accent:I

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/termux/app/ux/UxSshView;->textDim:I

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 331
    const-string v0, "sans-serif"

    invoke-static {v0, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 333
    if-eqz p2, :cond_2

    .line 334
    iget p2, p0, Lcom/termux/app/ux/UxSshView;->cardBg:I

    iget v0, p0, Lcom/termux/app/ux/UxSshView;->stroke:I

    const/16 v1, 0xff

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxSshView;->withAlpha(II)I

    move-result v0

    const/16 v1, 0x9

    const/4 v2, 0x1

    invoke-direct {p0, p2, v1, v2, v0}, Lcom/termux/app/ux/UxSshView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    goto :goto_1

    .line 336
    :cond_2
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 337
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 338
    const/high16 v0, 0x41100000    # 9.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 340
    :goto_1
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    iget v1, p0, Lcom/termux/app/ux/UxSshView;->accent:I

    const v2, 0xffffff

    and-int/2addr v1, v2

    const/high16 v2, 0x22000000

    or-int/2addr v1, v2

    .line 341
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p2, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 340
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 342
    return-void
.end method

.method private renderList()V
    .locals 12

    .line 401
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->listBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 402
    return-void

    .line 404
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 405
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->emptyHint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->hosts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 406
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->hosts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 407
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->hosts:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxSshView$Host;

    .line 408
    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->listBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->hostCard(Lcom/termux/app/ux/UxSshView$Host;)Landroid/view/View;

    move-result-object v1

    if-nez v0, :cond_2

    const/4 v9, 0x0

    goto :goto_2

    :cond_2
    const/16 v4, 0xa

    const/16 v9, 0xa

    :goto_2
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x2

    const/4 v8, 0x0

    move-object v5, p0

    invoke-direct/range {v5 .. v11}, Lcom/termux/app/ux/UxSshView;->marginLp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 410
    :cond_3
    return-void
.end method

.method private resolveTheme()V
    .locals 3

    .line 746
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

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

    .line 748
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0xf1efed

    goto :goto_1

    :cond_1
    const v1, -0xa0908

    :goto_1
    const-string v2, "uxBg"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSshView;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSshView;->pageBg:I

    .line 749
    if-eqz v0, :cond_2

    const v1, -0xe8e5e1

    goto :goto_2

    :cond_2
    const/4 v1, -0x1

    :goto_2
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSshView;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSshView;->cardBg:I

    .line 750
    if-eqz v0, :cond_3

    const v1, -0xd9d4cd

    goto :goto_3

    :cond_3
    const v1, -0x191714

    :goto_3
    const-string v2, "uxDivider"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSshView;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSshView;->stroke:I

    .line 751
    if-eqz v0, :cond_4

    const v1, -0xd0b09

    goto :goto_4

    :cond_4
    const v1, -0xeeebe8

    :goto_4
    const-string v2, "uxText"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSshView;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSshView;->textMain:I

    .line 752
    if-eqz v0, :cond_5

    const v1, -0x675d4d

    goto :goto_5

    :cond_5
    const v1, -0x948d80

    :goto_5
    const-string v2, "uxTextSecondary"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSshView;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSshView;->textDim:I

    .line 753
    if-eqz v0, :cond_6

    const v0, -0xe1dcd6

    goto :goto_6

    :cond_6
    const v0, -0xe0c0a

    :goto_6
    const-string v1, "uxInputBg"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxSshView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxSshView;->inputBg:I

    .line 754
    const-string v0, "colorPrimary"

    const v1, -0xc47d0a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxSshView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxSshView;->accent:I

    .line 755
    return-void
.end method

.method private ripple(Landroid/graphics/drawable/GradientDrawable;I)Landroid/graphics/drawable/RippleDrawable;
    .locals 3

    .line 860
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    iget v1, p0, Lcom/termux/app/ux/UxSshView;->accent:I

    const v2, 0xffffff

    and-int/2addr v1, v2

    or-int/2addr p2, v1

    .line 861
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    const/4 v1, 0x0

    invoke-direct {v0, p2, p1, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 860
    return-object v0
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 850
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 851
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 852
    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 853
    if-lez p3, :cond_0

    .line 854
    int-to-float p1, p3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 856
    :cond_0
    return-object v0
.end method

.method private saveForm()V
    .locals 7

    .line 345
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->hostEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 346
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 347
    const-string v0, "\u8bf7\u586b\u5199\u4e3b\u673a\u5730\u5740\u6216 IP"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSshView;->toast(Ljava/lang/String;)V

    .line 348
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->hostEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 349
    return-void

    .line 351
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->userEt:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 352
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 353
    const-string v0, "\u8bf7\u586b\u5199\u7528\u6237\u540d"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSshView;->toast(Ljava/lang/String;)V

    .line 354
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->userEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 355
    return-void

    .line 357
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->portEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 358
    const/16 v3, 0x16

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxSshView;->parseInt(Ljava/lang/String;I)I

    move-result v2

    .line 359
    if-lez v2, :cond_a

    const v3, 0xffff

    if-le v2, v3, :cond_2

    goto/16 :goto_4

    .line 363
    :cond_2
    nop

    .line 364
    iget-object v3, p0, Lcom/termux/app/ux/UxSshView;->hosts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/termux/app/ux/UxSshView$Host;

    .line 365
    iget-object v5, v4, Lcom/termux/app/ux/UxSshView$Host;->id:Ljava/lang/String;

    iget-object v6, p0, Lcom/termux/app/ux/UxSshView;->editingId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 366
    nop

    .line 367
    goto :goto_1

    .line 369
    :cond_3
    goto :goto_0

    .line 364
    :cond_4
    const/4 v4, 0x0

    .line 370
    :goto_1
    if-nez v4, :cond_5

    const/4 v3, 0x1

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    .line 371
    :goto_2
    if-eqz v3, :cond_6

    .line 372
    new-instance v4, Lcom/termux/app/ux/UxSshView$Host;

    invoke-direct {v4}, Lcom/termux/app/ux/UxSshView$Host;-><init>()V

    .line 373
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/termux/app/ux/UxSshView$Host;->id:Ljava/lang/String;

    .line 375
    :cond_6
    iput-object v0, v4, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    .line 376
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/termux/app/ux/UxSshView$Host;->port:Ljava/lang/String;

    .line 377
    iput-object v1, v4, Lcom/termux/app/ux/UxSshView$Host;->user:Ljava/lang/String;

    .line 378
    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->auth:Ljava/lang/String;

    iput-object v2, v4, Lcom/termux/app/ux/UxSshView$Host;->auth:Ljava/lang/String;

    .line 379
    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->passEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/termux/app/ux/UxSshView$Host;->password:Ljava/lang/String;

    .line 380
    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->keyEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/termux/app/ux/UxSshView$Host;->keyPath:Ljava/lang/String;

    .line 381
    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->nameEt:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 382
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "@"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_7
    iput-object v2, v4, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    .line 383
    if-eqz v3, :cond_8

    .line 384
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->hosts:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 386
    :cond_8
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->persist()V

    .line 387
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->renderList()V

    .line 388
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->closeForm()V

    .line 389
    new-instance v0, Ljava/lang/StringBuilder;

    if-eqz v3, :cond_9

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u4fdd\u5b58 "

    goto :goto_3

    :cond_9
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u66f4\u65b0 "

    :goto_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v4, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSshView;->toast(Ljava/lang/String;)V

    .line 390
    return-void

    .line 360
    :cond_a
    :goto_4
    const-string v0, "\u7aef\u53e3\u65e0\u6548"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSshView;->toast(Ljava/lang/String;)V

    .line 361
    return-void
.end method

.method private scriptFor(Lcom/termux/app/ux/UxSshView$Host;)Ljava/lang/String;
    .locals 6

    .line 611
    iget-object v0, p1, Lcom/termux/app/ux/UxSshView$Host;->port:Ljava/lang/String;

    const/16 v1, 0x16

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxSshView;->parseInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 612
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->user:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "@"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 613
    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    .line 614
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 615
    const-string v4, "#!"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->shellPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " -l\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 616
    const-string v4, "# termux-ux ssh launcher: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 617
    const-string v4, "printf \'\\033[2J\\033[3J\\033[H\'\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 618
    const-string v4, "SSH_HOST="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSshView;->inSingleQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 619
    const-string v2, "SSH_PORT="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 620
    const-string v0, "SSH_TARGET="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->inSingleQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 621
    const-string v0, "if ! command -v ssh >/dev/null 2>&1; then\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 622
    const-string v0, "  printf \'\\033[33m\u6ca1\u6709\u627e\u5230 ssh\uff0c\u6b63\u5728\u5b89\u88c5 openssh\u2026\\033[0m\\n\'\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 623
    const-string v0, "  pkg install -y openssh || { echo \'\u5b89\u88c5\u5931\u8d25\uff0c\u8bf7\u624b\u52a8\u6267\u884c: pkg install openssh\'; exit 1; }\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 624
    const-string v0, "fi\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 625
    const-string v1, "SSH_OPTS=\"-p $SSH_PORT -o StrictHostKeyChecking=accept-new -o LogLevel=ERROR"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 626
    const-string v2, " -o ServerAliveInterval=30 -o ConnectTimeout=10\"\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 627
    const-string v1, "key"

    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->auth:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 628
    iget-object v1, p1, Lcom/termux/app/ux/UxSshView$Host;->keyPath:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/termux/app/ux/UxSshView$Host;->keyPath:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 629
    :cond_0
    iget-object p1, p1, Lcom/termux/app/ux/UxSshView$Host;->keyPath:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    :goto_0
    const-string p1, "$HOME/.ssh/id_ed25519"

    .line 630
    :goto_1
    const-string v1, "ssh -i \""

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->inDoubleQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\" $SSH_OPTS \"$SSH_TARGET\"\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 631
    goto :goto_3

    .line 632
    :cond_2
    iget-object v1, p1, Lcom/termux/app/ux/UxSshView$Host;->password:Ljava/lang/String;

    if-nez v1, :cond_3

    const-string p1, ""

    goto :goto_2

    :cond_3
    iget-object p1, p1, Lcom/termux/app/ux/UxSshView$Host;->password:Ljava/lang/String;

    .line 633
    :goto_2
    const-string v1, "PWD_AUTH=\"-o PubkeyAuthentication=no -o PreferredAuthentications=password,keyboard-interactive\"\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 634
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 635
    const-string v1, "if ! command -v sshpass >/dev/null 2>&1; then\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 636
    const-string v1, "  printf \'\\033[33m\u9996\u6b21\u8fde\u63a5\uff1a\u6b63\u5728\u5b89\u88c5 sshpass\uff08\u7528\u4e8e\u81ea\u52a8\u586b\u5199\u5bc6\u7801\uff09\u2026\\033[0m\\n\'\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 637
    const-string v1, "  pkg install -y sshpass >/dev/null 2>&1\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 638
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 639
    const-string v1, "if command -v sshpass >/dev/null 2>&1; then\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 640
    const-string v1, "  sshpass -p "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSshView;->inSingleQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 641
    const-string v1, " ssh $PWD_AUTH $SSH_OPTS \"$SSH_TARGET\"\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 642
    const-string p1, "else\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 643
    const-string p1, "  printf \'\\033[33msshpass \u6ca1\u88c5\u4e0a\uff0c\u6539\u4e3a\u624b\u52a8\u8f93\u5165\u5bc6\u7801\\033[0m\\n\'\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 644
    const-string p1, "  ssh $PWD_AUTH $SSH_OPTS \"$SSH_TARGET\"\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 645
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 647
    :cond_4
    const-string p1, "printf \'\\033[33m\u672a\u4fdd\u5b58\u5bc6\u7801\uff0c\u8bf7\u624b\u52a8\u8f93\u5165\\033[0m\\n\'\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 648
    const-string p1, "ssh $PWD_AUTH $SSH_OPTS \"$SSH_TARGET\"\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 651
    :goto_3
    const-string p1, "UX_RC=$?\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 652
    const-string p1, "if [ $UX_RC -ne 0 ]; then\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 653
    const-string p1, "  printf \'\\n\\033[31m\u8fde\u63a5\u5931\u8d25\uff08\u9000\u51fa\u7801 %s\uff09\\033[0m\\n\' \"$UX_RC\"\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 654
    const-string p1, "  printf \'  Connection refused  \u2192 \u76ee\u6807\u673a sshd \u672a\u542f\u52a8\uff0c\u6216\u7aef\u53e3\u4e0d\u5bf9\\n\'\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 655
    const-string p1, "  printf \'  timed out          \u2192 IP \u4e0d\u901a / \u88ab\u9632\u706b\u5899\u62e6\u622a\\n\'\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 656
    const-string p1, "  printf \'  Permission denied  \u2192 \u7528\u6237\u540d\u6216\u5bc6\u7801/\u5bc6\u94a5\u9519\u8bef\\n\'\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 657
    const-string p1, "  printf \'\\033[90m\u6309\u56de\u8f66\u5173\u95ed\u7a97\u53e3\u2026\\033[0m\'\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 658
    const-string p1, "  read -r _\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 659
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 660
    const-string p1, "exit $UX_RC\n"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 661
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 807
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 808
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 809
    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 810
    iget p1, p0, Lcom/termux/app/ux/UxSshView;->textDim:I

    const/16 v1, 0xf0

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/UxSshView;->withAlpha(II)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 811
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 812
    const p1, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 813
    return-object v0
.end method

.method private setAuth(Ljava/lang/String;)V
    .locals 4

    .line 316
    const-string v0, "key"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_0
    const-string p1, "pwd"

    :goto_0
    iput-object p1, p0, Lcom/termux/app/ux/UxSshView;->auth:Ljava/lang/String;

    .line 317
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView;->auth:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 318
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->chipPwd:Landroid/widget/TextView;

    xor-int/lit8 v1, p1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxSshView;->renderChip(Landroid/widget/TextView;Z)V

    .line 319
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->chipKey:Landroid/widget/TextView;

    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxSshView;->renderChip(Landroid/widget/TextView;Z)V

    .line 320
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->passLabel:Landroid/widget/TextView;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    const/16 v3, 0x8

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 321
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->passEt:Landroid/widget/EditText;

    if-eqz p1, :cond_2

    const/16 v3, 0x8

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setVisibility(I)V

    .line 322
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->keyLabel:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    const/4 v3, 0x0

    goto :goto_3

    :cond_3
    const/16 v3, 0x8

    :goto_3
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 323
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->keyEt:Landroid/widget/EditText;

    if-eqz p1, :cond_4

    const/4 v1, 0x0

    :cond_4
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 324
    return-void
.end method

.method private shellPath()Ljava/lang/String;
    .locals 3

    .line 665
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/home$"

    const-string v2, "/usr/bin/sh"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private testConnection(Lcom/termux/app/ux/UxSshView$Host;)V
    .locals 3

    .line 590
    iget-object v0, p1, Lcom/termux/app/ux/UxSshView$Host;->port:Ljava/lang/String;

    const/16 v1, 0x16

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxSshView;->parseInt(Ljava/lang/String;I)I

    move-result v0

    .line 591
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6b63\u5728\u6d4b\u8bd5 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSshView;->toast(Ljava/lang/String;)V

    .line 592
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxSshView$14;

    invoke-direct {v2, p0, p1, v0}, Lcom/termux/app/ux/UxSshView$14;-><init>(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 607
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 608
    return-void
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 759
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 760
    if-nez p1, :cond_0

    .line 761
    return p2

    .line 763
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 764
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 765
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 767
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 769
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 770
    iget-object p1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 774
    :cond_2
    goto :goto_0

    .line 773
    :catchall_0
    move-exception p1

    .line 775
    :goto_0
    return p2
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 882
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 884
    goto :goto_0

    .line 883
    :catchall_0
    move-exception p1

    .line 885
    :goto_0
    return-void
.end method

.method private unreachable(Lcom/termux/app/ux/UxSshView$Host;ILjava/lang/String;)V
    .locals 3

    .line 546
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8fde\u4e0d\u4e0a "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 547
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\n\n\u4ecd\u8981\u7528\u7ec8\u7aef\u518d\u8bd5\u4e00\u6b21\u5417\uff1f"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 548
    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lcom/termux/app/ux/UxSshView$13;

    invoke-direct {p3, p0, p1}, Lcom/termux/app/ux/UxSshView$13;-><init>(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    .line 549
    const-string v0, "\u4ecd\u7136\u5c1d\u8bd5"

    invoke-virtual {p2, v0, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lcom/termux/app/ux/UxSshView$12;

    invoke-direct {p3, p0, p1}, Lcom/termux/app/ux/UxSshView$12;-><init>(Lcom/termux/app/ux/UxSshView;Lcom/termux/app/ux/UxSshView$Host;)V

    .line 554
    const-string p1, "\u6539\u914d\u7f6e"

    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 559
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 560
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 561
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 865
    const v0, 0xffffff

    and-int/2addr p1, v0

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->scroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method public onBackPressed()Z
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxSshView;->formCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 104
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->closeForm()V

    .line 105
    const/4 v0, 0x1

    return v0

    .line 107
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onHide()V
    .locals 0

    .line 100
    return-void
.end method

.method public onShow()V
    .locals 0

    .line 96
    invoke-direct {p0}, Lcom/termux/app/ux/UxSshView;->reload()V

    .line 97
    return-void
.end method
