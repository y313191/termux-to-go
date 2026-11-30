.class public Lcom/termux/app/ux/UxFilesView;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxFilesView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxFilesView$Entry;,
        Lcom/termux/app/ux/UxFilesView$Glyph;,
        Lcom/termux/app/ux/UxFilesView$Adapter;,
        Lcom/termux/app/ux/UxFilesView$Holder;
    }
.end annotation


# static fields
.field private static final F_ACCENT:I = -0xc28101

.field private static final F_CARD_DARK:I = -0xe3e1de

.field private static final F_CARD_LIGHT:I = -0x1

.field private static final F_DIM_DARK:I = -0x655f56

.field private static final F_DIM_LIGHT:I = -0x837968

.field private static final F_INPUT_DARK:I = -0xdcd9d5

.field private static final F_INPUT_LIGHT:I = -0x100e0b

.field private static final F_PAGE_DARK:I = -0xedecea

.field private static final F_PAGE_LIGHT:I = -0x80706

.field private static final F_STROKE_DARK:I = -0xd5d2cd

.field private static final F_STROKE_LIGHT:I = -0x161411

.field private static final F_TEXT_DARK:I = -0x191716

.field private static final F_TEXT_LIGHT:I = -0xe9e7e3

.field private static final K_ASC:Ljava/lang/String; = "sort_asc"

.field private static final K_HIDDEN:Ljava/lang/String; = "show_hidden"

.field private static final K_PATH:Ljava/lang/String; = "last_path"

.field private static final K_ROOT:Ljava/lang/String; = "root_mode"

.field private static final K_SORT:Ljava/lang/String; = "sort_key"

.field private static final PREFS:Ljava/lang/String; = "uxfiles"

.field private static final ROOT_HOME:I = 0x1

.field private static final ROOT_STORAGE:I = 0x0

.field private static final SORT_NAME:I = 0x0

.field private static final SORT_SIZE:I = 0x1

.field private static final SORT_TIME:I = 0x2

.field private static final ST_EMPTY:I = 0x1

.field private static final ST_ERROR:I = 0x3

.field private static final ST_NO_MATCH:I = 0x2

.field private static final ST_NO_PERM:I


# instance fields
.field private accent:I

.field private final act:Landroid/app/Activity;

.field private final adapter:Lcom/termux/app/ux/UxFilesView$Adapter;

.field private final all:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxFilesView$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private cardBg:I

.field private clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

.field private final collator:Ljava/text/Collator;

.field private crumbRow:Landroid/widget/LinearLayout;

.field private crumbScroll:Landroid/widget/HorizontalScrollView;

.field private currentDir:Ljava/io/File;

.field private dark:Z

.field private editor:Lcom/termux/app/ux/UxTextEditor;

.field private freeBytes:J

.field private ftp:Lcom/termux/app/ux/UxFtpBrowser;

.field private hiddenCount:I

.field private inputBg:I

.field private list:Landroid/widget/ListView;

.field private listWrap:Landroid/widget/FrameLayout;

.field private loadSeq:I

.field private loaded:Z

.field private final main:Landroid/os/Handler;

.field private pageBg:I

.field private prefs:Landroid/content/SharedPreferences;

.field private query:Ljava/lang/String;

.field private rootDir:Ljava/io/File;

.field private rootMode:I

.field private searchBox:Landroid/widget/EditText;

.field private shell:Landroid/widget/LinearLayout;

.field private showHidden:Z

.field private final shown:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxFilesView$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private sortAsc:Z

.field private sortKey:I

.field private statLine:Landroid/widget/TextView;

.field private stateBox:Landroid/widget/LinearLayout;

.field private stateBtn:Landroid/widget/TextView;

.field private stateHint:Landroid/widget/TextView;

.field private stateIcon:Lcom/termux/app/ux/UxFilesView$Glyph;

.field private stateTitle:Landroid/widget/TextView;

.field private stroke:I

.field private subtitle:Landroid/widget/TextView;

.field private tabBar:Landroid/widget/LinearLayout;

