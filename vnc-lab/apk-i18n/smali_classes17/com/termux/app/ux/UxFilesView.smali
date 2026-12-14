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
.field private static final F_ACCENT:I

.field private static final F_CARD_DARK:I

.field private static final F_CARD_LIGHT:I

.field private static final F_DIM_DARK:I

.field private static final F_DIM_LIGHT:I

.field private static final F_INPUT_DARK:I

.field private static final F_INPUT_LIGHT:I

.field private static final F_PAGE_DARK:I

.field private static final F_PAGE_LIGHT:I

.field private static final F_STROKE_DARK:I

.field private static final F_STROKE_LIGHT:I

.field private static final F_TEXT_DARK:I

.field private static final F_TEXT_LIGHT:I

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

.field private clipMove:Z

.field private final clipSources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private final collator:Ljava/text/Collator;

.field private crumbBar:Landroid/widget/LinearLayout;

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

.field private multiMode:Z

.field private pageBg:I

.field private pasteBtn:Landroid/widget/TextView;

.field private prefs:Landroid/content/SharedPreferences;

.field private query:Ljava/lang/String;

.field private rootDir:Ljava/io/File;

.field private rootMode:I

.field private searchBox:Landroid/widget/EditText;

.field private selBar:Landroid/widget/LinearLayout;

.field private selCount:Landroid/widget/TextView;

.field private final selectedPaths:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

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
.method static constructor <clinit>()V
    .locals 1

    .line 75
    sget v0, Lcom/termux/app/ux/UxTokens;->BG:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_PAGE_DARK:I

    .line 76
    sget v0, Lcom/termux/app/ux/UxTokens;->BG:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_PAGE_LIGHT:I

    .line 77
    sget v0, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_CARD_DARK:I

    .line 78
    sget v0, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_CARD_LIGHT:I

    .line 79
    sget v0, Lcom/termux/app/ux/UxTokens;->BORDER:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_STROKE_DARK:I

    .line 80
    sget v0, Lcom/termux/app/ux/UxTokens;->BORDER:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_STROKE_LIGHT:I

    .line 81
    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_TEXT_DARK:I

    .line 82
    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_TEXT_LIGHT:I

    .line 83
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_DIM_DARK:I

    .line 84
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_DIM_LIGHT:I

    .line 85
    sget v0, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_INPUT_DARK:I

    .line 86
    sget v0, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_INPUT_LIGHT:I

    .line 87
    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    sput v0, Lcom/termux/app/ux/UxFilesView;->F_ACCENT:I

    return-void
.end method

.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 5

    .line 174
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 110
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->main:Landroid/os/Handler;

    .line 111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->all:Ljava/util/List;

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    .line 113
    new-instance v0, Lcom/termux/app/ux/UxFilesView$Adapter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/termux/app/ux/UxFilesView$Adapter;-><init>(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$1;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->adapter:Lcom/termux/app/ux/UxFilesView$Adapter;

    .line 114
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-static {v0}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->collator:Ljava/text/Collator;

    .line 119
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    .line 120
    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    .line 121
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    .line 122
    iput-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    .line 123
    const-string v3, ""

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    .line 124
    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->loadSeq:I

    .line 125
    iput-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->loaded:Z

    .line 126
    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lcom/termux/app/ux/UxFilesView;->freeBytes:J

    .line 127
    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->hiddenCount:I

    .line 130
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesView;->clipSources:Ljava/util/List;

    .line 135
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesView;->selectedPaths:Ljava/util/Set;

    .line 150
    const/4 v3, 0x3

    new-array v3, v3, [Landroid/widget/TextView;

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesView;->tabs:[Landroid/widget/TextView;

    .line 175
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    .line 177
    :try_start_0
    const-string v3, "uxfiles"

    invoke-virtual {p1, v3, v0}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    .line 178
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "sort_key"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    .line 179
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "sort_asc"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, p0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    .line 180
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "show_hidden"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    .line 181
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "root_mode"

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->hasStorageAccess()Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    invoke-interface {v3, v4, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    goto :goto_1

    .line 182
    :catchall_0
    move-exception p1

    .line 184
    :goto_1
    iget p1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    if-eq p1, v2, :cond_1

    .line 185
    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    .line 187
    :cond_1
    iget p1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->rootDirFor(I)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    .line 188
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 191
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

    .line 192
    :goto_3
    if-eqz v1, :cond_3

    .line 193
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 194
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->underRoot(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 195
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 199
    :cond_3
    goto :goto_4

    .line 198
    :catchall_1
    move-exception p1

    .line 200
    :goto_4
    return-void
.end method

.method private EntryMenu(Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 5

    .line 1227
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    .line 1228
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
    move v0, v1

    .line 1229
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1230
    const-string v3, "\u6253\u5f00"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1231
    iget-boolean v3, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-nez v3, :cond_2

    .line 1232
    const-string v3, "\u7528\u5176\u4ed6\u5e94\u7528\u6253\u5f00"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1234
    :cond_2
    if-eqz v0, :cond_3

    .line 1235
    const-string v3, "\u7f16\u8f91\u6587\u672c"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1237
    :cond_3
    const-string v3, "\u590d\u5236"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1238
    const-string v3, "\u79fb\u52a8"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1239
    const-string v3, "\u91cd\u547d\u540d"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1240
    const-string v3, "\u590d\u5236\u8def\u5f84"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1241
    const-string v3, "\u6743\u9650"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1242
    const-string v3, "\u8be6\u60c5"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1243
    const-string v3, "\u591a\u9009"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1244
    iget-boolean v3, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-nez v3, :cond_4

    .line 1245
    const-string v3, "\u5728\u7ec8\u7aef\u6253\u5f00"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1247
    :cond_4
    const-string v3, "\u5220\u9664"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1249
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v4, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    .line 1250
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/String;

    .line 1251
    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    new-instance v4, Lcom/termux/app/ux/UxFilesView$22;

    invoke-direct {v4, p0, p1, v2, v0}, Lcom/termux/app/ux/UxFilesView$22;-><init>(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;Ljava/util/List;Z)V

    invoke-virtual {v3, v1, v4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1256
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1257
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1258
    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->sortDialog()V

    return-void
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->selectAll()V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxFilesView;Z)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->copySelected(Z)V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->confirmDeleteSelected()V

    return-void
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxFilesView;Z)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->setMultiMode(Z)V

    return-void
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxFilesView;)Ljava/lang/String;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxFilesView;)Lcom/termux/app/ux/UxFilesView$Glyph;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxFilesView;Z)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->applyFilter(Z)V

    return-void
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxFilesView;)Landroid/widget/EditText;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxFilesView;)Z
    .locals 0

    .line 72
    iget-boolean p0, p0, Lcom/termux/app/ux/UxFilesView;->multiMode:Z

    return p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    return-void
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toggleSelected(Lcom/termux/app/ux/UxFilesView$Entry;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->openEntry(Lcom/termux/app/ux/UxFilesView$Entry;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->EntryMenu(Lcom/termux/app/ux/UxFilesView$Entry;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxFilesView;)Landroid/widget/HorizontalScrollView;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    return-object p0
.end method

.method static synthetic access$2400(Ljava/io/File;)I
    .locals 0

    .line 72
    invoke-static {p0}, Lcom/termux/app/ux/UxFilesView;->countChildren(Ljava/io/File;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2500(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 72
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->loadSeq:I

    return p0
.end method

.method static synthetic access$2602(Lcom/termux/app/ux/UxFilesView;Z)Z
    .locals 0

    .line 72
    iput-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->loaded:Z

    return p1
.end method

.method static synthetic access$2700(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->all:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/termux/app/ux/UxFilesView;)Landroid/widget/ProgressBar;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$2902(Lcom/termux/app/ux/UxFilesView;J)J
    .locals 0

    .line 72
    iput-wide p1, p0, Lcom/termux/app/ux/UxFilesView;->freeBytes:J

    return-wide p1
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->overflowMenu()V

    return-void
.end method

.method static synthetic access$3000(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)J
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dirFreeSpace(Ljava/io/File;)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$3100(Lcom/termux/app/ux/UxFilesView;)Landroid/os/Handler;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/termux/app/ux/UxFilesView;)Ljava/text/Collator;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->collator:Ljava/text/Collator;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/termux/app/ux/UxFilesView;)Z
    .locals 0

    .line 72
    iget-boolean p0, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    return p0
.end method

.method static synthetic access$3302(Lcom/termux/app/ux/UxFilesView;Z)Z
    .locals 0

    .line 72
    iput-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    return p1
.end method

.method static synthetic access$3400(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->savePrefs()V

    return-void
.end method

.method static synthetic access$3500(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 72
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    return p0
.end method

.method static synthetic access$3600(Lcom/termux/app/ux/UxFilesView;)Z
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->hasAccess()Z

    move-result p0

    return p0
.end method

.method static synthetic access$3700(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->requestStorage()V

    return-void
.end method

.method static synthetic access$3800(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;Ljava/lang/String;Z)V
    .locals 0

    .line 72
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxFilesView;->handleMenu(Lcom/termux/app/ux/UxFilesView$Entry;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$3900(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->deleteSelected(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxFilesView;I)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->onTab(I)V

    return-void
.end method

.method static synthetic access$4000(Ljava/io/File;)Z
    .locals 0

    .line 72
    invoke-static {p0}, Lcom/termux/app/ux/UxFilesView;->deleteRecursive(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$4100(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->clearClipboard()V

    return-void
.end method

.method static synthetic access$4200(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;Ljava/io/File;Z)V
    .locals 0

    .line 72
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxFilesView;->performPaste(Ljava/util/List;Ljava/io/File;Z)V

    return-void
.end method

.method static synthetic access$4300(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 72
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxFilesView;->uniqueName(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4400(Ljava/io/File;Ljava/io/File;)Z
    .locals 0

    .line 72
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxFilesView;->copyRecursive(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$4500(Lcom/termux/app/ux/UxFilesView;[Landroid/widget/TextView;I)V
    .locals 0

    .line 72
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxFilesView;->paintChips([Landroid/widget/TextView;I)V

    return-void
.end method

.method static synthetic access$4602(Lcom/termux/app/ux/UxFilesView;I)I
    .locals 0

    .line 72
    iput p1, p0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    return p1
.end method

.method static synthetic access$4702(Lcom/termux/app/ux/UxFilesView;Z)Z
    .locals 0

    .line 72
    iput-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    return p1
.end method

.method static synthetic access$4800(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$4900(Lcom/termux/app/ux/UxFilesView;F)I
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxFilesView;)Z
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->canGoUp()Z

    move-result p0

    return p0
.end method

.method static synthetic access$5000(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 72
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    return p0
.end method

.method static synthetic access$5100(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 72
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    return p0
.end method

.method static synthetic access$5200(Lcom/termux/app/ux/UxFilesView;IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 72
    invoke-direct/range {p0 .. p6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5300(II)I
    .locals 0

    .line 72
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$5400(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)Z
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->isSelected(Lcom/termux/app/ux/UxFilesView$Entry;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$5500(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)I
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->kindColor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$5600(Lcom/termux/app/ux/UxFilesView;IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 72
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5700(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)Ljava/lang/String;
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->metaOf(Lcom/termux/app/ux/UxFilesView$Entry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5800(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 72
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->textMain:I

    return p0
.end method

.method static synthetic access$5900(Lcom/termux/app/ux/UxFilesView;)Z
    .locals 0

    .line 72
    iget-boolean p0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    return p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxFilesView;)Ljava/io/File;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$6000(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 72
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->cardBg:I

    return p0
.end method

.method static synthetic access$6100(Lcom/termux/app/ux/UxFilesView;)I
    .locals 0

    .line 72
    iget p0, p0, Lcom/termux/app/ux/UxFilesView;->stroke:I

    return p0
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->navigateTo(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->confirmPaste()V

    return-void
.end method

.method private addCrumbs()V
    .locals 16

    .line 587
    move-object/from16 v0, p0

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 588
    iput-object v7, v0, Lcom/termux/app/ux/UxFilesView;->crumbBar:Landroid/widget/LinearLayout;

    .line 589
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 590
    const/16 v9, 0x10

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 591
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    const/high16 v10, 0x41400000    # 12.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    invoke-virtual {v7, v2, v3, v1, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 593
    new-instance v1, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    const/4 v3, 0x5

    iget v4, v0, Lcom/termux/app/ux/UxFilesView;->accent:I

    invoke-direct {v1, v2, v3, v4}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    iput-object v1, v0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 594
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    const/high16 v11, 0x41000000    # 8.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setInset(I)V

    .line 595
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    iget v3, v0, Lcom/termux/app/ux/UxFilesView;->accent:I

    const v4, 0xffffff

    and-int/2addr v3, v4

    const/high16 v4, 0x33000000

    or-int/2addr v3, v4

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    iget v4, v0, Lcom/termux/app/ux/UxFilesView;->cardBg:I

    iget v5, v0, Lcom/termux/app/ux/UxFilesView;->stroke:I

    .line 596
    const/16 v6, 0xa

    const/4 v12, 0x1

    invoke-direct {v0, v4, v6, v12, v5}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/4 v13, 0x0

    invoke-direct {v2, v3, v4, v13}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 595
    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 597
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v2, Lcom/termux/app/ux/UxFilesView$5;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxFilesView$5;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 606
    iget-object v14, v0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    const/high16 v15, 0x42080000    # 34.0f

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 608
    new-instance v1, Landroid/widget/HorizontalScrollView;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    .line 609
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v1, v8}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 610
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v1, v8}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 611
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    .line 612
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 613
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 614
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v3, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 615
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->crumbScroll:Landroid/widget/HorizontalScrollView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v8, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 619
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    .line 620
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    const-string v2, "\u7c98\u8d34"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 621
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 622
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 623
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    sget v2, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 624
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 625
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 626
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 627
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 628
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    const v3, 0x22ffffff

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    iget-object v4, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    sget v5, Lcom/termux/app/ux/UxTokens;->INK:I

    .line 629
    const/16 v6, 0x3e7

    invoke-static {v4, v5, v6}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-direct {v2, v3, v4, v13}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 628
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 630
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/termux/app/ux/UxFilesView$6;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxFilesView$6;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 635
    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x2

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 636
    invoke-direct {v0}, Lcom/termux/app/ux/UxFilesView;->renderClipboard()V

    .line 638
    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 639
    invoke-direct {v0}, Lcom/termux/app/ux/UxFilesView;->addSelectionBar()V

    .line 640
    return-void
.end method

.method private addHeader()V
    .locals 14

    .line 423
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 424
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 425
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 426
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-virtual {v0, v4, v3, v5, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 428
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 429
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 430
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 431
    const-string v6, "\u6587\u4ef6"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 432
    const/high16 v6, 0x41d00000    # 26.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 433
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 434
    const v6, -0x43dc28f6    # -0.01f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 435
    sget v6, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 436
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 437
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 439
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    .line 440
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 441
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    iget v6, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 442
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 443
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 444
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

    .line 445
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 447
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 448
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 449
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 450
    const/4 v1, 0x2

    iget v2, v7, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxFilesView;->glyphView(II)Lcom/termux/app/ux/UxFilesView$Glyph;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesView$1;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFilesView$1;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxFilesView;->roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 454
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

    .line 450
    invoke-virtual {v3, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 455
    const/4 v1, 0x3

    iget v5, v7, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-direct {p0, v1, v5}, Lcom/termux/app/ux/UxFilesView;->glyphView(II)Lcom/termux/app/ux/UxFilesView$Glyph;

    move-result-object v1

    new-instance v5, Lcom/termux/app/ux/UxFilesView$2;

    invoke-direct {v5, p0}, Lcom/termux/app/ux/UxFilesView$2;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-direct {p0, v1, v5}, Lcom/termux/app/ux/UxFilesView;->roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 459
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v9

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v12

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 455
    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    const/4 v1, 0x4

    iget v4, v7, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-direct {p0, v1, v4}, Lcom/termux/app/ux/UxFilesView;->glyphView(II)Lcom/termux/app/ux/UxFilesView$Glyph;

    move-result-object v1

    new-instance v4, Lcom/termux/app/ux/UxFilesView$3;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxFilesView$3;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-direct {p0, v1, v4}, Lcom/termux/app/ux/UxFilesView;->roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 464
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v9

    const/4 v12, 0x0

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 460
    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 467
    iget-object v1, v7, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    return-void
.end method

.method private addList()V
    .locals 7

    .line 762
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->listWrap:Landroid/widget/FrameLayout;

    .line 763
    new-instance v0, Landroid/widget/ListView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    .line 764
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->adapter:Lcom/termux/app/ux/UxFilesView$Adapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 765
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 766
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 767
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 768
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 769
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

    .line 770
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/termux/app/ux/UxFilesView$14;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$14;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 780
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/termux/app/ux/UxFilesView$15;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$15;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 791
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->listWrap:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 793
    new-instance v0, Landroid/widget/ProgressBar;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    const/4 v3, 0x0

    const v6, 0x1010078

    invoke-direct {v0, v1, v3, v6}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    .line 794
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 795
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 796
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->listWrap:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    const/16 v6, 0x30

    invoke-direct {v3, v5, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 798
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->buildStateBox()V

    .line 799
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->listWrap:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 801
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->listWrap:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v5, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 802
    return-void
.end method

.method private addSearch()V
    .locals 14

    .line 702
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 703
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 704
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 705
    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 706
    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    sget v4, Lcom/termux/app/ux/UxTokens;->BORDER:I

    const/16 v5, 0x3e7

    const/4 v6, 0x1

    invoke-direct {p0, v2, v5, v6, v4}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 707
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 709
    new-instance v4, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    iget v7, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-direct {v4, v5, v1, v7}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    .line 710
    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v9

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v12

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v7, p0

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 712
    new-instance v4, Landroid/widget/EditText;

    iget-object v5, v7, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    .line 713
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 714
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    const-string v5, "\u641c\u7d22\u5f53\u524d\u6587\u4ef6\u5939"

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 715
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    iget v5, v7, Lcom/termux/app/ux/UxFilesView;->textDim:I

    const/16 v8, 0xcc

    invoke-static {v5, v8}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 716
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    iget v5, v7, Lcom/termux/app/ux/UxFilesView;->textMain:I

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 717
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    const/high16 v5, 0x41580000    # 13.5f

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextSize(F)V

    .line 718
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 719
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setInputType(I)V

    .line 720
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v4, v1, v1, v1, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 721
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setMinHeight(I)V

    .line 722
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setMinimumHeight(I)V

    .line 723
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setIncludeFontPadding(Z)V

    .line 724
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    new-instance v5, Lcom/termux/app/ux/UxFilesView$12;

    invoke-direct {v5, p0}, Lcom/termux/app/ux/UxFilesView$12;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 737
    iget-object v4, v7, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42280000    # 42.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    invoke-direct {v5, v1, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 739
    new-instance v1, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v2, v7, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    const/4 v4, 0x6

    iget v5, v7, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-direct {v1, v2, v4, v5}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    iput-object v1, v7, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 740
    iget-object v1, v7, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setInset(I)V

    .line 741
    iget-object v1, v7, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setVisibility(I)V

    .line 742
    iget-object v1, v7, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v2, Lcom/termux/app/ux/UxFilesView$13;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFilesView$13;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 747
    iget-object v1, v7, Lcom/termux/app/ux/UxFilesView;->clearBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v9

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v10

    const/4 v12, 0x0

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 749
    iget-object v1, v7, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    const/16 v12, 0x10

    const/4 v8, -0x1

    const/4 v9, -0x2

    const/16 v10, 0x10

    const/16 v11, 0xc

    invoke-direct/range {v7 .. v13}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 750
    return-void
.end method

.method private addSelectionBar()V
    .locals 6

    .line 644
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    .line 645
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 646
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 647
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 648
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 650
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selCount:Landroid/widget/TextView;

    .line 651
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selCount:Landroid/widget/TextView;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 652
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selCount:Landroid/widget/TextView;

    sget v2, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 653
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selCount:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 654
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selCount:Landroid/widget/TextView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 655
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->selCount:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 657
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/termux/app/ux/UxFilesView$7;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$7;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    const-string v2, "\u5168\u9009"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxFilesView;->selAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 662
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/termux/app/ux/UxFilesView$8;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$8;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    const-string v2, "\u590d\u5236"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxFilesView;->selAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 667
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/termux/app/ux/UxFilesView$9;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$9;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    const-string v2, "\u79fb\u52a8"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxFilesView;->selAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 672
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/termux/app/ux/UxFilesView$10;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$10;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    const-string v2, "\u5220\u9664"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxFilesView;->selAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 677
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/termux/app/ux/UxFilesView$11;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$11;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    const-string v2, "\u9000\u51fa"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxFilesView;->selAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 682
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 683
    return-void
.end method

.method private addStat()V
    .locals 5

    .line 753
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    .line 754
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    const/high16 v1, 0x41380000    # 11.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 755
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    const/16 v2, 0xdd

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 756
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 757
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

    .line 758
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 759
    return-void
.end method

.method private addTabs()V
    .locals 9

    .line 498
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    .line 499
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 500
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

    .line 501
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v3, 0x3e7

    invoke-direct {p0, v2, v3, v1, v1}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 502
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    const-string v2, "ux_files_tabs"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 504
    const-string v0, "\u5185\u90e8\u5b58\u50a8"

    const-string v2, "FTP \u8fde\u63a5"

    const-string v3, "\u4e3b\u76ee\u5f55"

    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 505
    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_0

    .line 506
    nop

    .line 507
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 508
    aget-object v4, v0, v2

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 509
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 510
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 511
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 512
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 513
    new-instance v4, Lcom/termux/app/ux/UxFilesView$4;

    invoke-direct {v4, p0, v2}, Lcom/termux/app/ux/UxFilesView$4;-><init>(Lcom/termux/app/ux/UxFilesView;I)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 518
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->tabs:[Landroid/widget/TextView;

    aput-object v3, v4, v2

    .line 519
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42100000    # 36.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 520
    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-virtual {v4, v6, v1, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 521
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView;->tabBar:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 505
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 523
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

    .line 524
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderTabs()V

    .line 525
    return-void
.end method

.method private applyFilter(Z)V
    .locals 8

    .line 998
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 999
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 1000
    nop

    .line 1001
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->all:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/termux/app/ux/UxFilesView$Entry;

    .line 1002
    iget-object v6, v5, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1003
    add-int/lit8 v4, v4, 0x1

    .line 1004
    iget-boolean v6, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    if-nez v6, :cond_0

    .line 1005
    goto :goto_0

    .line 1008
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

    .line 1009
    goto :goto_0

    .line 1011
    :cond_1
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1012
    goto :goto_0

    .line 1013
    :cond_2
    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    .line 1014
    iget-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    .line 1015
    new-instance v5, Lcom/termux/app/ux/UxFilesView$19;

    invoke-direct {v5, p0, v1, v2}, Lcom/termux/app/ux/UxFilesView$19;-><init>(Lcom/termux/app/ux/UxFilesView;IZ)V

    invoke-static {v0, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1034
    iput v4, p0, Lcom/termux/app/ux/UxFilesView;->hiddenCount:I

    .line 1035
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1036
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1037
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->adapter:Lcom/termux/app/ux/UxFilesView$Adapter;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFilesView$Adapter;->notifyDataSetChanged()V

    .line 1038
    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    if-eqz p1, :cond_3

    .line 1039
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    invoke-virtual {p1, v3}, Landroid/widget/ListView;->setSelection(I)V

    .line 1041
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->updateHeaderStats()V

    .line 1042
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->updateState()V

    .line 1043
    return-void
.end method

.method private buildStateBox()V
    .locals 15

    .line 805
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    .line 806
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 807
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 808
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/high16 v2, 0x42000000    # 32.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 809
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 811
    new-instance v0, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    iget v4, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    const/16 v5, 0x66

    invoke-static {v4, v5}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result v4

    const/4 v5, 0x7

    invoke-direct {v0, v3, v5, v4}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateIcon:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 812
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->stateIcon:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42500000    # 52.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 814
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    .line 815
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    const/high16 v3, 0x41680000    # 14.5f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 816
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 817
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    iget v5, p0, Lcom/termux/app/ux/UxFilesView;->textMain:I

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 818
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 819
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, -0x1

    const/4 v8, -0x2

    const/4 v9, 0x0

    const/16 v10, 0xe

    move-object v6, p0

    invoke-direct/range {v6 .. v12}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    move-object v8, v6

    invoke-virtual {v0, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 821
    new-instance v0, Landroid/widget/TextView;

    iget-object v5, v8, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    .line 822
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    const/high16 v5, 0x41480000    # 12.5f

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 823
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    iget v5, v8, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 824
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 825
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v0, v6, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 826
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    iget-object v6, v8, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v9, -0x1

    const/4 v10, -0x2

    const/4 v12, 0x6

    invoke-direct/range {v8 .. v14}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 828
    new-instance v0, Landroid/widget/TextView;

    iget-object v6, v8, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    .line 829
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 830
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 831
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 832
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 833
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v6, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 834
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    const/16 v3, 0x3e7

    invoke-static {v0, v1, v3}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 835
    iget-object v1, v8, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    const v4, 0x22ffffff

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    const/4 v6, 0x0

    invoke-direct {v3, v4, v0, v6}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 836
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setElevation(F)V

    .line 837
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 838
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    iget-object v1, v8, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    const/4 v9, -0x2

    const/16 v12, 0x10

    invoke-direct/range {v8 .. v14}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 839
    return-void
.end method

.method private buildUi()V
    .locals 2

    .line 379
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 380
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 381
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 382
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addHeader()V

    .line 383
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addTabs()V

    .line 384
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addCrumbs()V

    .line 385
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addSearch()V

    .line 386
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addStat()V

    .line 387
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addList()V

    .line 388
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 389
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderCrumbs()V

    .line 390
    return-void

    .line 392
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->resolveTheme()V

    .line 393
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    .line 394
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 395
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 396
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    const-string v1, "ux_files_view"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 397
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addHeader()V

    .line 398
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addTabs()V

    .line 399
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addCrumbs()V

    .line 400
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addSearch()V

    .line 401
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addStat()V

    .line 402
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->addList()V

    .line 403
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderCrumbs()V

    .line 404
    return-void
.end method

.method private canGoUp()Z
    .locals 2

    .line 360
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    .line 361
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

    .line 360
    :goto_0
    return v0
.end method

.method private chip(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 1894
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1895
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1896
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1897
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1898
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1899
    return-object v0
.end method

.method private clearClipboard()V
    .locals 1

    .line 1443
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->clipSources:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1444
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->clipMove:Z

    .line 1445
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderClipboard()V

    .line 1446
    return-void
.end method

.method private confirmDelete(Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 4

    .line 1707
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v0, :cond_0

    .line 1708
    const-string v0, "\u6587\u4ef6\u5939\u5185\u7684\u6240\u6709\u5185\u5bb9\u90fd\u4f1a\u88ab\u5220\u9664\uff0c\u4e14\u65e0\u6cd5\u6062\u590d\u3002"

    goto :goto_0

    .line 1709
    :cond_0
    const-string v0, "\u6587\u4ef6\u5c06\u88ab\u6c38\u4e45\u5220\u9664\uff0c\u65e0\u6cd5\u6062\u590d\u3002"

    .line 1710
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

    .line 1711
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1712
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxFilesView$29;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxFilesView$29;-><init>(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 1713
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1720
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1721
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1722
    return-void
.end method

.method private confirmDeleteSelected()V
    .locals 4

    .line 1384
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->selectedFiles()Ljava/util/List;

    move-result-object v0

    .line 1385
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1386
    const-string v0, "\u8fd8\u6ca1\u6709\u9009\u4e2d\u4efb\u4f55\u9879\u76ee"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1387
    return-void

    .line 1389
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5220\u9664 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1390
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u9879\uff1f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1391
    const-string v2, "\u9009\u4e2d\u7684\u6587\u4ef6\u548c\u6587\u4ef6\u5939\u4f1a\u88ab\u6c38\u4e45\u5220\u9664\uff0c\u65e0\u6cd5\u6062\u590d\u3002"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesView$23;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxFilesView$23;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;)V

    .line 1392
    const-string v0, "\u5220\u9664"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1397
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1398
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1399
    return-void
.end method

.method private confirmPaste()V
    .locals 8

    .line 1456
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->clipSources:Ljava/util/List;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->topLevelSources(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 1457
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1458
    const-string v0, "\u6ca1\u6709\u5f85\u7c98\u8d34\u7684\u5185\u5bb9"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1459
    return-void

    .line 1461
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 1462
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1463
    const-string v0, "\u6e90\u6587\u4ef6\u5df2\u4e0d\u5b58\u5728"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1464
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->clearClipboard()V

    .line 1465
    return-void

    .line 1467
    :cond_1
    goto :goto_0

    .line 1468
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 1469
    if-eqz v1, :cond_e

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_3

    goto/16 :goto_7

    .line 1473
    :cond_3
    iget-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->clipMove:Z

    if-eqz v2, :cond_5

    .line 1474
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 1475
    invoke-static {v1, v3}, Lcom/termux/app/ux/UxFilesView;->isUnder(Ljava/io/File;Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1476
    const-string v0, "\u4e0d\u80fd\u628a\u6587\u4ef6\u5939\u79fb\u52a8\u8fdb\u5b83\u81ea\u5df1"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1477
    return-void

    .line 1479
    :cond_4
    goto :goto_1

    .line 1483
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, " \u79fb\u52a8\u81f3 "

    const-string v4, " \u590d\u5236\u81f3 "

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v2, v6, :cond_8

    .line 1484
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 1485
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u300c"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\u300d"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v7, p0, Lcom/termux/app/ux/UxFilesView;->clipMove:Z

    if-eqz v7, :cond_6

    goto :goto_2

    :cond_6
    move-object v3, v4

    :goto_2
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1486
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/termux/app/ux/UxFilesView;->uniqueName(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1487
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 1488
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u540c\u540d\uff0c\u5c06\u6539\u540d\u4e3a\u300c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1490
    :cond_7
    goto :goto_5

    .line 1491
    :cond_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " \u9879"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v6, p0, Lcom/termux/app/ux/UxFilesView;->clipMove:Z

    if-eqz v6, :cond_9

    goto :goto_3

    :cond_9
    move-object v3, v4

    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1492
    nop

    .line 1493
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 1494
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/termux/app/ux/UxFilesView;->uniqueName(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 1495
    add-int/lit8 v5, v5, 0x1

    .line 1497
    :cond_a
    goto :goto_4

    .line 1498
    :cond_b
    if-lez v5, :cond_c

    .line 1499
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u5176\u4e2d "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u9879\u540c\u540d\uff0c\u5c06\u81ea\u52a8\u6539\u540d"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1502
    :cond_c
    :goto_5
    iget-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->clipMove:Z

    .line 1503
    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v5, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1504
    if-eqz v2, :cond_d

    const-string v5, "\u79fb\u52a8\u5230\u6b64"

    goto :goto_6

    :cond_d
    const-string v5, "\u590d\u5236\u5230\u6b64"

    :goto_6
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 1505
    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Lcom/termux/app/ux/UxFilesView$26;

    invoke-direct {v4, p0, v0, v1, v2}, Lcom/termux/app/ux/UxFilesView$26;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;Ljava/io/File;Z)V

    .line 1506
    const-string v0, "\u786e\u5b9a"

    invoke-virtual {v3, v0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxFilesView$25;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$25;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    .line 1511
    const-string v2, "\u6e05\u7a7a\u526a\u8d34\u677f"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1516
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1517
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1518
    return-void

    .line 1470
    :cond_e
    :goto_7
    const-string v0, "\u76ee\u6807\u6587\u4ef6\u5939\u4e0d\u53ef\u7528"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1471
    return-void
.end method

.method private static copyRecursive(Ljava/io/File;Ljava/io/File;)Z
    .locals 7

    .line 1628
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 1629
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1630
    return v2

    .line 1632
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 1633
    if-nez p0, :cond_1

    .line 1634
    return v2

    .line 1636
    :cond_1
    array-length v0, p0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_3

    aget-object v4, p0, v3

    .line 1637
    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcom/termux/app/ux/UxFilesView;->copyRecursive(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 1638
    return v2

    .line 1636
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1641
    :cond_3
    return v1

    .line 1644
    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_5

    .line 1645
    return v1

    .line 1647
    :cond_5
    nop

    .line 1648
    nop

    .line 1650
    const/4 v0, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 1651
    :try_start_1
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 1652
    const/high16 p1, 0x10000

    :try_start_2
    new-array p1, p1, [B

    .line 1654
    :goto_1
    invoke-virtual {v3, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_6

    .line 1655
    invoke-virtual {p0, p1, v2, v0}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    .line 1657
    :cond_6
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1658
    nop

    .line 1663
    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1665
    goto :goto_2

    .line 1664
    :catchall_0
    move-exception p0

    .line 1667
    :goto_2
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1669
    goto :goto_3

    .line 1668
    :catchall_1
    move-exception p0

    .line 1658
    :goto_3
    return v1

    .line 1659
    :catchall_2
    move-exception p1

    move-object v0, p0

    goto :goto_4

    :catchall_3
    move-exception p0

    goto :goto_4

    :catchall_4
    move-exception p0

    move-object v3, v0

    .line 1660
    :goto_4
    nop

    .line 1663
    if-eqz v0, :cond_7

    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_5

    .line 1664
    :catchall_5
    move-exception p0

    goto :goto_6

    .line 1665
    :cond_7
    :goto_5
    nop

    .line 1667
    :goto_6
    if-eqz v3, :cond_8

    :try_start_6
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_7

    .line 1668
    :catchall_6
    move-exception p0

    goto :goto_8

    .line 1669
    :cond_8
    :goto_7
    nop

    .line 1660
    :goto_8
    return v2
.end method

.method private copySelected(Z)V
    .locals 2

    .line 1369
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->selectedFiles()Ljava/util/List;

    move-result-object v0

    .line 1370
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1371
    const-string p1, "\u8fd8\u6ca1\u6709\u9009\u4e2d\u4efb\u4f55\u9879\u76ee"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1372
    return-void

    .line 1374
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->clipSources:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1375
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->clipSources:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1376
    iput-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->clipMove:Z

    .line 1377
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderClipboard()V

    .line 1378
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->setMultiMode(Z)V

    .line 1379
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_1

    const-string p1, "\u5df2\u9009\u62e9\u79fb\u52a8 "

    goto :goto_0

    :cond_1
    const-string p1, "\u5df2\u9009\u62e9\u590d\u5236 "

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u9879\uff0c\u5230\u76ee\u6807\u6587\u4ef6\u5939\u70b9\u300c\u7c98\u8d34\u300d"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1381
    return-void
.end method

.method private static countChildren(Ljava/io/File;)I
    .locals 1

    .line 981
    const/4 v0, -0x1

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p0

    .line 982
    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    array-length v0, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return v0

    .line 983
    :catchall_0
    move-exception p0

    .line 984
    return v0
.end method

.method private static deleteRecursive(Ljava/io/File;)Z
    .locals 5

    .line 1726
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1727
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 1728
    if-eqz v1, :cond_0

    .line 1729
    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 1730
    invoke-static {v4}, Lcom/termux/app/ux/UxFilesView;->deleteRecursive(Ljava/io/File;)Z

    .line 1729
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1734
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1735
    :catchall_0
    move-exception p0

    .line 1736
    return v0
.end method

.method private deleteSelected(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 1402
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 1403
    const-string v1, "\u6b63\u5728\u5220\u9664\u2026"

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 1404
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 1405
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 1406
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxFilesView$24;

    invoke-direct {v2, p0, p1, v0}, Lcom/termux/app/ux/UxFilesView$24;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;Landroid/app/ProgressDialog;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1429
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1430
    return-void
.end method

.method private details(Ljava/io/File;)V
    .locals 5

    .line 1741
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1742
    const-string v1, "\u8def\u5f84\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1743
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1744
    const-string v1, "\u7c7b\u578b\n\u6587\u4ef6\u5939\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1745
    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->countChildren(Ljava/io/File;)I

    move-result v1

    .line 1746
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

    .line 1747
    goto :goto_1

    .line 1748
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

    .line 1749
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

    .line 1751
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

    .line 1752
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

    .line 1753
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1754
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1755
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1756
    const-string v1, "\u5173\u95ed"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxFilesView$30;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxFilesView$30;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)V

    .line 1757
    const-string p1, "\u590d\u5236\u8def\u5f84"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1766
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1767
    return-void
.end method

.method private dirFreeSpace(Ljava/io/File;)J
    .locals 2

    .line 990
    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 991
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 992
    :catchall_0
    move-exception p1

    .line 993
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private dp(F)I
    .locals 1

    .line 313
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private static varargs eq(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 2366
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 2367
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2368
    const/4 p0, 0x1

    return p0

    .line 2366
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2371
    :cond_1
    return v1
.end method

.method private static extOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 2332
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 2333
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

    .line 2320
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    .line 2321
    const-string p0, "-"

    return-object p0

    .line 2323
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 2324
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 2325
    invoke-virtual {v1, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 2326
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 2327
    const-string v0, "MM-dd HH:mm"

    goto :goto_0

    :cond_1
    const-string v0, "yyyy-MM-dd"

    .line 2328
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

    .line 472
    new-instance v0, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1, p1, p2}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    .line 473
    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxFilesView$Glyph;->setInset(I)V

    .line 474
    return-object v0
.end method

.method private handleMenu(Lcom/termux/app/ux/UxFilesView$Entry;Ljava/lang/String;Z)V
    .locals 1

    .line 1266
    const-string p3, "\u6253\u5f00"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 1267
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->openEntry(Lcom/termux/app/ux/UxFilesView$Entry;)V

    goto/16 :goto_2

    .line 1268
    :cond_0
    const-string p3, "\u7528\u5176\u4ed6\u5e94\u7528\u6253\u5f00"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 1269
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    const-string p2, "*/*"

    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxFilesView;->openWithSystem(Ljava/io/File;Ljava/lang/String;)Z

    goto/16 :goto_2

    .line 1270
    :cond_1
    const-string p3, "\u7f16\u8f91\u6587\u672c"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 1271
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->openEditor(Ljava/io/File;)V

    goto/16 :goto_2

    .line 1272
    :cond_2
    const-string p3, "\u590d\u5236"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 1273
    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxFilesView;->setClipboard(Lcom/termux/app/ux/UxFilesView$Entry;Z)V

    goto/16 :goto_2

    .line 1274
    :cond_3
    const-string p3, "\u79fb\u52a8"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 v0, 0x1

    if-eqz p3, :cond_4

    .line 1275
    invoke-direct {p0, p1, v0}, Lcom/termux/app/ux/UxFilesView;->setClipboard(Lcom/termux/app/ux/UxFilesView$Entry;Z)V

    goto/16 :goto_2

    .line 1276
    :cond_4
    const-string p3, "\u91cd\u547d\u540d"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    .line 1277
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->rename(Lcom/termux/app/ux/UxFilesView$Entry;)V

    goto/16 :goto_2

    .line 1278
    :cond_5
    const-string p3, "\u590d\u5236\u8def\u5f84"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_6

    .line 1280
    :try_start_0
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p3, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/termux/app/ux/UxShellActivity;->copyToClipboard(Ljava/lang/String;)V

    .line 1281
    const-string p2, "\u5df2\u590d\u5236\u8def\u5f84"

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1282
    :catchall_0
    move-exception p2

    .line 1283
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1284
    :goto_0
    goto :goto_2

    .line 1285
    :cond_6
    const-string p3, "\u6743\u9650"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_7

    .line 1286
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->permissions(Ljava/io/File;)V

    goto :goto_2

    .line 1287
    :cond_7
    const-string p3, "\u8be6\u60c5"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_8

    .line 1288
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->details(Ljava/io/File;)V

    goto :goto_2

    .line 1289
    :cond_8
    const-string p3, "\u591a\u9009"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_9

    .line 1290
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->setMultiMode(Z)V

    .line 1291
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toggleSelected(Lcom/termux/app/ux/UxFilesView$Entry;)V

    goto :goto_2

    .line 1292
    :cond_9
    const-string p3, "\u5728\u7ec8\u7aef\u6253\u5f00"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_a

    .line 1294
    :try_start_1
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/termux/app/ux/UxShellActivity;->openTerminalAt(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 1295
    :catchall_1
    move-exception p1

    .line 1296
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u7ec8\u7aef"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1297
    :goto_1
    goto :goto_2

    .line 1298
    :cond_a
    const-string p3, "\u5220\u9664"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b

    .line 1299
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->confirmDelete(Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 1301
    :cond_b
    :goto_2
    return-void
.end method

.method private hasAccess()Z
    .locals 3

    .line 366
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
    move v0, v1

    :cond_1
    return v0

    .line 367
    :catchall_0
    move-exception v2

    .line 368
    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    if-ne v2, v1, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method private homeRoot()Ljava/io/File;
    .locals 2

    .line 336
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object v0

    .line 337
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 338
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 341
    :cond_0
    goto :goto_0

    .line 340
    :catchall_0
    move-exception v0

    .line 342
    :goto_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private isSelected(Lcom/termux/app/ux/UxFilesView$Entry;)Z
    .locals 1

    .line 1340
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selectedPaths:Ljava/util/Set;

    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->pathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private static isUnder(Ljava/io/File;Ljava/io/File;)Z
    .locals 2

    .line 1541
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0

    .line 1542
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    .line 1543
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    return v0

    .line 1544
    :catchall_0
    move-exception p0

    .line 1545
    return v0
.end method

.method private kindColor(Ljava/lang/String;)I
    .locals 1

    .line 2389
    const-string v0, "dir"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    :goto_0
    return p1
.end method

.method static kindOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 35

    .line 2338
    invoke-static/range {p0 .. p0}, Lcom/termux/app/ux/UxFilesView;->extOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 2339
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "other"

    if-nez v1, :cond_0

    .line 2340
    return-object v2

    .line 2342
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

    .line 2343
    const-string v0, "image"

    return-object v0

    .line 2345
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

    .line 2346
    const-string v0, "video"

    return-object v0

    .line 2348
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

    .line 2349
    const-string v0, "music"

    return-object v0

    .line 2351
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

    .line 2352
    const-string v0, "archive"

    return-object v0

    .line 2354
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

    .line 2357
    const-string v0, "code"

    return-object v0

    .line 2359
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

    .line 2360
    const-string v0, "text"

    return-object v0

    .line 2362
    :cond_6
    return-object v2
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 1886
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1887
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1888
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1889
    iget p1, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1890
    return-object v0
.end method

.method private load()V
    .locals 4

    .line 925
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 926
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 928
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 929
    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->loadSeq:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxFilesView;->loadSeq:I

    .line 930
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->loaded:Z

    .line 931
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    if-eqz v3, :cond_1

    .line 932
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->thinBar:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 934
    :cond_1
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/termux/app/ux/UxFilesView$18;

    invoke-direct {v3, p0, v0, v1}, Lcom/termux/app/ux/UxFilesView$18;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;I)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 976
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 977
    return-void
.end method

.method private lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 407
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 408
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

    .line 409
    return-object v0
.end method

.method private metaOf(Lcom/termux/app/ux/UxFilesView$Entry;)Ljava/lang/String;
    .locals 3

    .line 2088
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v0, :cond_2

    .line 2089
    iget v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->childCount:I

    if-gez v0, :cond_0

    .line 2090
    const-string p1, "\u6587\u4ef6\u5939"

    return-object p1

    .line 2092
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

    .line 2094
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

    .line 2375
    const-string v0, "image"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2376
    const-string p0, "image/*"

    return-object p0

    .line 2378
    :cond_0
    const-string v0, "video"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2379
    const-string p0, "video/*"

    return-object p0

    .line 2381
    :cond_1
    const-string v0, "music"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 2382
    const-string p0, "audio/*"

    return-object p0

    .line 2384
    :cond_2
    const-string p0, "*/*"

    return-object p0
.end method

.method private navigateTo(Ljava/io/File;)V
    .locals 1

    .line 910
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 914
    :cond_0
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 915
    const-string p1, ""

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    .line 916
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    .line 917
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 919
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->savePrefs()V

    .line 920
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderCrumbs()V

    .line 921
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 922
    return-void

    .line 911
    :cond_2
    :goto_0
    const-string p1, "\u65e0\u6cd5\u8fdb\u5165\u8be5\u76ee\u5f55"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 912
    return-void
.end method

.method private onTab(I)V
    .locals 1

    .line 551
    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 552
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->openFtp()V

    .line 553
    return-void

    .line 555
    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->switchRoot(I)V

    .line 556
    return-void
.end method

.method private openEditor(Ljava/io/File;)V
    .locals 3

    .line 1189
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    if-nez v0, :cond_0

    .line 1190
    new-instance v0, Lcom/termux/app/ux/UxTextEditor;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPageContainer()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxTextEditor;-><init>(Lcom/termux/app/ux/UxShellActivity;Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    .line 1192
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxTextEditor;->open(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1195
    goto :goto_0

    .line 1193
    :catchall_0
    move-exception p1

    .line 1194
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

    .line 1196
    :goto_0
    return-void
.end method

.method private openEntry(Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 2

    .line 1167
    if-nez p1, :cond_0

    .line 1168
    return-void

    .line 1170
    :cond_0
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v0, :cond_1

    .line 1171
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->navigateTo(Ljava/io/File;)V

    .line 1172
    return-void

    .line 1174
    :cond_1
    iget-object v0, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->kindOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1175
    const-string v1, "text"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "code"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 1179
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

    .line 1180
    :cond_3
    iget-object v1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->openWithSystem(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1181
    return-void

    .line 1184
    :cond_4
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->EntryMenu(Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 1185
    return-void

    .line 1176
    :cond_5
    :goto_0
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->openEditor(Ljava/io/File;)V

    .line 1177
    return-void
.end method

.method private openFtp()V
    .locals 4

    .line 1200
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    if-nez v0, :cond_0

    .line 1201
    new-instance v0, Lcom/termux/app/ux/UxFtpBrowser;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPageContainer()Landroid/view/ViewGroup;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    invoke-direct {v0, v1, v2, v3}, Lcom/termux/app/ux/UxFtpBrowser;-><init>(Lcom/termux/app/ux/UxShellActivity;Landroid/view/ViewGroup;Ljava/io/File;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    .line 1203
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser;->open()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1206
    goto :goto_0

    .line 1204
    :catchall_0
    move-exception v0

    .line 1205
    const-string v0, "FTP \u6d4f\u89c8\u5668\u4e0d\u53ef\u7528"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1207
    :goto_0
    return-void
.end method

.method private openWithSystem(Ljava/io/File;Ljava/lang/String;)Z
    .locals 3

    .line 1211
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-static {v1, p1}, Lcom/termux/app/ux/UxFileProvider;->uriFor(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 1212
    if-nez p1, :cond_0

    .line 1213
    return v0

    .line 1215
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1216
    invoke-virtual {v1, p1, p2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 1217
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1218
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {p2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1219
    return p1

    .line 1220
    :catchall_0
    move-exception p1

    .line 1221
    const-string p1, "\u6ca1\u6709\u53ef\u6253\u5f00\u8be5\u7c7b\u578b\u6587\u4ef6\u7684\u5e94\u7528"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1222
    return v0
.end method

.method private overflowMenu()V
    .locals 4

    .line 1916
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1917
    const-string v1, "\u591a\u9009"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1918
    const-string v1, "\u6392\u5e8f\u65b9\u5f0f"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1919
    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    if-eqz v1, :cond_0

    const-string v1, "\u9690\u85cf\u9690\u85cf\u6587\u4ef6"

    goto :goto_0

    :cond_0
    const-string v1, "\u663e\u793a\u9690\u85cf\u6587\u4ef6"

    :goto_0
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1920
    const-string v1, "\u590d\u5236\u5f53\u524d\u8def\u5f84"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1921
    const-string v1, "\u6587\u4ef6\u8bbf\u95ee\u6743\u9650"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1922
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    .line 1923
    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v3, Lcom/termux/app/ux/UxFilesView$36;

    invoke-direct {v3, p0, v0}, Lcom/termux/app/ux/UxFilesView$36;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1950
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1951
    return-void
.end method

.method private paintChips([Landroid/widget/TextView;I)V
    .locals 7

    .line 1903
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_5

    .line 1904
    if-ne v1, p2, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    move v2, v0

    .line 1905
    :goto_1
    aget-object v3, p1, v1

    if-eqz v2, :cond_1

    sget v4, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    goto :goto_2

    :cond_1
    sget v4, Lcom/termux/app/ux/UxTokens;->INK:I

    :goto_2
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1906
    aget-object v3, p1, v1

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v4

    goto :goto_3

    :cond_2
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->bodyFace()Landroid/graphics/Typeface;

    move-result-object v4

    :goto_3
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1907
    const/16 v3, 0x3e7

    if-eqz v2, :cond_3

    .line 1908
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    sget v5, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v4, v5, v3}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    goto :goto_4

    .line 1909
    :cond_3
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    sget v5, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    invoke-static {v4, v5, v3}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    .line 1910
    :goto_4
    aget-object v4, p1, v1

    new-instance v5, Landroid/graphics/drawable/RippleDrawable;

    .line 1911
    if-eqz v2, :cond_4

    const v2, 0x22ffffff

    goto :goto_5

    :cond_4
    const/high16 v2, 0x14000000

    :goto_5
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    const/4 v6, 0x0

    invoke-direct {v5, v2, v3, v6}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1910
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1903
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1913
    :cond_5
    return-void
.end method

.method private static pathOf(Ljava/io/File;)Ljava/lang/String;
    .locals 1

    .line 1333
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1334
    :catchall_0
    move-exception v0

    .line 1335
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private performPaste(Ljava/util/List;Ljava/io/File;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/io/File;",
            "Z)V"
        }
    .end annotation

    .line 1567
    new-instance v5, Landroid/app/ProgressDialog;

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v5, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 1568
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6b63\u5728"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p3, :cond_0

    const-string v1, "\u79fb\u52a8"

    goto :goto_0

    :cond_0
    const-string v1, "\u590d\u5236"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " 1/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 1569
    const/4 v0, 0x0

    invoke-virtual {v5, v0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 1570
    invoke-virtual {v5}, Landroid/app/ProgressDialog;->show()V

    .line 1571
    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lcom/termux/app/ux/UxFilesView$27;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxFilesView$27;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/util/List;Ljava/io/File;ZLandroid/app/ProgressDialog;)V

    invoke-direct {v6, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1624
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 1625
    return-void
.end method

.method private permissions(Ljava/io/File;)V
    .locals 5

    .line 1770
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1771
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 1772
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->safeOctal(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1773
    const-string v1, "\u4f8b\u5982 644"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1774
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1775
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

    .line 1776
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1777
    const-string v2, "\u6743\u9650"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5f53\u524d\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1778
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

    .line 1779
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesView$31;

    invoke-direct {v2, p0, v0, p1}, Lcom/termux/app/ux/UxFilesView$31;-><init>(Lcom/termux/app/ux/UxFilesView;Landroid/widget/EditText;Ljava/io/File;)V

    .line 1780
    const-string p1, "\u5e94\u7528"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1792
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1793
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1794
    return-void
.end method

.method public static readableSize(J)Ljava/lang/String;
    .locals 5

    .line 2295
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    .line 2296
    const-string p0, "-"

    return-object p0

    .line 2298
    :cond_0
    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_1

    .line 2299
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

    .line 2301
    :cond_1
    long-to-double p0, p0

    .line 2302
    const-string v0, "TB"

    const-string v1, "PB"

    const-string v2, "KB"

    const-string v3, "MB"

    const-string v4, "GB"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 2303
    const/4 v1, -0x1

    .line 2304
    :goto_0
    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    cmpl-double v4, p0, v2

    if-ltz v4, :cond_2

    const/4 v4, 0x4

    if-ge v1, v4, :cond_2

    .line 2305
    div-double/2addr p0, v2

    .line 2306
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2309
    :cond_2
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    cmpl-double v2, p0, v2

    if-ltz v2, :cond_3

    .line 2310
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.0f"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 2311
    :cond_3
    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    cmpl-double v2, p0, v2

    if-ltz v2, :cond_4

    .line 2312
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 2314
    :cond_4
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.2f"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 2316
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

    .line 317
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->buildUi()V

    .line 318
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 319
    return-void
.end method

.method private rename(Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 5

    .line 1674
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1675
    iget-object v1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1676
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1677
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 1678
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

    .line 1679
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1680
    const-string v2, "\u91cd\u547d\u540d"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1681
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesView$28;

    invoke-direct {v2, p0, v0, p1}, Lcom/termux/app/ux/UxFilesView$28;-><init>(Lcom/termux/app/ux/UxFilesView;Landroid/widget/EditText;Lcom/termux/app/ux/UxFilesView$Entry;)V

    .line 1682
    const-string p1, "\u786e\u5b9a"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1702
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1703
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1704
    return-void
.end method

.method private renderClipboard()V
    .locals 2

    .line 1449
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 1450
    return-void

    .line 1452
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->pasteBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->clipSources:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x8

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1453
    return-void
.end method

.method private renderCrumbs()V
    .locals 10

    .line 844
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    if-nez v0, :cond_0

    goto/16 :goto_8

    .line 847
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 848
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    if-nez v0, :cond_1

    .line 849
    return-void

    .line 851
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 852
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 853
    :goto_0
    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 854
    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 855
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    invoke-virtual {v1, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 856
    goto :goto_1

    .line 858
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 859
    if-eqz v1, :cond_4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->underRoot(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 860
    goto :goto_1

    .line 862
    :cond_3
    nop

    .line 863
    goto :goto_0

    .line 864
    :cond_4
    :goto_1
    move v1, v2

    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_c

    .line 865
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 866
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    if-ne v1, v4, :cond_5

    move v4, v5

    goto :goto_3

    :cond_5
    move v4, v2

    .line 867
    :goto_3
    if-lez v1, :cond_6

    .line 868
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 869
    const-string v7, "\u203a"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 870
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 871
    iget v7, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    const/16 v8, 0x99

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 872
    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v7

    invoke-virtual {v6, v8, v2, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 873
    iget-object v7, p0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 875
    :cond_6
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 876
    if-nez v1, :cond_7

    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->rootLabel()Ljava/lang/String;

    move-result-object v7

    goto :goto_4

    :cond_7
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    .line 877
    :goto_4
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_8

    .line 878
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    .line 880
    :cond_8
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 881
    const/high16 v7, 0x41480000    # 12.5f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 882
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 883
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 884
    const/high16 v5, 0x43160000    # 150.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 885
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

    .line 886
    if-eqz v4, :cond_9

    sget v5, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_5

    :cond_9
    sget v5, Lcom/termux/app/ux/UxTokens;->MUTED:I

    :goto_5
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 887
    if-eqz v4, :cond_a

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v5

    goto :goto_6

    :cond_a
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->bodyFace()Landroid/graphics/Typeface;

    move-result-object v5

    :goto_6
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 888
    if-nez v4, :cond_b

    .line 889
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    iget v5, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    const v7, 0xffffff

    and-int/2addr v5, v7

    const/high16 v7, 0x22000000

    or-int/2addr v5, v7

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    iget v7, p0, Lcom/termux/app/ux/UxFilesView;->cardBg:I

    .line 890
    const/16 v8, 0x8

    invoke-direct {p0, v7, v8, v2, v2}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v4, v5, v7, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 889
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 891
    new-instance v4, Lcom/termux/app/ux/UxFilesView$16;

    invoke-direct {v4, p0, v3}, Lcom/termux/app/ux/UxFilesView$16;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/io/File;)V

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 897
    :cond_b
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesView;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 864
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 899
    :cond_c
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->upBtn:Lcom/termux/app/ux/UxFilesView$Glyph;

    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->canGoUp()Z

    move-result v1

    if-eqz v1, :cond_d

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_7

    :cond_d
    const v1, 0x3ecccccd    # 0.4f

    :goto_7
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxFilesView$Glyph;->setAlpha(F)V

    .line 900
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxFilesView$17;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView$17;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 905
    return-void

    .line 845
    :cond_e
    :goto_8
    return-void
.end method

.method private renderTabs()V
    .locals 9

    .line 528
    iget v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 529
    :goto_0
    move v3, v1

    :goto_1
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->tabs:[Landroid/widget/TextView;

    array-length v4, v4

    if-ge v3, v4, :cond_7

    .line 530
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesView;->tabs:[Landroid/widget/TextView;

    aget-object v4, v4, v3

    .line 531
    if-nez v4, :cond_1

    .line 532
    goto :goto_7

    .line 534
    :cond_1
    if-ne v3, v0, :cond_2

    move v5, v2

    goto :goto_2

    :cond_2
    move v5, v1

    .line 535
    :goto_2
    if-eqz v5, :cond_3

    sget v6, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    goto :goto_3

    :cond_3
    sget v6, Lcom/termux/app/ux/UxTokens;->MUTED:I

    :goto_3
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 536
    if-eqz v5, :cond_4

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v6

    goto :goto_4

    :cond_4
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->bodyFace()Landroid/graphics/Typeface;

    move-result-object v6

    :goto_4
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 538
    if-eqz v5, :cond_5

    .line 539
    iget-object v6, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    sget v7, Lcom/termux/app/ux/UxTokens;->INK:I

    const/16 v8, 0x3e7

    invoke-static {v6, v7, v8}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    goto :goto_5

    .line 541
    :cond_5
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 542
    invoke-virtual {v6, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 543
    const v7, 0x4479c000    # 999.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 545
    :goto_5
    if-eqz v5, :cond_6

    const v5, 0x22ffffff

    goto :goto_6

    :cond_6
    const/high16 v5, 0x14000000

    .line 546
    :goto_6
    new-instance v7, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    const/4 v8, 0x0

    invoke-direct {v7, v5, v6, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 529
    :goto_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 548
    :cond_7
    return-void
.end method

.method private requestStorage()V
    .locals 1

    .line 1142
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->requestStorageAccess()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1145
    goto :goto_0

    .line 1143
    :catchall_0
    move-exception v0

    .line 1144
    const-string v0, "\u8bf7\u5230\u7cfb\u7edf\u8bbe\u7f6e\u91cc\u5f00\u542f\u6587\u4ef6\u8bbf\u95ee\u6743\u9650"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1146
    :goto_0
    return-void
.end method

.method private resolveTheme()V
    .locals 4

    .line 293
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->systemDark()Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    .line 294
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/termux/app/ux/UxFilesView;->F_PAGE_DARK:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/termux/app/ux/UxFilesView;->F_PAGE_LIGHT:I

    :goto_0
    const-string v1, "uxBg"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->pageBg:I

    .line 295
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/termux/app/ux/UxFilesView;->F_CARD_DARK:I

    goto :goto_1

    :cond_1
    sget v0, Lcom/termux/app/ux/UxFilesView;->F_CARD_LIGHT:I

    :goto_1
    const-string v1, "uxSurface"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->cardBg:I

    .line 296
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_2

    sget v0, Lcom/termux/app/ux/UxFilesView;->F_STROKE_DARK:I

    goto :goto_2

    :cond_2
    sget v0, Lcom/termux/app/ux/UxFilesView;->F_STROKE_LIGHT:I

    :goto_2
    const-string v1, "uxDivider"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->stroke:I

    .line 297
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_3

    sget v0, Lcom/termux/app/ux/UxFilesView;->F_TEXT_DARK:I

    goto :goto_3

    :cond_3
    sget v0, Lcom/termux/app/ux/UxFilesView;->F_TEXT_LIGHT:I

    :goto_3
    const-string v1, "uxText"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->textMain:I

    .line 298
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_4

    sget v0, Lcom/termux/app/ux/UxFilesView;->F_DIM_DARK:I

    goto :goto_4

    :cond_4
    sget v0, Lcom/termux/app/ux/UxFilesView;->F_DIM_LIGHT:I

    :goto_4
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    .line 299
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eqz v0, :cond_5

    sget v0, Lcom/termux/app/ux/UxFilesView;->F_INPUT_DARK:I

    goto :goto_5

    :cond_5
    sget v0, Lcom/termux/app/ux/UxFilesView;->F_INPUT_LIGHT:I

    :goto_5
    const-string v1, "uxInputBg"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->inputBg:I

    .line 300
    const-string v0, "colorPrimary"

    sget v1, Lcom/termux/app/ux/UxFilesView;->F_ACCENT:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxFilesView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    .line 301
    iget v0, p0, Lcom/termux/app/ux/UxFilesView;->accent:I

    sget v1, Lcom/termux/app/ux/UxFilesView;->F_ACCENT:I

    if-ne v0, v1, :cond_7

    .line 303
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

    .line 304
    if-eqz v0, :cond_6

    .line 305
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->accent:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 308
    :cond_6
    goto :goto_6

    .line 307
    :catchall_0
    move-exception v0

    .line 310
    :cond_7
    :goto_6
    return-void
.end method

.method private rootDirFor(I)Ljava/io/File;
    .locals 1

    .line 346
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

    .line 373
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

    .line 413
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 414
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 415
    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 416
    if-lez p3, :cond_0

    .line 417
    int-to-float p1, p3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 419
    :cond_0
    return-object v0
.end method

.method private roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 6

    .line 478
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 479
    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    sget v2, Lcom/termux/app/ux/UxTokens;->BORDER:I

    const/16 v3, 0xa

    const/4 v4, 0x1

    invoke-direct {p0, v1, v3, v4, v2}, Lcom/termux/app/ux/UxFilesView;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 480
    nop

    .line 481
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    const/high16 v3, 0x14000000

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    const/4 v5, 0x0

    invoke-direct {v2, v3, v1, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 482
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 483
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 485
    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 486
    return-object v0
.end method

.method private safeOctal(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 2402
    :try_start_0
    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->modeOf(Ljava/io/File;)I

    move-result p1

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->octal(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 2403
    :catchall_0
    move-exception p1

    .line 2404
    const-string p1, "-"

    return-object p1
.end method

.method private safeSymbolic(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 2394
    :try_start_0
    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->modeOf(Ljava/io/File;)I

    move-result p1

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->symbolic(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 2395
    :catchall_0
    move-exception p1

    .line 2396
    const-string p1, "-"

    return-object p1
.end method

.method private savePrefs()V
    .locals 3

    .line 1150
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 1151
    return-void

    .line 1153
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sort_key"

    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    .line 1154
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sort_asc"

    iget-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    .line 1155
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "show_hidden"

    iget-boolean v2, p0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    .line 1156
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "root_mode"

    iget v2, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    .line 1157
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_path"

    .line 1158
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

    .line 1159
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1161
    goto :goto_1

    .line 1160
    :catchall_0
    move-exception v0

    .line 1162
    :goto_1
    return-void
.end method

.method private selAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    .line 686
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 687
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 688
    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 689
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 690
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 691
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 692
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 693
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 694
    const/high16 p1, 0x41300000    # 11.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 695
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    const/high16 v1, 0x14000000

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    .line 696
    const/16 v3, 0x3e7

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxTokens;->outline(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {p1, v1, v2, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 695
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 697
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 698
    return-object v0
.end method

.method private selectAll()V
    .locals 3

    .line 1353
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxFilesView$Entry;

    .line 1354
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->selectedPaths:Ljava/util/Set;

    iget-object v1, v1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-static {v1}, Lcom/termux/app/ux/UxFilesView;->pathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1355
    goto :goto_0

    .line 1356
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->updateSelCount()V

    .line 1357
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->adapter:Lcom/termux/app/ux/UxFilesView$Adapter;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFilesView$Adapter;->notifyDataSetChanged()V

    .line 1358
    return-void
.end method

.method private selectedFiles()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 1361
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1362
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->selectedPaths:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1363
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1364
    goto :goto_0

    .line 1365
    :cond_0
    return-object v0
.end method

.method private setClipboard(Lcom/termux/app/ux/UxFilesView$Entry;Z)V
    .locals 2

    .line 1435
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->clipSources:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1436
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->clipSources:Ljava/util/List;

    iget-object v1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1437
    iput-boolean p2, p0, Lcom/termux/app/ux/UxFilesView;->clipMove:Z

    .line 1438
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderClipboard()V

    .line 1439
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_0

    const-string p2, "\u5df2\u9009\u62e9\u79fb\u52a8\u300c"

    goto :goto_0

    :cond_0
    const-string p2, "\u5df2\u9009\u62e9\u590d\u5236\u300c"

    :goto_0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u300d\uff0c\u5230\u76ee\u6807\u6587\u4ef6\u5939\u70b9\u300c\u7c98\u8d34\u300d"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->toast(Ljava/lang/String;)V

    .line 1440
    return-void
.end method

.method private setMultiMode(Z)V
    .locals 4

    .line 1308
    iput-boolean p1, p0, Lcom/termux/app/ux/UxFilesView;->multiMode:Z

    .line 1309
    if-nez p1, :cond_0

    .line 1310
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selectedPaths:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 1312
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->crumbBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 1313
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->crumbBar:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1315
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_4

    .line 1316
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selBar:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_3

    move v1, v2

    :cond_3
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1318
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_5

    .line 1319
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 1321
    :cond_5
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->updateSelCount()V

    .line 1322
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->adapter:Lcom/termux/app/ux/UxFilesView$Adapter;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxFilesView$Adapter;->notifyDataSetChanged()V

    .line 1323
    return-void
.end method

.method private showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    .line 1114
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    .line 1115
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1116
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateTitle:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1117
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateHint:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1118
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateIcon:Lcom/termux/app/ux/UxFilesView$Glyph;

    const/4 p2, 0x7

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setKind(I)V

    .line 1119
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateIcon:Lcom/termux/app/ux/UxFilesView$Glyph;

    iget p2, p0, Lcom/termux/app/ux/UxFilesView;->textDim:I

    const/16 p3, 0x66

    invoke-static {p2, p3}, Lcom/termux/app/ux/UxFilesView;->withAlpha(II)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxFilesView$Glyph;->setGlyphColor(I)V

    .line 1120
    if-nez p4, :cond_0

    .line 1121
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1122
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 1124
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1125
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1126
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->stateBtn:Landroid/widget/TextView;

    new-instance p2, Lcom/termux/app/ux/UxFilesView$21;

    invoke-direct {p2, p0, p5}, Lcom/termux/app/ux/UxFilesView$21;-><init>(Lcom/termux/app/ux/UxFilesView;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1138
    :goto_0
    return-void
.end method

.method private sortDialog()V
    .locals 19

    .line 1797
    move-object/from16 v0, p0

    iget v1, v0, Lcom/termux/app/ux/UxFilesView;->sortKey:I

    filled-new-array {v1}, [I

    move-result-object v7

    .line 1798
    iget-boolean v1, v0, Lcom/termux/app/ux/UxFilesView;->sortAsc:Z

    const/4 v8, 0x1

    new-array v9, v8, [Z

    const/4 v10, 0x0

    aput-boolean v1, v9, v10

    .line 1799
    iget-boolean v1, v0, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    new-array v11, v8, [Z

    aput-boolean v1, v11, v10

    .line 1801
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1802
    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1803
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

    .line 1805
    const-string v1, "\u6392\u5e8f\u4f9d\u636e"

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 1806
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v13, -0x2

    invoke-direct {v2, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1808
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1809
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1810
    const/4 v1, 0x3

    new-array v15, v1, [Landroid/widget/TextView;

    .line 1811
    const-string v2, "\u5927\u5c0f"

    const-string v3, "\u65f6\u95f4"

    const-string v4, "\u540d\u79f0"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 1812
    move v3, v10

    :goto_0
    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v5, 0x42100000    # 36.0f

    const/high16 v6, 0x3f800000    # 1.0f

    if-ge v3, v1, :cond_0

    .line 1813
    nop

    .line 1814
    aget-object v1, v2, v3

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesView;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    aput-object v1, v15, v3

    .line 1815
    aget-object v1, v15, v3

    move/from16 v17, v8

    new-instance v8, Lcom/termux/app/ux/UxFilesView$32;

    invoke-direct {v8, v0, v7, v3, v15}, Lcom/termux/app/ux/UxFilesView$32;-><init>(Lcom/termux/app/ux/UxFilesView;[II[Landroid/widget/TextView;)V

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1821
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {v1, v10, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1822
    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1823
    aget-object v4, v15, v3

    invoke-virtual {v14, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1812
    add-int/lit8 v3, v3, 0x1

    move/from16 v8, v17

    const/4 v1, 0x3

    goto :goto_0

    .line 1825
    :cond_0
    move/from16 v17, v8

    move v1, v5

    const/4 v5, 0x0

    move v2, v6

    const/4 v6, 0x0

    move v3, v1

    const/4 v1, -0x1

    move v8, v2

    const/4 v2, -0x2

    move/from16 v16, v3

    const/4 v3, 0x0

    move/from16 v18, v4

    const/16 v4, 0x8

    move/from16 v13, v16

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1827
    const-string v1, "\u987a\u5e8f"

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v14

    .line 1828
    const/4 v1, -0x1

    const/16 v4, 0xe

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1830
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1831
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1832
    const/4 v1, 0x2

    new-array v2, v1, [Landroid/widget/TextView;

    .line 1833
    const-string v3, "\u5347\u5e8f"

    const-string v4, "\u964d\u5e8f"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 1834
    move v4, v10

    :goto_1
    if-ge v4, v1, :cond_2

    .line 1835
    if-nez v4, :cond_1

    move/from16 v5, v17

    goto :goto_2

    :cond_1
    move v5, v10

    .line 1836
    :goto_2
    aget-object v6, v3, v4

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxFilesView;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    aput-object v6, v2, v4

    .line 1837
    aget-object v6, v2, v4

    new-instance v1, Lcom/termux/app/ux/UxFilesView$33;

    invoke-direct {v1, v0, v9, v5, v2}, Lcom/termux/app/ux/UxFilesView$33;-><init>(Lcom/termux/app/ux/UxFilesView;[ZZ[Landroid/widget/TextView;)V

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1843
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v5

    invoke-direct {v1, v10, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1844
    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxFilesView;->dp(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1845
    aget-object v6, v2, v4

    invoke-virtual {v14, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1834
    add-int/lit8 v4, v4, 0x1

    const/4 v1, 0x2

    goto :goto_1

    .line 1847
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

    .line 1849
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1850
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1851
    const/16 v1, 0x10

    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1852
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1853
    const-string v2, "\u663e\u793a\u9690\u85cf\u6587\u4ef6"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1854
    const/high16 v2, 0x41580000    # 13.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1855
    iget v2, v0, Lcom/termux/app/ux/UxFilesView;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1856
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v10, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1857
    new-instance v1, Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 1858
    aget-boolean v2, v11, v10

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 1859
    new-instance v2, Lcom/termux/app/ux/UxFilesView$34;

    invoke-direct {v2, v0, v11}, Lcom/termux/app/ux/UxFilesView$34;-><init>(Lcom/termux/app/ux/UxFilesView;[Z)V

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1864
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1865
    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0x12

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1867
    aget v1, v7, v10

    invoke-direct {v0, v15, v1}, Lcom/termux/app/ux/UxFilesView;->paintChips([Landroid/widget/TextView;I)V

    .line 1868
    aget-boolean v1, v9, v10

    xor-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v13, v1}, Lcom/termux/app/ux/UxFilesView;->paintChips([Landroid/widget/TextView;I)V

    .line 1870
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1871
    invoke-virtual {v1, v12}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesView$35;

    invoke-direct {v2, v0, v7, v9, v11}, Lcom/termux/app/ux/UxFilesView$35;-><init>(Lcom/termux/app/ux/UxFilesView;[I[Z[Z)V

    .line 1872
    const-string v3, "\u5b8c\u6210"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1881
    const-string v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1882
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1883
    return-void
.end method

.method private storageRoot()Ljava/io/File;
    .locals 2

    .line 325
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 326
    if-eqz v0, :cond_0

    .line 327
    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 330
    :cond_0
    goto :goto_0

    .line 329
    :catchall_0
    move-exception v0

    .line 331
    :goto_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private switchRoot(I)V
    .locals 1

    .line 560
    iget v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    if-ne p1, v0, :cond_3

    .line 561
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->rootDirFor(I)Ljava/io/File;

    move-result-object p1

    .line 562
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 565
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    if-eqz p1, :cond_1

    .line 566
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    .line 568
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

    .line 563
    :cond_2
    :goto_0
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->navigateTo(Ljava/io/File;)V

    .line 570
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderTabs()V

    .line 571
    return-void

    .line 573
    :cond_3
    iput p1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    .line 574
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView;->rootDirFor(I)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    .line 575
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 576
    const-string p1, ""

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    .line 577
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_4

    .line 578
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 580
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->savePrefs()V

    .line 581
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderTabs()V

    .line 582
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderCrumbs()V

    .line 583
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 584
    return-void
.end method

.method private systemDark()Z
    .locals 1

    .line 268
    const/4 v0, 0x0

    return v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 273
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

    .line 274
    if-nez p1, :cond_0

    .line 275
    return p2

    .line 277
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 278
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 279
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 281
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 283
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 284
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 288
    :cond_2
    goto :goto_0

    .line 287
    :catchall_0
    move-exception p1

    .line 289
    :goto_0
    return p2
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 2414
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2417
    goto :goto_0

    .line 2415
    :catchall_0
    move-exception v0

    .line 2416
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->act:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2418
    :goto_0
    return-void
.end method

.method private toggleSelected(Lcom/termux/app/ux/UxFilesView$Entry;)V
    .locals 1

    .line 1344
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    invoke-static {p1}, Lcom/termux/app/ux/UxFilesView;->pathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 1345
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selectedPaths:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1346
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selectedPaths:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1348
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->updateSelCount()V

    .line 1349
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->adapter:Lcom/termux/app/ux/UxFilesView$Adapter;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxFilesView$Adapter;->notifyDataSetChanged()V

    .line 1350
    return-void
.end method

.method private static topLevelSources(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 1522
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1523
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 1524
    nop

    .line 1525
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 1526
    if-eq v4, v2, :cond_0

    invoke-static {v2, v4}, Lcom/termux/app/ux/UxFilesView;->isUnder(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1527
    nop

    .line 1528
    const/4 v3, 0x1

    goto :goto_2

    .line 1530
    :cond_0
    goto :goto_1

    .line 1525
    :cond_1
    const/4 v3, 0x0

    .line 1531
    :goto_2
    if-nez v3, :cond_2

    .line 1532
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1534
    :cond_2
    goto :goto_0

    .line 1535
    :cond_3
    return-object v0
.end method

.method private underRoot(Ljava/io/File;)Z
    .locals 3

    .line 351
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    .line 352
    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesView;->rootDirFor(I)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    .line 353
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

    .line 354
    :catchall_0
    move-exception p1

    .line 355
    return v0
.end method

.method private static uniqueName(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1551
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1552
    return-object p1

    .line 1554
    :cond_0
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 1555
    if-lez v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, p1

    .line 1556
    :goto_0
    if-lez v0, :cond_2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, ""

    .line 1557
    :goto_1
    const/4 v2, 0x2

    :goto_2
    const/16 v3, 0x3e8

    const-string v4, ")"

    const-string v5, " ("

    if-ge v2, v3, :cond_4

    .line 1558
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1559
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_3

    .line 1560
    return-object v3

    .line 1557
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1563
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private updateHeaderStats()V
    .locals 9

    .line 1046
    nop

    .line 1047
    nop

    .line 1048
    nop

    .line 1049
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move v4, v1

    move-wide v5, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/termux/app/ux/UxFilesView$Entry;

    .line 1050
    iget-boolean v8, v7, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v8, :cond_0

    .line 1051
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1053
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 1054
    iget-wide v7, v7, Lcom/termux/app/ux/UxFilesView$Entry;->size:J

    add-long/2addr v5, v7

    .line 1056
    :goto_1
    goto :goto_0

    .line 1057
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->subtitle:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 1058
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

    .line 1060
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    .line 1061
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1062
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const-string v7, " \u9879"

    if-lez v1, :cond_3

    .line 1063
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

    .line 1065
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

    .line 1067
    :goto_2
    if-lez v4, :cond_4

    .line 1068
    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxFilesView;->readableSize(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1070
    :cond_4
    iget v1, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    if-nez v1, :cond_5

    iget-wide v4, p0, Lcom/termux/app/ux/UxFilesView;->freeBytes:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_5

    .line 1071
    const-string v1, " \u00b7 \u53ef\u7528 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/termux/app/ux/UxFilesView;->freeBytes:J

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxFilesView;->readableSize(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1073
    :cond_5
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesView;->statLine:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1075
    :cond_6
    return-void
.end method

.method private updateSelCount()V
    .locals 3

    .line 1326
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selCount:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 1327
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->selCount:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u9009 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesView;->selectedPaths:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u9879"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1329
    :cond_0
    return-void
.end method

.method private updateState()V
    .locals 14

    .line 1078
    iget v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1079
    :goto_0
    if-eqz v0, :cond_1

    .line 1080
    const-string v6, "\u53bb\u6388\u6743"

    const/4 v7, 0x0

    const/4 v3, 0x0

    const-string v4, "\u9700\u8981\u6587\u4ef6\u8bbf\u95ee\u6743\u9650"

    const-string v5, "\u6388\u6743\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u6743\u9650\u300d\u540e\u624d\u80fd\u6d4f\u89c8\u5185\u90e8\u5b58\u50a8\u3002"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/termux/app/ux/UxFilesView;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1082
    move-object v8, v2

    return-void

    .line 1084
    :cond_1
    move-object v8, p0

    iget-boolean v0, v8, Lcom/termux/app/ux/UxFilesView;->loaded:Z

    if-nez v0, :cond_2

    .line 1085
    const-string v12, "\u91cd\u8bd5"

    const/4 v13, 0x0

    const/4 v9, 0x3

    const-string v10, "\u65e0\u6cd5\u8bfb\u53d6\u8fd9\u4e2a\u6587\u4ef6\u5939"

    const-string v11, "\u53ef\u80fd\u5df2\u88ab\u5220\u9664\u6216\u6ca1\u6709\u8bfb\u53d6\u6743\u9650\u3002"

    invoke-direct/range {v8 .. v13}, Lcom/termux/app/ux/UxFilesView;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1086
    return-void

    .line 1088
    :cond_2
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1089
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 1090
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v9, 0x2

    const-string v10, "\u6ca1\u6709\u5339\u914d\u7684\u6587\u4ef6"

    const-string v11, "\u6362\u4e2a\u5173\u952e\u8bcd\u8bd5\u8bd5\uff0c\u53ea\u5728\u5f53\u524d\u6587\u4ef6\u5939\u5185\u641c\u7d22\u3002"

    invoke-direct/range {v8 .. v13}, Lcom/termux/app/ux/UxFilesView;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_1

    .line 1092
    :cond_3
    iget-boolean v0, v8, Lcom/termux/app/ux/UxFilesView;->showHidden:Z

    if-nez v0, :cond_4

    iget v0, v8, Lcom/termux/app/ux/UxFilesView;->hiddenCount:I

    if-lez v0, :cond_4

    .line 1093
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

    new-instance v13, Lcom/termux/app/ux/UxFilesView$20;

    invoke-direct {v13, p0}, Lcom/termux/app/ux/UxFilesView$20;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    const/4 v9, 0x1

    const-string v10, "\u53ea\u6709\u9690\u85cf\u6587\u4ef6"

    const-string v12, "\u663e\u793a\u9690\u85cf\u6587\u4ef6"

    invoke-direct/range {v8 .. v13}, Lcom/termux/app/ux/UxFilesView;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    move-object v8, p0

    goto :goto_1

    .line 1103
    :cond_4
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v9, 0x1

    const-string v10, "\u8fd9\u4e2a\u6587\u4ef6\u5939\u662f\u7a7a\u7684"

    const-string v11, "\u901a\u8fc7 Web \u6587\u4ef6\u670d\u52a1\u5668\u6216 FTP \u4f20\u70b9\u4e1c\u897f\u8fdb\u6765\u3002"

    move-object v8, p0

    invoke-direct/range {v8 .. v13}, Lcom/termux/app/ux/UxFilesView;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1106
    :goto_1
    return-void

    .line 1108
    :cond_5
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->stateBox:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1109
    iget-object v0, v8, Lcom/termux/app/ux/UxFilesView;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 1110
    return-void
.end method

.method private static withAlpha(II)I
    .locals 1

    .line 2409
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

    .line 229
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 230
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser;->onBackPressed()Z

    .line 231
    return v1

    .line 233
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxTextEditor;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 234
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->editor:Lcom/termux/app/ux/UxTextEditor;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxTextEditor;->attemptClose()V

    .line 235
    return v1

    .line 237
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 238
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->searchBox:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 239
    return v1

    .line 241
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->canGoUp()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 242
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->navigateTo(Ljava/io/File;)V

    .line 243
    return v1

    .line 245
    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 2

    .line 206
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->buildUi()V

    .line 207
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView;->shell:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView;->root:Landroid/view/View;

    .line 209
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 210
    return-void
.end method

.method public onHide()V
    .locals 0

    .line 225
    return-void
.end method

.method public onShow()V
    .locals 2

    .line 214
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    .line 215
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->resolveTheme()V

    .line 216
    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesView;->dark:Z

    if-eq v0, v1, :cond_0

    .line 217
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->rebuild()V

    .line 218
    return-void

    .line 220
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 221
    return-void
.end method

.method public openStorageNow()V
    .locals 1

    .line 250
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxFilesView;->rootMode:I

    .line 251
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesView;->rootDirFor(I)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    .line 252
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView;->rootDir:Ljava/io/File;

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesView;->currentDir:Ljava/io/File;

    .line 253
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->savePrefs()V

    .line 254
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderTabs()V

    .line 255
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->renderCrumbs()V

    .line 256
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 257
    return-void
.end method

.method public refresh()V
    .locals 0

    .line 261
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesView;->load()V

    .line 262
    return-void
.end method