.field private final tabs:[Landroid/widget/TextView;

.field private textDim:I

.field private textMain:I

.field private thinBar:Landroid/widget/ProgressBar;

.field private upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 5

    .line 157
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 105
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->main:Landroid/os/Handler;

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->all:Ljava/util/List;

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    .line 108
    new-instance v0, Lcom/termux/app/ux/UxFilesView$Adapter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/termux/app/ux/UxFilesView$Adapter;-><init>(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$1;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->adapter:Lcom/termux/app/ux/UxFilesView$Adapter;

    .line 109
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-static {v0}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->collator:Ljava/text/Collator;

    .line 114
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    .line 115
    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    .line 116
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    .line 117
    iput-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    .line 118
    const-string v3, ""

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    .line 119
    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->loadSeq:I

    .line 120
    iput-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->loaded:Z

    .line 121
    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lcom/termux/app/ux/UxFilesView;->freeBytes:J

    .line 122
    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->hiddenCount:I

    .line 137
    const/4 v3, 0x3

    new-array v3, v3, [Landroid/widget/TextView;

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesView;->tabs:[Landroid/widget/TextView;

    .line 158
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    .line 160
    :try_start_0
    const-string v3, "uxfiles"

    invoke-virtual {p1, v3, v0}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    .line 161
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "sort_key"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    .line 162
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "sort_asc"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, p0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    .line 163
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "show_hidden"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    .line 164
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "root_mode"

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->hasStorageAccess()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    invoke-interface {v3, v4, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    goto :goto_1

    .line 165
    :catchall_0
    move-exception p1

    .line 167
    :goto_1
    iget p1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    if-eq p1, v2, :cond_1

    .line 168
    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    .line 170
    :cond_1
    iget p1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->rootDirFor(I)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    .line 171
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 174
    :try_start_1
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    if-nez p1, :cond_2

    :goto_2
    goto :goto_3

    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "last_path"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 175
    :goto_3
    if-eqz v1, :cond_3

    .line 176
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 177
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->underRoot(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 178
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 182
    :cond_3
    goto :goto_4

    .line 181
    :catchall_1
    move-exception p1

    .line 183
    :goto_4
    return-void
.end method

.method private EntryMenu(Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 5

    .line 1116
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    .line 1117
    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->kindOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "text"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->kindOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "code"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1118
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1119
    const-string v3, "\u6253\u5f00"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1120
    iget-boolean v3, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-nez v3, :cond_2

    .line 1121
    const-string v3, "\u7528\u5176\u4ed6\u5e94\u7528\u6253\u5f00"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1123
    :cond_2
    if-eqz v0, :cond_3

    .line 1124
    const-string v3, "\u7f16\u8f91\u6587\u672c"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1126
    :cond_3
    const-string v3, "\u91cd\u547d\u540d"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1127
    const-string v3, "\u590d\u5236\u8def\u5f84"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1128
    const-string v3, "\u6743\u9650"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1129
    const-string v3, "\u8be6\u60c5"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1130
    iget-boolean v3, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-nez v3, :cond_4

    .line 1131
    const-string v3, "\u5728\u7ec8\u7aef\u6253\u5f00"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1133
    :cond_4
    const-string v3, "\u5220\u9664"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1135
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v4, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    .line 1136
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/String;

    .line 1137
    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/termux/app/ux/UxFilesView$16;

    invoke-direct {v2, p0, p1, v0}, Lcom/termux/app/ux/UxFilesView$16;-><init>(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;Z)V

    invoke-virtual {v3, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1142
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1143
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1144
    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->sortDialog()V

    return-void
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxFilesView;)Lcom/termux/app/ux/UxFilesView$Glyph;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxFilesView;Z)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->applyFilter(Z)V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxFilesView;)Landroid/widget/EditText;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->openEntry(Lcom/termux/app/ux/UxFilesView$Entry;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->EntryMenu(Lcom/termux/app/ux/UxFilesView$Entry;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxFilesView;)Landroid/widget/HorizontalScrollView;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    return-object p0
.end method

.method static synthetic access$1700(Ljava/io/File;)I
    .locals 0

    .line 67
    invoke-static {p0}, Lcom/termux/app/ux/UxFilesView;->countChildren(Ljava/io/File;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->loadSeq:I

    return p0
.end method

.method static synthetic access$1902(Lcom/termux/app/ux/UxFilesView;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->loaded:Z

    return p1
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    return-void
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->all:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxFilesView;)Landroid/widget/ProgressBar;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$2202(Lcom/termux/app/ux/UxFilesView;J)J
    .locals 0

    .line 67
    iput-wide p1, p0, Lcom/termux/app/ux/UxFilesView;->freeBytes:J

    return-wide p1
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)J
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dirFreeSpace(Ljava/io/File;)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxFilesView;)Landroid/os/Handler;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/termux/app/ux/UxFilesView;)Ljava/text/Collator;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->collator:Ljava/text/Collator;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/termux/app/ux/UxFilesView;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    return p0
.end method

.method static synthetic access$2602(Lcom/termux/app/ux/UxFilesView;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    return p1
.end method

.method static synthetic access$2700(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->savePrefs()V

    return-void
.end method

.method static synthetic access$2800(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    return p0
.end method

.method static synthetic access$2900(Lcom/termux/app/ux/UxFilesView;)Z
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->hasAccess()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->overflowMenu()V

    return-void
.end method

.method static synthetic access$3000(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->requestStorage()V

    return-void
.end method

.method static synthetic access$3100(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;IZ)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxFilesView;->handleMenu(Lcom/termux/app/ux/UxFilesView$Entry;IZ)V

    return-void
.end method

.method static synthetic access$3200(Ljava/io/File;)Z
    .locals 0

    .line 67
    invoke-static {p0}, Lcom/termux/app/ux/UxFilesView;->deleteRecursive(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3300(Lcom/termux/app/ux/UxFilesView;[Landroid/widget/TextView;I)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxFilesView;->paintChips([Landroid/widget/TextView;I)V

    return-void
.end method

.method static synthetic access$3402(Lcom/termux/app/ux/UxFilesView;I)I
    .locals 0

    .line 67
    iput p1, p0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    return p1
.end method

.method static synthetic access$3502(Lcom/termux/app/ux/UxFilesView;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    return p1
.end method

.method static synthetic access$3600(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$3700(Lcom/termux/app/ux/UxFilesView;F)I
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$3800(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    return p0
.end method

.method static synthetic access$3900(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->textMain:I

    return p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxFilesView;I)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->onTab(I)V

    return-void
.end method

.method static synthetic access$4000(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    return p0
.end method

.method static synthetic access$4100(Lcom/termux/app/ux/UxFilesView;IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 67
    invoke-direct/range {p0 .. p6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4200(II)I
    .locals 0

    .line 67
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$4300(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)I
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->kindColor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$4400(Lcom/termux/app/ux/UxFilesView;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    return p0
.end method

.method static synthetic access$4500(Lcom/termux/app/ux/UxFilesView;IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4600(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)Ljava/lang/String;
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->metaOf(Lcom/termux/app/ux/UxFilesView$Entry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4700(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->cardBg:I

    return p0
.end method

.method static synthetic access$4800(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->stroke:I

    return p0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxFilesView;)Z
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->canGoUp()Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxFilesView;)Ljava/io/File;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->navigateTo(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxFilesView;)Ljava/lang/String;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$902(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    return-object p1
.end method

.method private addCrumbs()V
    .locals 13

    .line 569
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 570
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 571
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 572
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    invoke-virtual {v0, v4, v5, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 574
    new-instance v3, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    const/4 v5, 0x5

    iget v6, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    invoke-direct {v3, v4, v5, v6}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 575
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/termux/app/ux/UxFilesView$Glyph;->setInset(I)V

    .line 576
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v5, Landroid/graphics/drawable/RippleDrawable;

    iget v6, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    const v7, 0xffffff

    and-int/2addr v6, v7

    const/high16 v7, 0x33000000

    or-int/2addr v6, v7

    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    iget v7, p0, Lcom/termux/app/ux/UxFilesView;->cardBg:I

    iget v8, p0, Lcom/termux/app/ux/UxFilesView;->stroke:I

    .line 577
    const/16 v9, 0xa

    const/4 v10, 0x1

    invoke-direct {p0, v7, v9, v10, v8}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v5, v6, v7, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 576
    invoke-virtual {v3, v5}, Lcom/termux/app/ux/UxFilesView$Glyph;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 578
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v5, Lcom/termux/app/ux/UxFilesView$5;

    invoke-direct {v5, p0}, Lcom/termux/app/ux/UxFilesView$5;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v3, v5}, Lcom/termux/app/ux/UxFilesView$Glyph;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 587
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    const/high16 v5, 0x42080000    # 34.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v11

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v6, p0

    invoke-direct/range {v6 .. v12}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 589
    new-instance v3, Landroid/widget/HorizontalScrollView;

    iget-object v4, v6, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v3, v6, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    .line 590
    iget-object v3, v6, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v3, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 591
    iget-object v3, v6, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v3, v1}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 592
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v6, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v6, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    .line 593
    iget-object v3, v6, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 594
    iget-object v3, v6, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 595
    iget-object v2, v6, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    iget-object v3, v6, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 596
    iget-object v2, v6, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 598
    iget-object v1, v6, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 599
    return-void
.end method

.method private addHeader()V
    .locals 14

    .line 406
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 407
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 408
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 409
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-virtual {v0, v4, v3, v5, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 411
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 412
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 413
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 414
    const-string v6, "\u6587\u4ef6"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 415
    const/high16 v6, 0x41c00000    # 24.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 416
    const-string v6, "sans-serif"

    invoke-static {v6, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 417
    iget v6, p0, Lcom/termux/app/ux/UxFilesView;->textMain:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 418
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 419
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 421
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    .line 422
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 423
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    iget v6, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 424
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 425
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 426
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/4 v9, 0x3

    move-object v5, p0

    invoke-direct/range {v5 .. v11}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    move-object v7, v5

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 429
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 430
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 431
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 432
    const/4 v1, 0x2

    iget v2, v7, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxFilesView;->glyphView(II)Lcom/termux/app/ux/UxFilesView$Glyph;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesView$1;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFilesView$1;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxFilesView;->roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 436
    const/high16 v2, 0x42200000    # 40.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v9

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v12

    const/4 v13, 0x0

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 432
    invoke-virtual {v3, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 437
    const/4 v1, 0x3

    iget v5, v7, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-direct {p0, v1, v5}, Lcom/termux/app/ux/UxFilesView;->glyphView(II)Lcom/termux/app/ux/UxFilesView$Glyph;

    move-result-object v1

    new-instance v5, Lcom/termux/app/ux/UxFilesView$2;

    invoke-direct {v5, p0}, Lcom/termux/app/ux/UxFilesView$2;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-direct {p0, v1, v5}, Lcom/termux/app/ux/UxFilesView;->roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 441
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v9

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v12

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 437
    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 442
    const/4 v1, 0x4

    iget v4, v7, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-direct {p0, v1, v4}, Lcom/termux/app/ux/UxFilesView;->glyphView(II)Lcom/termux/app/ux/UxFilesView$Glyph;

    move-result-object v1

    new-instance v4, Lcom/termux/app/ux/UxFilesView$3;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxFilesView$3;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-direct {p0, v1, v4}, Lcom/termux/app/ux/UxFilesView;->roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 446
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v9

    const/4 v12, 0x0

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 442
    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 447
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 449
    iget-object v1, v7, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 450
    return-void
.end method

.method private addList()V
    .locals 7

    .line 661
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->listWrap:Landroid/widget/FrameLayout;

    .line 662
    new-instance v0, Landroid/widget/ListView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    .line 663
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->adapter:Lcom/termux/app/ux/UxFilesView$Adapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 664
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 665
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 666
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 667
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 668
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v1, v6}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 669
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/termux/app/ux/UxFilesView$8;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$8;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 674
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/termux/app/ux/UxFilesView$9;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$9;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 680
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->listWrap:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 682
    new-instance v0, Landroid/widget/ProgressBar;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    const/4 v3, 0x0

    const v6, 0x1010078

    invoke-direct {v0, v1, v3, v6}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    .line 683
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 684
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 685
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->listWrap:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    const/16 v6, 0x30

    invoke-direct {v3, v5, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 687
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->buildStateBox()V

    .line 688
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->listWrap:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 690
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->listWrap:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v5, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 691
    return-void
.end method

.method private addSearch()V
    .locals 12

    .line 602
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 603
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 604
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 605
    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 606
    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->inputBg:I

    const/16 v4, 0xd

    invoke-direct {p0, v2, v4, v1, v1}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 608
    new-instance v2, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    iget v5, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-direct {v2, v4, v1, v5}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    .line 609
    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v7

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v10

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, p0

    invoke-direct/range {v5 .. v11}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 611
    new-instance v2, Landroid/widget/EditText;

    iget-object v4, v5, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    .line 612
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 613
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    const-string v4, "\u641c\u7d22\u5f53\u524d\u6587\u4ef6\u5939"

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 614
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    iget v4, v5, Lcom/termux/app/ux/UxFilesView;->textDim:I

    const/16 v6, 0xcc

    invoke-static {v4, v6}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 615
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    iget v4, v5, Lcom/termux/app/ux/UxFilesView;->textMain:I

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 616
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    const/high16 v4, 0x41580000    # 13.5f

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextSize(F)V

    .line 617
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 618
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 619
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 620
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setMinHeight(I)V

    .line 621
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setMinimumHeight(I)V

    .line 622
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setIncludeFontPadding(Z)V

    .line 623
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxFilesView$6;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxFilesView$6;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 636
    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42280000    # 42.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 638
    new-instance v1, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v2, v5, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    const/4 v4, 0x6

    iget v6, v5, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-direct {v1, v2, v4, v6}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    iput-object v1, v5, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 639
    iget-object v1, v5, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setInset(I)V

    .line 640
    iget-object v1, v5, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setVisibility(I)V

    .line 641
    iget-object v1, v5, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v2, Lcom/termux/app/ux/UxFilesView$7;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFilesView$7;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 646
    iget-object v1, v5, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v7

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v11}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 648
    iget-object v1, v5, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    const/16 v10, 0x10

    const/4 v6, -0x1

    const/4 v7, -0x2

    const/16 v8, 0x10

    const/16 v9, 0xc

    invoke-direct/range {v5 .. v11}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 649
    return-void
.end method

.method private addStat()V
    .locals 5

    .line 652
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    .line 653
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    const/high16 v1, 0x41380000    # 11.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 654
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    const/16 v2, 0xdd

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 655
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 656
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 657
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 658
    return-void
.end method

.method private addTabs()V
    .locals 9

    .line 479
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    .line 480
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 481
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 482
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->inputBg:I

    const/16 v3, 0xe

    invoke-direct {p0, v2, v3, v1, v1}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 483
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    const-string v2, "ux_files_tabs"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 485
    const-string v0, "\u5185\u90e8\u5b58\u50a8"

    const-string v2, "FTP \u8fde\u63a5"

    const-string v3, "\u4e3b\u76ee\u5f55"

    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 486
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_0

    .line 487
    nop

    .line 488
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 489
    aget-object v4, v0, v2

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 490
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 491
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 492
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 493
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 494
    new-instance v4, Lcom/termux/app/ux/UxFilesView$4;

    invoke-direct {v4, p0, v2}, Lcom/termux/app/ux/UxFilesView$4;-><init>(Lcom/termux/app/ux/UxFilesView;I)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 499
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->tabs:[Landroid/widget/TextView;

    aput-object v3, v4, v2

    .line 500
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42100000    # 36.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 501
    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-virtual {v4, v6, v1, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 502
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 486
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 504
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    const/16 v7, 0x10

    const/4 v8, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/16 v5, 0x10

    const/16 v6, 0xe

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 505
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderTabs()V

    .line 506
    return-void
.end method

.method private applyFilter(Z)V
    .locals 8

    .line 887
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 888
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 889
    nop

    .line 890
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->all:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/termux/app/ux/UxFilesView$Entry;

    .line 891
    iget-object v6, v5, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 892
    add-int/lit8 v4, v4, 0x1

    .line 893
    iget-boolean v6, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    if-nez v6, :cond_0

    .line 894
    goto :goto_0

    .line 897
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_1

    iget-object v6, v5, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-gez v6, :cond_1

    .line 898
    goto :goto_0

    .line 900
    :cond_1
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 901
    goto :goto_0

    .line 902
    :cond_2
    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    .line 903
    iget-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    .line 904
    new-instance v5, Lcom/termux/app/ux/UxFilesView$13;

    invoke-direct {v5, p0, v1, v2}, Lcom/termux/app/ux/UxFilesView$13;-><init>(Lcom/termux/app/ux/UxFilesView;IZ)V

    invoke-static {v0, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 923
    iput v4, p0, Lcom/termux/app/ux/UxFilesView;->hiddenCount:I

    .line 924
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 925
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 926
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->adapter:Lcom/termux/app/ux/UxFilesView$Adapter;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFilesView$Adapter;->notifyDataSetChanged()V

    .line 927
    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    if-eqz p1, :cond_3

    .line 928
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    invoke-virtual {p1, v3}, Landroid/widget/ListView;->setSelection(I)V

    .line 930
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->updateHeaderStats()V

    .line 931
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->updateState()V

    .line 932
    return-void
.end method

.method private buildStateBox()V
    .locals 14

    .line 694
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    .line 695
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 696
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/16 v7, 0x11

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 697
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/high16 v2, 0x42000000    # 32.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 698
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/16 v9, 0x8

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 700
    new-instance v1, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    iget v3, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    const/16 v4, 0x66

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result v3

    const/4 v4, 0x7

    invoke-direct {v1, v2, v4, v3}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateIcon:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 701
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->stateIcon:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42500000    # 52.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 703
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    .line 704
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    const/high16 v2, 0x41680000    # 14.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 705
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    const-string v10, "sans-serif-medium"

    const/4 v11, 0x0

    invoke-static {v10, v11}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 706
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 707
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 708
    iget-object v12, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    iget-object v13, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0xe

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 710
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    .line 711
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 712
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 713
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 714
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 715
    iget-object v12, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    iget-object v13, p0, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 717
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    .line 718
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 719
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-static {v10, v11}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 720
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 721
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 722
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 723
    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    const/16 v2, 0xc

    invoke-direct {p0, v1, v2, v11, v11}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 724
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    const v4, 0x33ffffff

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v3, v4, v1, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 725
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 726
    iget-object v7, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0x10

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 727
    return-void
.end method

.method private buildUi()V
    .locals 2

    .line 362
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 363
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 364
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 365
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addHeader()V

    .line 366
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addTabs()V

    .line 367
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addCrumbs()V

    .line 368
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addSearch()V

    .line 369
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addStat()V

    .line 370
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addList()V

    .line 371
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 372
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderCrumbs()V

    .line 373
    return-void

    .line 375
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->resolveTheme()V

    .line 376
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    .line 377
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 378
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 379
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    const-string v1, "ux_files_view"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 380
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addHeader()V

    .line 381
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addTabs()V

    .line 382
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addCrumbs()V

    .line 383
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addSearch()V

    .line 384
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addStat()V

    .line 385
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addList()V

    .line 386
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderCrumbs()V

    .line 387
    return-void
.end method

.method private canGoUp()Z
    .locals 2

    .line 343
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    .line 344
    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->underRoot(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 343
    :goto_0
    return v0
.end method

.method private chip(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 1422
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1423
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1424
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1425
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1426
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1427
    return-object v0
.end method

.method private confirmDelete(Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 4

    .line 1235
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v0, :cond_0

    .line 1236
    const-string v0, "\u6587\u4ef6\u5939\u5185\u7684\u6240\u6709\u5185\u5bb9\u90fd\u4f1a\u88ab\u5220\u9664\uff0c\u4e14\u65e0\u6cd5\u6062\u590d\u3002"

    goto :goto_0

    .line 1237
    :cond_0
    const-string v0, "\u6587\u4ef6\u5c06\u88ab\u6c38\u4e45\u5220\u9664\uff0c\u65e0\u6cd5\u6062\u590d\u3002"

    .line 1238
    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5220\u9664\u300c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u300d\uff1f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1239
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1240
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxFilesView$18;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxFilesView$18;-><init>(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 1241
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1248
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1249
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1250
    return-void
.end method

.method private static countChildren(Ljava/io/File;)I
    .locals 1

    .line 870
    const/4 v0, -0x1

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p0

    .line 871
    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    array-length v0, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return v0

    .line 872
    :catchall_0
    move-exception p0

    .line 873
    return v0
.end method

.method private static deleteRecursive(Ljava/io/File;)Z
    .locals 5

    .line 1254
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1255
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 1256
    if-eqz v1, :cond_0

    .line 1257
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 1258
    invoke-static {v4}, Lcom/termux/app/ux/UxFilesView;->deleteRecursive(Ljava/io/File;)Z

    .line 1257
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1262
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1263
    :catchall_0
    move-exception p0

    .line 1264
    return v0
.end method

.method private details(Ljava/io/File;)V
    .locals 5

    .line 1269
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1270
    const-string v1, "\u8def\u5f84\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1271
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1272
    const-string v1, "\u7c7b\u578b\n\u6587\u4ef6\u5939\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1273
    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->countChildren(Ljava/io/File;)I

    move-result v1

    .line 1274
    const-string v3, "\u5305\u542b\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-gez v1, :cond_0

    const-string v1, "\u65e0\u6cd5\u8bfb\u53d6"

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " \u9879"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1275
    goto :goto_1

    .line 1276
    :cond_1
    const-string v1, "\u7c7b\u578b\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxFilesView;->extOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u6587\u4ef6\n\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1277
    const-string v1, "\u5927\u5c0f\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxFilesView;->readableSize(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\uff08"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u5b57\u8282\uff09\n\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1279
    :goto_1
    const-string v1, "\u4fee\u6539\u65f6\u95f4\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxFilesView;->formatTime(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1280
    const-string v1, "\u6743\u9650\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->safeSymbolic(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->safeOctal(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1281
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1282
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1283
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1284
    const-string v1, "\u5173\u95ed"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxFilesView$19;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxFilesView$19;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)V

    .line 1285
    const-string p1, "\u590d\u5236\u8def\u5f84"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1294
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1295
    return-void
.end method

.method private dirFreeSpace(Ljava/io/File;)J
    .locals 2

    .line 879
    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 880
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 881
    :catchall_0
    move-exception p1

    .line 882
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private dp(F)I
    .locals 1

    .line 296
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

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

.method private static varargs eq(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 1877
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 1878
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1879
    const/4 p0, 0x1

    return p0

    .line 1877
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1882
    :cond_1
    return v1
.end method

.method private static extOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1843
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 1844
    if-lez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method private static formatTime(J)Ljava/lang/String;
    .locals 3

    .line 1831
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    .line 1832
    const-string p0, "-"

    return-object p0

    .line 1834
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1835
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 1836
    invoke-virtual {v1, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1837
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 1838
    const-string v0, "MM-dd HH:mm"

    goto :goto_0

    :cond_1
    const-string v0, "yyyy-MM-dd"

    .line 1839
    :goto_0
    new-instance v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v0, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private glyphView(II)Lcom/termux/app/ux/UxFilesView$Glyph;
    .locals 2

    .line 454
    new-instance v0, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1, p1, p2}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    .line 455
    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxFilesView$Glyph;->setInset(I)V

    .line 456
    return-object v0
.end method

.method private handleMenu(Lcom/termux/app/ux/UxFilesView$Entry;IZ)V
    .locals 2

    .line 1148
    nop

    .line 1149
    if-nez p2, :cond_0

    .line 1150
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->openEntry(Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 1151
    return-void

    .line 1153
    :cond_0
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    const/4 v1, 0x1

    if-nez v0, :cond_2

    .line 1154
    if-ne p2, v1, :cond_1

    .line 1155
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    const-string p2, "*/*"

    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxFilesView;->openWithSystem(Ljava/io/File;Ljava/lang/String;)Z

    .line 1156
    return-void

    .line 1154
    :cond_1
    const/4 v1, 0x2

    .line 1159
    :cond_2
    if-eqz p3, :cond_4

    .line 1160
    add-int/lit8 p3, v1, 0x1

    if-ne p2, v1, :cond_3

    .line 1161
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->openEditor(Ljava/io/File;)V

    .line 1162
    return-void

    .line 1160
    :cond_3
    move v1, p3

    .line 1165
    :cond_4
    add-int/lit8 p3, v1, 0x1

    if-ne p2, v1, :cond_5

    .line 1166
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->rename(Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 1167
    return-void

    .line 1169
    :cond_5
    add-int/lit8 v0, p3, 0x1

    if-ne p2, p3, :cond_6

    .line 1171
    :try_start_0
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p3, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/termux/app/ux/UxShellActivity;->copyToClipboard(Ljava/lang/String;)V

    .line 1172
    const-string p2, "\u5df2\u590d\u5236\u8def\u5f84"

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1175
    goto :goto_0

    .line 1173
    :catchall_0
    move-exception p2

    .line 1174
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1176
    :goto_0
    return-void

    .line 1178
    :cond_6
    add-int/lit8 p3, v0, 0x1

    if-ne p2, v0, :cond_7

    .line 1179
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->permissions(Ljava/io/File;)V

    .line 1180
    return-void

    .line 1182
    :cond_7
    add-int/lit8 v0, p3, 0x1

    if-ne p2, p3, :cond_8

    .line 1183
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->details(Ljava/io/File;)V

    .line 1184
    return-void

    .line 1186
    :cond_8
    iget-boolean p3, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-nez p3, :cond_a

    .line 1187
    add-int/lit8 p3, v0, 0x1

    if-ne p2, v0, :cond_9

    .line 1189
    :try_start_1
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/termux/app/ux/UxShellActivity;->openTerminalAt(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1192
    goto :goto_1

    .line 1190
    :catchall_1
    move-exception p1

    .line 1191
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u7ec8\u7aef"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1193
    :goto_1
    return-void

    .line 1187
    :cond_9
    move v0, p3

    .line 1196
    :cond_a
    if-ne p2, v0, :cond_b

    .line 1197
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->confirmDelete(Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 1199
    :cond_b
    return-void
.end method

.method private hasAccess()Z
    .locals 3

    .line 349
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->hasStorageAccess()Z

    move-result v2

    if-nez v2, :cond_0

    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v2, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    return v0

    .line 350
    :catchall_0
    move-exception v2

    .line 351
    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    if-ne v2, v1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private homeRoot()Ljava/io/File;
    .locals 2

    .line 319
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object v0

    .line 320
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 321
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 324
    :cond_0
    goto :goto_0

    .line 323
    :catchall_0
    move-exception v0

    .line 325
    :goto_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private kindColor(Ljava/lang/String;)I
    .locals 1

    .line 1900
    const-string v0, "dir"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1901
    iget-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz p1, :cond_0

    const p1, -0x804f01

    goto :goto_0

    :cond_0
    const p1, -0xc28101

    :goto_0
    return p1

    .line 1903
    :cond_1
    const-string v0, "image"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1904
    iget-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz p1, :cond_2

    const p1, -0xa02f86

    goto :goto_1

    :cond_2
    const p1, -0xd057b1

    :goto_1
    return p1

    .line 1906
    :cond_3
    const-string v0, "video"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1907
    iget-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz p1, :cond_4

    const p1, -0x3f7401

    goto :goto_2

    :cond_4
    const p1, -0x74ba2a

    :goto_2
    return p1

    .line 1909
    :cond_5
    const-string v0, "music"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1910
    iget-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz p1, :cond_6

    const/16 p1, -0x704c

    goto :goto_3

    :cond_6
    const p1, -0x29ba85

    :goto_3
    return p1

    .line 1912
    :cond_7
    const-string v0, "text"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1913
    iget-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz p1, :cond_8

    const p1, -0x4c4133

    goto :goto_4

    :cond_8
    const p1, -0x94897a

    :goto_4
    return p1

    .line 1915
    :cond_9
    const-string v0, "code"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1916
    iget-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz p1, :cond_a

    const p1, -0xa52e24

    goto :goto_5

    :cond_a
    const p1, -0xe3655a

    :goto_5
    return p1

    .line 1918
    :cond_b
    const-string v0, "archive"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 1919
    iget-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz p1, :cond_c

    const/16 p1, -0x3f9f

    goto :goto_6

    :cond_c
    const p1, -0x337be0

    :goto_6
    return p1

    .line 1921
    :cond_d
    iget-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz p1, :cond_e

    const p1, -0x655f56

    goto :goto_7

    :cond_e
    const p1, -0x837968

    :goto_7
    return p1
.end method

.method static kindOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 35

    .line 1849
    invoke-static/range {p0 .. p0}, Lcom/termux/app/ux/UxFilesView;->extOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1850
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "other"

    if-nez v1, :cond_0

    .line 1851
    return-object v2

    .line 1853
    :cond_0
    const-string v13, "tiff"

    const-string v14, "ico"

    const-string v3, "jpg"

    const-string v4, "jpeg"

    const-string v5, "png"

    const-string v6, "gif"

    const-string v7, "bmp"

    const-string v8, "webp"

    const-string v9, "svg"

    const-string v10, "heic"

    const-string v11, "heif"

    const-string v12, "tif"

    filled-new-array/range {v3 .. v14}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1854
    const-string v0, "image"

    return-object v0

    .line 1856
    :cond_1
    const-string v11, "m4v"

    const-string v12, "wmv"

    const-string v3, "mp4"

    const-string v4, "mkv"

    const-string v5, "webm"

    const-string v6, "mov"

    const-string v7, "avi"

    const-string v8, "3gp"

    const-string v9, "flv"

    const-string v10, "ts"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1857
    const-string v0, "video"

    return-object v0

    .line 1859
    :cond_2
    const-string v11, "wma"

    const-string v12, "mid"

    const-string v3, "mp3"

    const-string v4, "flac"

    const-string v5, "wav"

    const-string v6, "ogg"

    const-string v7, "m4a"

    const-string v8, "aac"

    const-string v9, "opus"

    const-string v10, "amr"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1860
    const-string v0, "music"

    return-object v0

    .line 1862
    :cond_3
    const-string v14, "deb"

    const-string v15, "iso"

    const-string v3, "zip"

    const-string v4, "rar"

    const-string v5, "7z"

    const-string v6, "tar"

    const-string v7, "gz"

    const-string v8, "tgz"

    const-string v9, "bz2"

    const-string v10, "xz"

    const-string v11, "zst"

    const-string v12, "jar"

    const-string v13, "apk"

    filled-new-array/range {v3 .. v15}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1863
    const-string v0, "archive"

    return-object v0

    .line 1865
    :cond_4
    const-string v33, "gradle"

    const-string v34, "mk"

    const-string v3, "java"

    const-string v4, "kt"

    const-string v5, "js"

    const-string v6, "ts"

    const-string v7, "py"

    const-string v8, "c"

    const-string v9, "h"

    const-string v10, "cpp"

    const-string v11, "hpp"

    const-string v12, "cs"

    const-string v13, "go"

    const-string v14, "rs"

    const-string v15, "rb"

    const-string v16, "php"

    const-string v17, "sh"

    const-string v18, "bash"

    const-string v19, "zsh"

    const-string v20, "lua"

    const-string v21, "css"

    const-string v22, "scss"

    const-string v23, "html"

    const-string v24, "htm"

    const-string v25, "xml"

    const-string v26, "json"

    const-string v27, "yml"

    const-string v28, "yaml"

    const-string v29, "toml"

    const-string v30, "ini"

    const-string v31, "conf"

    const-string v32, "sql"

    filled-new-array/range {v3 .. v34}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1868
    const-string v0, "code"

    return-object v0

    .line 1870
    :cond_5
    const-string v10, "nfo"

    const-string v11, "readme"

    const-string v3, "txt"

    const-string v4, "md"

    const-string v5, "log"

    const-string v6, "csv"

    const-string v7, "properties"

    const-string v8, "rst"

    const-string v9, "srt"

    filled-new-array/range {v3 .. v11}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesView;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1871
    const-string v0, "text"

    return-object v0

    .line 1873
    :cond_6
    return-object v2
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 1414
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1415
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1416
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1417
    iget p1, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1418
    return-object v0
.end method

.method private load()V
    .locals 4

    .line 814
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 815
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 817
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 818
    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->loadSeq:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxFilesView;->loadSeq:I

    .line 819
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->loaded:Z

    .line 820
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    if-eqz v3, :cond_1

    .line 821
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 823
    :cond_1
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/termux/app/ux/UxFilesView$12;

    invoke-direct {v3, p0, v0, v1}, Lcom/termux/app/ux/UxFilesView$12;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;I)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 865
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 866
    return-void
.end method

.method private lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 390
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 391
    int-to-float p1, p3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p1

    int-to-float p2, p4

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p2

    int-to-float p3, p5

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p3

    int-to-float p4, p6

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p4

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 392
    return-object v0
.end method

.method private metaOf(Lcom/termux/app/ux/UxFilesView$Entry;)Ljava/lang/String;
    .locals 3

    .line 1601
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v0, :cond_2

    .line 1602
    iget v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->childCount:I

    if-gez v0, :cond_0

    .line 1603
    const-string p1, "\u6587\u4ef6\u5939"

    return-object p1

    .line 1605
    :cond_0
    iget v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->childCount:I

    if-nez v0, :cond_1

    const-string p1, "\u7a7a\u6587\u4ef6\u5939"

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->childCount:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u9879"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1

    .line 1607
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->size:J

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesView;->readableSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->mtime:J

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesView;->formatTime(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static mimeOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1886
    const-string v0, "image"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1887
    const-string p0, "image/*"

    return-object p0

    .line 1889
    :cond_0
    const-string v0, "video"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1890
    const-string p0, "video/*"

    return-object p0

    .line 1892
    :cond_1
    const-string v0, "music"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1893
    const-string p0, "audio/*"

    return-object p0

    .line 1895
    :cond_2
    const-string p0, "*/*"

    return-object p0
.end method

.method private navigateTo(Ljava/io/File;)V
    .locals 1

    .line 799
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 803
    :cond_0
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 804
    const-string p1, ""

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    .line 805
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    .line 806
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 808
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->savePrefs()V

    .line 809
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderCrumbs()V

    .line 810
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 811
    return-void

    .line 800
    :cond_2
    :goto_0
    const-string p1, "\u65e0\u6cd5\u8fdb\u5165\u8be5\u76ee\u5f55"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 801
    return-void
.end method

.method private onTab(I)V
    .locals 1

    .line 533
    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 534
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->openFtp()V

    .line 535
    return-void

    .line 537
    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->switchRoot(I)V

    .line 538
    return-void
.end method

.method private openEditor(Ljava/io/File;)V
    .locals 3

    .line 1078
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    if-nez v0, :cond_0

    .line 1079
    new-instance v0, Lcom/termux/app/ux/UxTextEditor;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPageContainer()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxTextEditor;-><init>(Lcom/termux/app/ux/UxShellActivity;Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    .line 1081
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxTextEditor;->open(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1084
    goto :goto_0

    .line 1082
    :catchall_0
    move-exception p1

    .line 1083
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6253\u4e0d\u5f00\u8fd9\u4e2a\u6587\u4ef6\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1085
    :goto_0
    return-void
.end method

.method private openEntry(Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 2

    .line 1056
    if-nez p1, :cond_0

    .line 1057
    return-void

    .line 1059
    :cond_0
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v0, :cond_1

    .line 1060
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->navigateTo(Ljava/io/File;)V

    .line 1061
    return-void

    .line 1063
    :cond_1
    iget-object v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->kindOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1064
    const-string v1, "text"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "code"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 1068
    :cond_2
    const-string v1, "image"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "video"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "music"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1069
    :cond_3
    iget-object v1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->openWithSystem(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1070
    return-void

    .line 1073
    :cond_4
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->EntryMenu(Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 1074
    return-void

    .line 1065
    :cond_5
    :goto_0
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->openEditor(Ljava/io/File;)V

    .line 1066
    return-void
.end method

.method private openFtp()V
    .locals 4

    .line 1089
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    if-nez v0, :cond_0

    .line 1090
    new-instance v0, Lcom/termux/app/ux/UxFtpBrowser;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPageContainer()Landroid/view/ViewGroup;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    invoke-direct {v0, v1, v2, v3}, Lcom/termux/app/ux/UxFtpBrowser;-><init>(Lcom/termux/app/ux/UxShellActivity;Landroid/view/ViewGroup;Ljava/io/File;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    .line 1092
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser;->open()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1095
    goto :goto_0

    .line 1093
    :catchall_0
    move-exception v0

    .line 1094
    const-string v0, "FTP \u6d4f\u89c8\u5668\u4e0d\u53ef\u7528"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1096
    :goto_0
    return-void
.end method

.method private openWithSystem(Ljava/io/File;Ljava/lang/String;)Z
    .locals 3

    .line 1100
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-static {v1, p1}, Lcom/termux/app/ux/UxFileProvider;->uriFor(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 1101
    if-nez p1, :cond_0

    .line 1102
    return v0

    .line 1104
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1105
    invoke-virtual {v1, p1, p2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 1106
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1107
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {p2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1108
    return p1

    .line 1109
    :catchall_0
    move-exception p1

    .line 1110
    const-string p1, "\u6ca1\u6709\u53ef\u6253\u5f00\u8be5\u7c7b\u578b\u6587\u4ef6\u7684\u5e94\u7528"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1111
    return v0
.end method

.method private overflowMenu()V
    .locals 3

    .line 1441
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1442
    const-string v1, "\u6392\u5e8f\u65b9\u5f0f"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1443
    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    if-eqz v1, :cond_0

    const-string v1, "\u9690\u85cf\u9690\u85cf\u6587\u4ef6"

    goto :goto_0

    :cond_0
    const-string v1, "\u663e\u793a\u9690\u85cf\u6587\u4ef6"

    :goto_0
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1444
    const-string v1, "\u590d\u5236\u5f53\u524d\u8def\u5f84"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1445
    const-string v1, "\u6587\u4ef6\u8bbf\u95ee\u6743\u9650"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1446
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    .line 1447
    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/termux/app/ux/UxFilesView$25;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFilesView$25;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1476
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1477
    return-void
.end method

.method private paintChips([Landroid/widget/TextView;I)V
    .locals 7

    .line 1431
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_4

    .line 1432
    if-ne v1, p2, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    .line 1433
    :goto_1
    aget-object v3, p1, v1

    if-eqz v2, :cond_1

    const/4 v4, -0x1

    goto :goto_2

    :cond_1
    iget v4, p0, Lcom/termux/app/ux/UxFilesView;->textMain:I

    :goto_2
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1434
    if-eqz v2, :cond_2

    iget v3, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    goto :goto_3

    :cond_2
    iget v3, p0, Lcom/termux/app/ux/UxFilesView;->inputBg:I

    :goto_3
    const/16 v4, 0xa

    invoke-direct {p0, v3, v4, v0, v0}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    .line 1435
    aget-object v4, p1, v1

    new-instance v5, Landroid/graphics/drawable/RippleDrawable;

    .line 1436
    if-eqz v2, :cond_3

    const v2, 0x33ffffff

    goto :goto_4

    :cond_3
    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    const v6, 0xffffff

    and-int/2addr v2, v6

    const/high16 v6, 0x22000000

    or-int/2addr v2, v6

    :goto_4
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    const/4 v6, 0x0

    invoke-direct {v5, v2, v3, v6}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1435
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1431
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1438
    :cond_4
    return-void
.end method

.method private permissions(Ljava/io/File;)V
    .locals 5

    .line 1298
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1299
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 1300
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->safeOctal(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1301
    const-string v1, "\u4f8b\u5982 644"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1302
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1303
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1304
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1305
    const-string v2, "\u6743\u9650"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5f53\u524d\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1306
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->safeSymbolic(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->safeOctal(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u8f93\u5165\u516b\u8fdb\u5236\u6743\u9650\uff0c\u4f8b\u5982 644 / 755"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1307
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesView$20;

    invoke-direct {v2, p0, v0, p1}, Lcom/termux/app/ux/UxFilesView$20;-><init>(Lcom/termux/app/ux/UxFilesView;Landroid/widget/EditText;Ljava/io/File;)V

    .line 1308
    const-string p1, "\u5e94\u7528"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1320
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1321
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1322
    return-void
.end method

.method public static readableSize(J)Ljava/lang/String;
    .locals 7

    .line 1806
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 1807
    const-string p0, "-"

    return-object p0

    .line 1809
    :cond_0
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_1

    .line 1810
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

    .line 1812
    :cond_1
    long-to-double p0, p0

    .line 1813
    const-string v0, "TB"

    const-string v1, "PB"

    const-string v2, "KB"

    const-string v3, "MB"

    const-string v4, "GB"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 1814
    const/4 v1, -0x1

    .line 1815
    :goto_0
    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    cmpl-double v4, p0, v2

    if-ltz v4, :cond_2

    const/4 v4, 0x4

    if-ge v1, v4, :cond_2

    .line 1816
    div-double/2addr p0, v2

    .line 1817
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1820
    :cond_2
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmpl-double v6, p0, v2

    if-ltz v6, :cond_3

    .line 1821
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v5, [Ljava/lang/Object;

    aput-object p0, p1, v4

    const-string p0, "%.0f"

    invoke-static {v2, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1822
    :cond_3
    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    cmpl-double v6, p0, v2

    if-ltz v6, :cond_4

    .line 1823
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v5, [Ljava/lang/Object;

    aput-object p0, p1, v4

    const-string p0, "%.1f"

    invoke-static {v2, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1825
    :cond_4
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v5, [Ljava/lang/Object;

    aput-object p0, p1, v4

    const-string p0, "%.2f"

    invoke-static {v2, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 1827
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    aget-object p1, v0, v1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private rebuild()V
    .locals 0

    .line 300
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->buildUi()V

    .line 301
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 302
    return-void
.end method

.method private rename(Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 5

    .line 1202
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1203
    iget-object v1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1204
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1205
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 1206
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1207
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1208
    const-string v2, "\u91cd\u547d\u540d"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1209
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesView$17;

    invoke-direct {v2, p0, v0, p1}, Lcom/termux/app/ux/UxFilesView$17;-><init>(Lcom/termux/app/ux/UxFilesView;Landroid/widget/EditText;Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 1210
    const-string p1, "\u786e\u5b9a"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1230
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1231
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1232
    return-void
.end method

.method private renderCrumbs()V
    .locals 10

    .line 732
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 735
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 736
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    if-nez v0, :cond_1

    .line 737
    return-void

    .line 739
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 740
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 741
    :goto_0
    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 742
    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 743
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    invoke-virtual {v1, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 744
    goto :goto_1

    .line 746
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 747
    if-eqz v1, :cond_4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->underRoot(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 748
    goto :goto_1

    .line 750
    :cond_3
    nop

    .line 751
    goto :goto_0

    .line 752
    :cond_4
    :goto_1
    const/4 v1, 0x0

    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_b

    .line 753
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 754
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    if-ne v1, v4, :cond_5

    const/4 v4, 0x1

    goto :goto_3

    :cond_5
    const/4 v4, 0x0

    .line 755
    :goto_3
    if-lez v1, :cond_6

    .line 756
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 757
    const-string v7, "\u203a"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 758
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 759
    iget v7, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    const/16 v8, 0x99

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 760
    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v7

    invoke-virtual {v6, v8, v2, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 761
    iget-object v7, p0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 763
    :cond_6
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 764
    if-nez v1, :cond_7

    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->rootLabel()Ljava/lang/String;

    move-result-object v7

    goto :goto_4

    :cond_7
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    .line 765
    :goto_4
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_8

    .line 766
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    .line 768
    :cond_8
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 769
    const/high16 v7, 0x41480000    # 12.5f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 770
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 771
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 772
    const/high16 v5, 0x43160000    # 150.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 773
    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v7

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v9

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    invoke-virtual {v6, v7, v9, v5, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 774
    if-eqz v4, :cond_9

    iget v5, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    goto :goto_5

    :cond_9
    iget v5, p0, Lcom/termux/app/ux/UxFilesView;->textMain:I

    :goto_5
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 775
    nop

    .line 776
    nop

    .line 775
    const-string v5, "sans-serif"

    invoke-static {v5, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 777
    if-nez v4, :cond_a

    .line 778
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    iget v5, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    const v7, 0xffffff

    and-int/2addr v5, v7

    const/high16 v7, 0x22000000

    or-int/2addr v5, v7

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    iget v7, p0, Lcom/termux/app/ux/UxFilesView;->cardBg:I

    .line 779
    const/16 v8, 0x8

    invoke-direct {p0, v7, v8, v2, v2}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v4, v5, v7, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 778
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 780
    new-instance v4, Lcom/termux/app/ux/UxFilesView$10;

    invoke-direct {v4, p0, v3}, Lcom/termux/app/ux/UxFilesView$10;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)V

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 786
    :cond_a
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 752
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 788
    :cond_b
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->canGoUp()Z

    move-result v1

    if-eqz v1, :cond_c

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_6

    :cond_c
    const v1, 0x3ecccccd    # 0.4f

    :goto_6
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxFilesView$Glyph;->setAlpha(F)V

    .line 789
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxFilesView$11;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$11;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 794
    return-void

    .line 733
    :cond_d
    :goto_7
    return-void
.end method

.method private renderTabs()V
    .locals 9

    .line 509
    iget v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 510
    :goto_0
    const/4 v3, 0x0

    :goto_1
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->tabs:[Landroid/widget/TextView;

    array-length v4, v4

    if-ge v3, v4, :cond_6

    .line 511
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->tabs:[Landroid/widget/TextView;

    aget-object v4, v4, v3

    .line 512
    if-nez v4, :cond_1

    .line 513
    goto :goto_6

    .line 515
    :cond_1
    if-ne v3, v0, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    .line 516
    :goto_2
    if-eqz v5, :cond_3

    iget v6, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    goto :goto_3

    :cond_3
    iget v6, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    const/16 v7, 0xf0

    invoke-static {v6, v7}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result v6

    :goto_3
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 517
    const-string v6, "sans-serif"

    invoke-static {v6, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 519
    if-eqz v5, :cond_4

    .line 520
    iget v6, p0, Lcom/termux/app/ux/UxFilesView;->cardBg:I

    iget v7, p0, Lcom/termux/app/ux/UxFilesView;->stroke:I

    const/16 v8, 0xff

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result v7

    const/16 v8, 0xb

    invoke-direct {p0, v6, v8, v2, v7}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    goto :goto_4

    .line 522
    :cond_4
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 523
    invoke-virtual {v6, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 524
    const/high16 v7, 0x41300000    # 11.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 526
    :goto_4
    const v7, 0xffffff

    if-eqz v5, :cond_5

    iget v5, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    and-int/2addr v5, v7

    const/high16 v7, 0x1a000000

    or-int/2addr v5, v7

    goto :goto_5

    .line 527
    :cond_5
    iget v5, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    and-int/2addr v5, v7

    const/high16 v7, 0x22000000

    or-int/2addr v5, v7

    .line 528
    :goto_5
    new-instance v7, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    const/4 v8, 0x0

    invoke-direct {v7, v5, v6, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 510
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 530
    :cond_6
    return-void
.end method

.method private requestStorage()V
    .locals 1

    .line 1031
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->requestStorageAccess()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1034
    goto :goto_0

    .line 1032
    :catchall_0
    move-exception v0

    .line 1033
    const-string v0, "\u8bf7\u5230\u7cfb\u7edf\u8bbe\u7f6e\u91cc\u5f00\u542f\u6587\u4ef6\u8bbf\u95ee\u6743\u9650"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1035
    :goto_0
    return-void
.end method

.method private resolveTheme()V
    .locals 4

    .line 276
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->systemDark()Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    .line 277
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_0

    const v0, -0xedecea

    goto :goto_0

    :cond_0
    const v0, -0x80706

    :goto_0
    const-string v1, "uxBg"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->pageBg:I

    .line 278
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_1

    const v0, -0xe3e1de

    goto :goto_1

    :cond_1
    const/4 v0, -0x1

    :goto_1
    const-string v1, "uxSurface"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->cardBg:I

    .line 279
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_2

    const v0, -0xd5d2cd

    goto :goto_2

    :cond_2
    const v0, -0x161411

    :goto_2
    const-string v1, "uxDivider"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->stroke:I

    .line 280
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_3

    const v0, -0x191716

    goto :goto_3

    :cond_3
    const v0, -0xe9e7e3

    :goto_3
    const-string v1, "uxText"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->textMain:I

    .line 281
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_4

    const v0, -0x655f56

    goto :goto_4

    :cond_4
    const v0, -0x837968

    :goto_4
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    .line 282
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_5

    const v0, -0xdcd9d5

    goto :goto_5

    :cond_5
    const v0, -0x100e0b

    :goto_5
    const-string v1, "uxInputBg"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->inputBg:I

    .line 283
    const-string v0, "colorPrimary"

    const v1, -0xc28101

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    .line 284
    iget v0, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    if-ne v0, v1, :cond_7

    .line 286
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "ux_accent"

    const-string v2, "color"

    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 287
    if-eqz v0, :cond_6

    .line 288
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->accent:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    :cond_6
    goto :goto_6

    .line 290
    :catchall_0
    move-exception v0

    .line 293
    :cond_7
    :goto_6
    return-void
.end method

.method private rootDirFor(I)Ljava/io/File;
    .locals 1

    .line 329
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->homeRoot()Ljava/io/File;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->storageRoot()Ljava/io/File;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private rootLabel()Ljava/lang/String;
    .locals 2

    .line 356
    iget v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v0, "Termux \u4e3b\u76ee\u5f55"

    goto :goto_0

    :cond_0
    const-string v0, "\u5185\u90e8\u5b58\u50a8"

    :goto_0
    return-object v0
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 396
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 397
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 398
    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 399
    if-lez p3, :cond_0

    .line 400
    int-to-float p1, p3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 402
    :cond_0
    return-object v0
.end method

.method private roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 6

    .line 460
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 461
    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->cardBg:I

    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->stroke:I

    const/16 v3, 0xc

    const/4 v4, 0x1

    invoke-direct {p0, v1, v3, v4, v2}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 462
    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    const v3, 0xffffff

    and-int/2addr v2, v3

    const/high16 v3, 0x33000000

    or-int/2addr v2, v3

    .line 463
    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    const/4 v5, 0x0

    invoke-direct {v3, v2, v1, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 464
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 466
    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 467
    return-object v0
.end method

.method private safeOctal(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 1934
    :try_start_0
    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->modeOf(Ljava/io/File;)I

    move-result p1

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->octal(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1935
    :catchall_0
    move-exception p1

    .line 1936
    const-string p1, "-"

    return-object p1
.end method

.method private safeSymbolic(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 1926
    :try_start_0
    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->modeOf(Ljava/io/File;)I

    move-result p1

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->symbolic(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1927
    :catchall_0
    move-exception p1

    .line 1928
    const-string p1, "-"

    return-object p1
.end method

.method private savePrefs()V
    .locals 3

    .line 1039
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 1040
    return-void

    .line 1042
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sort_key"

    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    .line 1043
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sort_asc"

    iget-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    .line 1044
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "show_hidden"

    iget-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    .line 1045
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "root_mode"

    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    .line 1046
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_path"

    .line 1047
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    if-nez v2, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1048
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1050
    goto :goto_1

    .line 1049
    :catchall_0
    move-exception v0

    .line 1051
    :goto_1
    return-void
.end method

.method private showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    .line 1003
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    .line 1004
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1005
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1006
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1007
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateIcon:Lcom/termux/app/ux/UxFilesView$Glyph;

    const/4 p2, 0x7

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setKind(I)V

    .line 1008
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateIcon:Lcom/termux/app/ux/UxFilesView$Glyph;

    iget p2, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    const/16 p3, 0x66

    invoke-static {p2, p3}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setGlyphColor(I)V

    .line 1009
    if-nez p4, :cond_0

    .line 1010
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1011
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 1013
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1014
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1015
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    new-instance p2, Lcom/termux/app/ux/UxFilesView$15;

    invoke-direct {p2, p0, p5}, Lcom/termux/app/ux/UxFilesView$15;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1027
    :goto_0
    return-void
.end method

.method private sortDialog()V
    .locals 19

    .line 1325
    move-object/from16 v0, p0

    iget v1, v0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    filled-new-array {v1}, [I

    move-result-object v7

    .line 1326
    iget-boolean v1, v0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    const/4 v8, 0x1

    new-array v9, v8, [Z

    const/4 v10, 0x0

    aput-boolean v1, v9, v10

    .line 1327
    iget-boolean v1, v0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    new-array v11, v8, [Z

    aput-boolean v1, v11, v10

    .line 1329
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1330
    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1331
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-virtual {v12, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1333
    const-string v1, "\u6392\u5e8f\u4f9d\u636e"

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 1334
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v13, -0x2

    invoke-direct {v2, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1336
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1337
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1338
    const/4 v1, 0x3

    new-array v15, v1, [Landroid/widget/TextView;

    .line 1339
    const-string v2, "\u5927\u5c0f"

    const-string v3, "\u65f6\u95f4"

    const-string v4, "\u540d\u79f0"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 1340
    const/4 v3, 0x0

    :goto_0
    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v5, 0x42100000    # 36.0f

    const/high16 v6, 0x3f800000    # 1.0f

    if-ge v3, v1, :cond_0

    .line 1341
    nop

    .line 1342
    aget-object v1, v2, v3

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesView;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    aput-object v1, v15, v3

    .line 1343
    aget-object v1, v15, v3

    const/16 v17, 0x1

    new-instance v8, Lcom/termux/app/ux/UxFilesView$21;

    invoke-direct {v8, v0, v7, v3, v15}, Lcom/termux/app/ux/UxFilesView$21;-><init>(Lcom/termux/app/ux/UxFilesView;[II[Landroid/widget/TextView;)V

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1349
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {v1, v10, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1350
    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1351
    aget-object v4, v15, v3

    invoke-virtual {v14, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1340
    add-int/lit8 v3, v3, 0x1

    const/4 v1, 0x3

    const/4 v8, 0x1

    goto :goto_0

    .line 1353
    :cond_0
    const/16 v17, 0x1

    const/high16 v1, 0x42100000    # 36.0f

    const/4 v5, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v3, 0x42100000    # 36.0f

    const/4 v1, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    const/high16 v16, 0x42100000    # 36.0f

    const/4 v3, 0x0

    const/high16 v18, 0x41000000    # 8.0f

    const/16 v4, 0x8

    const/high16 v13, 0x42100000    # 36.0f

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1355
    const-string v1, "\u987a\u5e8f"

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v14

    .line 1356
    const/4 v1, -0x1

    const/16 v4, 0xe

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1358
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1359
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1360
    const/4 v1, 0x2

    new-array v2, v1, [Landroid/widget/TextView;

    .line 1361
    const-string v3, "\u5347\u5e8f"

    const-string v4, "\u964d\u5e8f"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 1362
    const/4 v4, 0x0

    :goto_1
    if-ge v4, v1, :cond_2

    .line 1363
    if-nez v4, :cond_1

    const/4 v5, 0x1

    goto :goto_2

    :cond_1
    const/4 v5, 0x0

    .line 1364
    :goto_2
    aget-object v6, v3, v4

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxFilesView;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    aput-object v6, v2, v4

    .line 1365
    aget-object v6, v2, v4

    new-instance v1, Lcom/termux/app/ux/UxFilesView$22;

    invoke-direct {v1, v0, v9, v5, v2}, Lcom/termux/app/ux/UxFilesView$22;-><init>(Lcom/termux/app/ux/UxFilesView;[ZZ[Landroid/widget/TextView;)V

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1371
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {v1, v10, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1372
    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1373
    aget-object v6, v2, v4

    invoke-virtual {v14, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1362
    add-int/lit8 v4, v4, 0x1

    const/4 v1, 0x2

    goto :goto_1

    .line 1375
    :cond_2
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x1

    move-object v3, v2

    const/4 v2, -0x2

    move-object v4, v3

    const/4 v3, 0x0

    move-object v13, v4

    const/16 v4, 0x8

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1377
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1378
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1379
    const/16 v1, 0x10

    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1380
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1381
    const-string v2, "\u663e\u793a\u9690\u85cf\u6587\u4ef6"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1382
    const/high16 v2, 0x41580000    # 13.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1383
    iget v2, v0, Lcom/termux/app/ux/UxFilesView;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1384
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v10, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1385
    new-instance v1, Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 1386
    aget-boolean v2, v11, v10

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 1387
    new-instance v2, Lcom/termux/app/ux/UxFilesView$23;

    invoke-direct {v2, v0, v11}, Lcom/termux/app/ux/UxFilesView$23;-><init>(Lcom/termux/app/ux/UxFilesView;[Z)V

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1392
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1393
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0x12

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1395
    aget v1, v7, v10

    invoke-direct {v0, v15, v1}, Lcom/termux/app/ux/UxFilesView;->paintChips([Landroid/widget/TextView;I)V

    .line 1396
    aget-boolean v1, v9, v10

    xor-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v13, v1}, Lcom/termux/app/ux/UxFilesView;->paintChips([Landroid/widget/TextView;I)V

    .line 1398
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1399
    invoke-virtual {v1, v12}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesView$24;

    invoke-direct {v2, v0, v7, v9, v11}, Lcom/termux/app/ux/UxFilesView$24;-><init>(Lcom/termux/app/ux/UxFilesView;[I[Z[Z)V

    .line 1400
    const-string v3, "\u5b8c\u6210"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1409
    const-string v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1410
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1411
    return-void
.end method

.method private storageRoot()Ljava/io/File;
    .locals 2

    .line 308
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 309
    if-eqz v0, :cond_0

    .line 310
    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 313
    :cond_0
    goto :goto_0

    .line 312
    :catchall_0
    move-exception v0

    .line 314
    :goto_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private switchRoot(I)V
    .locals 1

    .line 542
    iget v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    if-ne p1, v0, :cond_3

    .line 543
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->rootDirFor(I)Ljava/io/File;

    move-result-object p1

    .line 544
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 547
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    if-eqz p1, :cond_1

    .line 548
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    .line 550
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u7ecf\u5728"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->rootLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u4e86"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    goto :goto_1

    .line 545
    :cond_2
    :goto_0
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->navigateTo(Ljava/io/File;)V

    .line 552
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderTabs()V

    .line 553
    return-void

    .line 555
    :cond_3
    iput p1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    .line 556
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->rootDirFor(I)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    .line 557
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 558
    const-string p1, ""

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    .line 559
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_4

    .line 560
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 562
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->savePrefs()V

    .line 563
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderTabs()V

    .line 564
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderCrumbs()V

    .line 565
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 566
    return-void
.end method

.method private systemDark()Z
    .locals 2

    .line 250
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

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

    :goto_0
    return v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 256
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 257
    if-nez p1, :cond_0

    .line 258
    return p2

    .line 260
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 261
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 262
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 264
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 266
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 267
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 271
    :cond_2
    goto :goto_0

    .line 270
    :catchall_0
    move-exception p1

    .line 272
    :goto_0
    return p2
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 1946
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1949
    goto :goto_0

    .line 1947
    :catchall_0
    move-exception v0

    .line 1948
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1950
    :goto_0
    return-void
.end method

.method private underRoot(Ljava/io/File;)Z
    .locals 3

    .line 334
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    .line 335
    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->rootDirFor(I)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    .line 336
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    return v0

    .line 337
    :catchall_0
    move-exception p1

    .line 338
    return v0
.end method

.method private updateHeaderStats()V
    .locals 9

    .line 935
    nop

    .line 936
    nop

    .line 937
    nop

    .line 938
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move-wide v5, v2

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/termux/app/ux/UxFilesView$Entry;

    .line 939
    iget-boolean v8, v7, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v8, :cond_0

    .line 940
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 942
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 943
    iget-wide v7, v7, Lcom/termux/app/ux/UxFilesView$Entry;->size:J

    add-long/2addr v5, v7

    .line 945
    :goto_1
    goto :goto_0

    .line 946
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 947
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " \u4e2a\u6587\u4ef6\u5939 \u00b7 "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " \u4e2a\u6587\u4ef6"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 949
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    .line 950
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 951
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const-string v7, " \u9879"

    if-lez v1, :cond_3

    .line 952
    const-string v1, "\u5339\u914d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v8, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 954
    :cond_3
    const-string v1, "\u5171 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v8, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 956
    :goto_2
    if-lez v4, :cond_4

    .line 957
    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxFilesView;->readableSize(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 959
    :cond_4
    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    if-nez v1, :cond_5

    iget-wide v4, p0, Lcom/termux/app/ux/UxFilesView;->freeBytes:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_5

    .line 960
    const-string v1, " \u00b7 \u53ef\u7528 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/termux/app/ux/UxFilesView;->freeBytes:J

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxFilesView;->readableSize(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 962
    :cond_5
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 964
    :cond_6
    return-void
.end method

.method private updateState()V
    .locals 14

    .line 967
    iget v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 968
    :goto_0
    if-eqz v0, :cond_1

    .line 969
    const-string v6, "\u53bb\u6388\u6743"

    const/4 v7, 0x0

    const/4 v3, 0x0

    const-string v4, "\u9700\u8981\u6587\u4ef6\u8bbf\u95ee\u6743\u9650"

    const-string v5, "\u6388\u6743\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u6743\u9650\u300d\u540e\u624d\u80fd\u6d4f\u89c8\u5185\u90e8\u5b58\u50a8\u3002"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/termux/app/ux/UxFilesView;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 971
    move-object v8, v2

    return-void

    .line 973
    :cond_1
    move-object v8, p0

    iget-boolean v0, v8, Lcom/termux/app/ux/UxFilesView;->loaded:Z

    if-nez v0, :cond_2

    .line 974
    const-string v12, "\u91cd\u8bd5"

    const/4 v13, 0x0

    const/4 v9, 0x3

    const-string v10, "\u65e0\u6cd5\u8bfb\u53d6\u8fd9\u4e2a\u6587\u4ef6\u5939"

    const-string v11, "\u53ef\u80fd\u5df2\u88ab\u5220\u9664\u6216\u6ca1\u6709\u8bfb\u53d6\u6743\u9650\u3002"

    invoke-direct/range {v8 .. v13}, Lcom/termux/app/ux/UxFilesView;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 975
    return-void

    .line 977
    :cond_2
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 978
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 979
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v9, 0x2

    const-string v10, "\u6ca1\u6709\u5339\u914d\u7684\u6587\u4ef6"

    const-string v11, "\u6362\u4e2a\u5173\u952e\u8bcd\u8bd5\u8bd5\uff0c\u53ea\u5728\u5f53\u524d\u6587\u4ef6\u5939\u5185\u641c\u7d22\u3002"

    invoke-direct/range {v8 .. v13}, Lcom/termux/app/ux/UxFilesView;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_1

    .line 981
    :cond_3
    iget-boolean v0, v8, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    if-nez v0, :cond_4

    iget v0, v8, Lcom/termux/app/ux/UxFilesView;->hiddenCount:I

    if-lez v0, :cond_4

    .line 982
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8fd9\u91cc\u6709 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v8, Lcom/termux/app/ux/UxFilesView;->hiddenCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u70b9\u53f7\u5f00\u5934\u7684\u9690\u85cf\u9879\uff0c\u663e\u793a\u540e\u53ef\u89c1\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-instance v13, Lcom/termux/app/ux/UxFilesView$14;

    invoke-direct {v13, p0}, Lcom/termux/app/ux/UxFilesView$14;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    const/4 v9, 0x1

    const-string v10, "\u53ea\u6709\u9690\u85cf\u6587\u4ef6"

    const-string v12, "\u663e\u793a\u9690\u85cf\u6587\u4ef6"

    invoke-direct/range {v8 .. v13}, Lcom/termux/app/ux/UxFilesView;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    move-object v8, p0

    goto :goto_1

    .line 992
    :cond_4
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v9, 0x1

    const-string v10, "\u8fd9\u4e2a\u6587\u4ef6\u5939\u662f\u7a7a\u7684"

    const-string v11, "\u901a\u8fc7 Web \u6587\u4ef6\u670d\u52a1\u5668\u6216 FTP \u4f20\u70b9\u4e1c\u897f\u8fdb\u6765\u3002"

    move-object v8, p0

    invoke-direct/range {v8 .. v13}, Lcom/termux/app/ux/UxFilesView;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 995
    :goto_1
    return-void

    .line 997
    :cond_5
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 998
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 999
    return-void
.end method

.method private static withAlpha(II)I
    .locals 1

    .line 1941
    const v0, 0xffffff

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public onBackPressed()Z
    .locals 3

    .line 212
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 213
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser;->onBackPressed()Z

    .line 214
    return v1

    .line 216
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxTextEditor;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 217
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxTextEditor;->attemptClose()V

    .line 218
    return v1

    .line 220
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 221
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 222
    return v1

    .line 224
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->canGoUp()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 225
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->navigateTo(Ljava/io/File;)V

    .line 226
    return v1

    .line 228
    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 2

    .line 189
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->buildUi()V

    .line 190
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->root:Landroid/view/View;

    .line 192
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 193
    return-void
.end method

.method public onHide()V
    .locals 0

    .line 208
    return-void
.end method

.method public onShow()V
    .locals 2

    .line 197
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    .line 198
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->resolveTheme()V

    .line 199
    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eq v0, v1, :cond_0

    .line 200
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->rebuild()V

    .line 201
    return-void

    .line 203
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 204
    return-void
.end method

.method public openStorageNow()V
    .locals 1

    .line 233
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    .line 234
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->rootDirFor(I)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    .line 235
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 236
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->savePrefs()V

    .line 237
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderTabs()V

    .line 238
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderCrumbs()V

    .line 239
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 240
    return-void
.end method

.method public refresh()V
    .locals 0

    .line 244
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 245
    return-void
.end method
