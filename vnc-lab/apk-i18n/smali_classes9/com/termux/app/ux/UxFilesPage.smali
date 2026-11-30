.class public Lcom/termux/app/ux/UxFilesPage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxFilesPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxFilesPage$Entry;,
        Lcom/termux/app/ux/UxFilesPage$Adapter;,
        Lcom/termux/app/ux/UxFilesPage$Glyph;,
        Lcom/termux/app/ux/UxFilesPage$Holder;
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

.field private final adapter:Lcom/termux/app/ux/UxFilesPage$Adapter;

.field private final all:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxFilesPage$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private cardBg:I

.field private clearBtn:Landroid/widget/ImageView;

.field private final collator:Ljava/text/Collator;

.field private crumbRow:Landroid/widget/LinearLayout;

.field private crumbScroll:Landroid/widget/HorizontalScrollView;

.field private currentDir:Ljava/io/File;

.field private dark:Z

.field private editor:Lcom/termux/app/ux/UxTextEditor;

.field private freeBytes:J

.field private ftp:Lcom/termux/app/ux/UxFtpBrowser;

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
            "Lcom/termux/app/ux/UxFilesPage$Entry;",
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

.field private stateIcon:Landroid/widget/ImageView;

.field private stateTitle:Landroid/widget/TextView;

.field private stroke:I

.field private subtitle:Landroid/widget/TextView;

.field private textDim:I

.field private textMain:I

.field private thinBar:Landroid/widget/ProgressBar;

.field private upBtn:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 5

    .line 154
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 105
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->main:Landroid/os/Handler;

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->all:Ljava/util/List;

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->shown:Ljava/util/List;

    .line 108
    new-instance v0, Lcom/termux/app/ux/UxFilesPage$Adapter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/termux/app/ux/UxFilesPage$Adapter;-><init>(Lcom/termux/app/ux/UxFilesPage;Lcom/termux/app/ux/UxFilesPage$1;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->adapter:Lcom/termux/app/ux/UxFilesPage$Adapter;

    .line 109
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-static {v0}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->collator:Ljava/text/Collator;

    const/4 v0, 0x0

    .line 114
    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    .line 115
    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->sortKey:I

    const/4 v2, 0x1

    .line 116
    iput-boolean v2, p0, Lcom/termux/app/ux/UxFilesPage;->sortAsc:Z

    .line 117
    iput-boolean v0, p0, Lcom/termux/app/ux/UxFilesPage;->showHidden:Z

    .line 118
    const-string v3, ""

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->query:Ljava/lang/String;

    .line 119
    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->loadSeq:I

    .line 120
    iput-boolean v2, p0, Lcom/termux/app/ux/UxFilesPage;->loaded:Z

    const-wide/16 v3, -0x1

    .line 121
    iput-wide v3, p0, Lcom/termux/app/ux/UxFilesPage;->freeBytes:J

    .line 155
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    .line 157
    :try_start_0
    const-string v3, "uxfiles"

    invoke-virtual {p1, v3, v0}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->prefs:Landroid/content/SharedPreferences;

    .line 158
    const-string v4, "sort_key"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/termux/app/ux/UxFilesPage;->sortKey:I

    .line 159
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "sort_asc"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, p0, Lcom/termux/app/ux/UxFilesPage;->sortAsc:Z

    .line 160
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "show_hidden"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, p0, Lcom/termux/app/ux/UxFilesPage;->showHidden:Z

    .line 161
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "root_mode"

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->hasStorageAccess()Z

    move-result p1

    xor-int/2addr p1, v2

    invoke-interface {v3, v4, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 164
    :goto_0
    iget p1, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    if-eq p1, v2, :cond_0

    .line 165
    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    .line 167
    :cond_0
    iget p1, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->rootDirFor(I)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->rootDir:Ljava/io/File;

    .line 168
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    .line 171
    :try_start_1
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->prefs:Landroid/content/SharedPreferences;

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const-string v0, "last_path"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    if-eqz v1, :cond_2

    .line 173
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 174
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->underRoot(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 175
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_2
    return-void
.end method

.method private EntryMenu(Lcom/termux/app/ux/UxFilesPage$Entry;)V
    .locals 5

    .line 990
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->dir:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->name:Ljava/lang/String;

    .line 991
    invoke-static {v0}, Lcom/termux/app/ux/UxFilesPage;->kindOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "text"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesPage;->kindOf(Ljava/lang/String;)Ljava/lang/String;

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

    .line 992
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 993
    const-string v3, "\u6253\u5f00"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 994
    iget-boolean v3, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->dir:Z

    if-nez v3, :cond_2

    .line 995
    const-string v3, "\u7528\u5176\u4ed6\u5e94\u7528\u6253\u5f00"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    if-eqz v0, :cond_3

    .line 998
    const-string v3, "\u7f16\u8f91\u6587\u672c"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1000
    :cond_3
    const-string v3, "\u91cd\u547d\u540d"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1001
    const-string v3, "\u590d\u5236\u8def\u5f84"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1002
    const-string v3, "\u6743\u9650"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1003
    const-string v3, "\u8be6\u60c5"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1004
    iget-boolean v3, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->dir:Z

    if-nez v3, :cond_4

    .line 1005
    const-string v3, "\u5728\u7ec8\u7aef\u6253\u5f00"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1007
    :cond_4
    const-string v3, "\u5220\u9664"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1009
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v4, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->name:Ljava/lang/String;

    .line 1010
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/String;

    .line 1011
    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/termux/app/ux/UxFilesPage$14;

    invoke-direct {v2, p0, p1, v0}, Lcom/termux/app/ux/UxFilesPage$14;-><init>(Lcom/termux/app/ux/UxFilesPage;Lcom/termux/app/ux/UxFilesPage$Entry;Z)V

    invoke-virtual {v3, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 1016
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1017
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxFilesPage;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->sortDialog()V

    return-void
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxFilesPage;Z)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->applyFilter(Z)V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxFilesPage;)Landroid/widget/EditText;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxFilesPage;)Ljava/util/List;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->shown:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxFilesPage;Lcom/termux/app/ux/UxFilesPage$Entry;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->openEntry(Lcom/termux/app/ux/UxFilesPage$Entry;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxFilesPage;Lcom/termux/app/ux/UxFilesPage$Entry;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->EntryMenu(Lcom/termux/app/ux/UxFilesPage$Entry;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxFilesPage;)Landroid/widget/HorizontalScrollView;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->crumbScroll:Landroid/widget/HorizontalScrollView;

    return-object p0
.end method

.method static synthetic access$1600(Ljava/io/File;)I
    .locals 0

    .line 67
    invoke-static {p0}, Lcom/termux/app/ux/UxFilesPage;->countChildren(Ljava/io/File;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxFilesPage;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesPage;->loadSeq:I

    return p0
.end method

.method static synthetic access$1802(Lcom/termux/app/ux/UxFilesPage;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/termux/app/ux/UxFilesPage;->loaded:Z

    return p1
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxFilesPage;)Ljava/util/List;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->all:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxFilesPage;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->load()V

    return-void
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxFilesPage;)Landroid/widget/ProgressBar;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->thinBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$2102(Lcom/termux/app/ux/UxFilesPage;J)J
    .locals 0

    .line 67
    iput-wide p1, p0, Lcom/termux/app/ux/UxFilesPage;->freeBytes:J

    return-wide p1
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)J
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->dirFreeSpace(Ljava/io/File;)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxFilesPage;)Landroid/os/Handler;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxFilesPage;)Ljava/text/Collator;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->collator:Ljava/text/Collator;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/termux/app/ux/UxFilesPage;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    return p0
.end method

.method static synthetic access$2502(Lcom/termux/app/ux/UxFilesPage;I)I
    .locals 0

    .line 67
    iput p1, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    return p1
.end method

.method static synthetic access$2600(Lcom/termux/app/ux/UxFilesPage;)Z
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->hasAccess()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2700(Lcom/termux/app/ux/UxFilesPage;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->requestStorage()V

    return-void
.end method

.method static synthetic access$2800(Lcom/termux/app/ux/UxFilesPage;Lcom/termux/app/ux/UxFilesPage$Entry;IZ)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxFilesPage;->handleMenu(Lcom/termux/app/ux/UxFilesPage$Entry;IZ)V

    return-void
.end method

.method static synthetic access$2900(Ljava/io/File;)Z
    .locals 0

    .line 67
    invoke-static {p0}, Lcom/termux/app/ux/UxFilesPage;->deleteRecursive(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxFilesPage;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->overflowMenu()V

    return-void
.end method

.method static synthetic access$3000(Lcom/termux/app/ux/UxFilesPage;[Landroid/widget/TextView;I)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxFilesPage;->paintChips([Landroid/widget/TextView;I)V

    return-void
.end method

.method static synthetic access$3102(Lcom/termux/app/ux/UxFilesPage;I)I
    .locals 0

    .line 67
    iput p1, p0, Lcom/termux/app/ux/UxFilesPage;->sortKey:I

    return p1
.end method

.method static synthetic access$3202(Lcom/termux/app/ux/UxFilesPage;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/termux/app/ux/UxFilesPage;->sortAsc:Z

    return p1
.end method

.method static synthetic access$3300(Lcom/termux/app/ux/UxFilesPage;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lcom/termux/app/ux/UxFilesPage;->showHidden:Z

    return p0
.end method

.method static synthetic access$3302(Lcom/termux/app/ux/UxFilesPage;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/termux/app/ux/UxFilesPage;->showHidden:Z

    return p1
.end method

.method static synthetic access$3400(Lcom/termux/app/ux/UxFilesPage;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->savePrefs()V

    return-void
.end method

.method static synthetic access$3500(Lcom/termux/app/ux/UxFilesPage;)Ljava/io/File;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->rootDir:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$3502(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->rootDir:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$3600(Lcom/termux/app/ux/UxFilesPage;I)Ljava/io/File;
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->rootDirFor(I)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3700(Lcom/termux/app/ux/UxFilesPage;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->renderCrumbs()V

    return-void
.end method

.method static synthetic access$3800(Lcom/termux/app/ux/UxFilesPage;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->openFtp()V

    return-void
.end method

.method static synthetic access$3900(Lcom/termux/app/ux/UxFilesPage;)Landroid/app/Activity;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxFilesPage;)Z
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->canGoUp()Z

    move-result p0

    return p0
.end method

.method static synthetic access$4000(Lcom/termux/app/ux/UxFilesPage;F)I
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$4100(Lcom/termux/app/ux/UxFilesPage;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesPage;->textMain:I

    return p0
.end method

.method static synthetic access$4200(Lcom/termux/app/ux/UxFilesPage;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    return p0
.end method

.method static synthetic access$4300(Lcom/termux/app/ux/UxFilesPage;IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 67
    invoke-direct/range {p0 .. p6}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4400(II)I
    .locals 0

    .line 67
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$4500(Lcom/termux/app/ux/UxFilesPage;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxFilesPage;->icon(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$4600(Lcom/termux/app/ux/UxFilesPage;Ljava/lang/String;)I
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->kindColor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$4700(Lcom/termux/app/ux/UxFilesPage;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lcom/termux/app/ux/UxFilesPage;->dark:Z

    return p0
.end method

.method static synthetic access$4800(Lcom/termux/app/ux/UxFilesPage;IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/termux/app/ux/UxFilesPage;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4900(Lcom/termux/app/ux/UxFilesPage;Lcom/termux/app/ux/UxFilesPage$Entry;)Ljava/lang/String;
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->metaOf(Lcom/termux/app/ux/UxFilesPage$Entry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxFilesPage;)Ljava/io/File;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$5000(Lcom/termux/app/ux/UxFilesPage;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesPage;->accent:I

    return p0
.end method

.method static synthetic access$502(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$5100(Lcom/termux/app/ux/UxFilesPage;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesPage;->cardBg:I

    return p0
.end method

.method static synthetic access$5200(Lcom/termux/app/ux/UxFilesPage;)I
    .locals 0

    .line 67
    iget p0, p0, Lcom/termux/app/ux/UxFilesPage;->stroke:I

    return p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->navigateTo(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxFilesPage;Ljava/lang/String;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxFilesPage;)Ljava/lang/String;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->query:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$802(Lcom/termux/app/ux/UxFilesPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->query:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxFilesPage;)Landroid/widget/ImageView;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/termux/app/ux/UxFilesPage;->clearBtn:Landroid/widget/ImageView;

    return-object p0
.end method

.method private addCrumbs()V
    .locals 11

    .line 460
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 461
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 462
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 463
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v3

    invoke-virtual {v0, v4, v5, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 465
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->upBtn:Landroid/widget/ImageView;

    .line 466
    const-string v4, "ux_ic_up"

    const-string v5, "drawable"

    invoke-direct {p0, v4, v5}, Lcom/termux/app/ux/UxFilesPage;->icon(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 467
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->upBtn:Landroid/widget/ImageView;

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    invoke-virtual {v3, v5, v6, v7, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 468
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->upBtn:Landroid/widget/ImageView;

    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    iget v5, p0, Lcom/termux/app/ux/UxFilesPage;->accent:I

    const v6, 0xffffff

    and-int/2addr v5, v6

    const/high16 v6, 0x33000000

    or-int/2addr v5, v6

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    iget v6, p0, Lcom/termux/app/ux/UxFilesPage;->cardBg:I

    const/4 v7, 0x1

    iget v8, p0, Lcom/termux/app/ux/UxFilesPage;->stroke:I

    const/16 v9, 0xa

    .line 469
    invoke-direct {p0, v6, v9, v7, v8}, Lcom/termux/app/ux/UxFilesPage;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    const/4 v7, 0x0

    invoke-direct {v4, v5, v6, v7}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 468
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 470
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->upBtn:Landroid/widget/ImageView;

    new-instance v4, Lcom/termux/app/ux/UxFilesPage$4;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxFilesPage$4;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 479
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->upBtn:Landroid/widget/ImageView;

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/16 v5, 0x22

    const/16 v6, 0x22

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 481
    new-instance v3, Landroid/widget/HorizontalScrollView;

    iget-object v5, v4, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v3, v4, Lcom/termux/app/ux/UxFilesPage;->crumbScroll:Landroid/widget/HorizontalScrollView;

    .line 482
    invoke-virtual {v3, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 483
    iget-object v3, v4, Lcom/termux/app/ux/UxFilesPage;->crumbScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v3, v1}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 484
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v4, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v4, Lcom/termux/app/ux/UxFilesPage;->crumbRow:Landroid/widget/LinearLayout;

    .line 485
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 486
    iget-object v3, v4, Lcom/termux/app/ux/UxFilesPage;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 487
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->crumbScroll:Landroid/widget/HorizontalScrollView;

    iget-object v3, v4, Lcom/termux/app/ux/UxFilesPage;->crumbRow:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 488
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->crumbScroll:Landroid/widget/HorizontalScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 490
    iget-object v1, v4, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addHeader()V
    .locals 13

    .line 397
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 398
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 399
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 400
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v2

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v2, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 402
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 403
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 404
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 405
    const-string v5, "\u6587\u4ef6"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41b00000    # 22.0f

    .line 406
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 407
    const-string v5, "sans-serif"

    invoke-static {v5, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 408
    iget v5, p0, Lcom/termux/app/ux/UxFilesPage;->textMain:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 409
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 410
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/termux/app/ux/UxFilesPage;->subtitle:Landroid/widget/TextView;

    const/high16 v5, 0x41400000    # 12.0f

    .line 413
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 414
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesPage;->subtitle:Landroid/widget/TextView;

    iget v5, p0, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 415
    iget-object v4, p0, Lcom/termux/app/ux/UxFilesPage;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 416
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->subtitle:Landroid/widget/TextView;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 417
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->subtitle:Landroid/widget/TextView;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v5, -0x1

    const/4 v6, -0x2

    const/4 v7, 0x0

    const/4 v8, 0x3

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    move-object v6, v4

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 418
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 420
    new-instance v1, Lcom/termux/app/ux/UxFilesPage$Glyph;

    iget-object v2, v6, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    const/4 v3, 0x2

    iget v4, v6, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    invoke-direct {v1, v2, v3, v4}, Lcom/termux/app/ux/UxFilesPage$Glyph;-><init>(Landroid/content/Context;II)V

    new-instance v2, Lcom/termux/app/ux/UxFilesPage$1;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFilesPage$1;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxFilesPage;->roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/16 v7, 0x26

    const/16 v8, 0x26

    .line 424
    invoke-direct/range {v6 .. v12}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 420
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    const-string v1, "ux_ic_refresh"

    iget v2, v6, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxFilesPage;->iconView(Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesPage$2;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFilesPage$2;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxFilesPage;->roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 429
    invoke-direct/range {v6 .. v12}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 425
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    const-string v1, "ux_ic_more"

    iget v2, v6, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxFilesPage;->iconView(Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesPage$3;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFilesPage$3;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxFilesPage;->roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    const/4 v11, 0x0

    .line 434
    invoke-direct/range {v6 .. v12}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 430
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 436
    iget-object v1, v6, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addList()V
    .locals 7

    .line 555
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->listWrap:Landroid/widget/FrameLayout;

    .line 556
    new-instance v0, Landroid/widget/ListView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    .line 557
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->adapter:Lcom/termux/app/ux/UxFilesPage$Adapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 558
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 559
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 560
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 561
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 562
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v1

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v1, v6}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 563
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/termux/app/ux/UxFilesPage$7;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesPage$7;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 568
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/termux/app/ux/UxFilesPage$8;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesPage$8;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 574
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->listWrap:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 576
    new-instance v0, Landroid/widget/ProgressBar;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    const/4 v3, 0x0

    const v6, 0x1010078

    invoke-direct {v0, v1, v3, v6}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->thinBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x1

    .line 577
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 578
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->thinBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 579
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->listWrap:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->thinBar:Landroid/widget/ProgressBar;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    const/16 v6, 0x30

    invoke-direct {v3, v5, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 581
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->buildStateBox()V

    .line 582
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->listWrap:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBox:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 584
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->listWrap:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v5, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addSearch()V
    .locals 12

    .line 494
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 495
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 496
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 497
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v1, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 498
    iget v2, p0, Lcom/termux/app/ux/UxFilesPage;->inputBg:I

    const/16 v3, 0xd

    invoke-direct {p0, v2, v3, v1, v1}, Lcom/termux/app/ux/UxFilesPage;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 500
    new-instance v2, Lcom/termux/app/ux/UxFilesPage$Glyph;

    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    iget v4, p0, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    invoke-direct {v2, v3, v1, v4}, Lcom/termux/app/ux/UxFilesPage$Glyph;-><init>(Landroid/content/Context;II)V

    const/16 v10, 0x8

    const/4 v11, 0x0

    const/16 v6, 0x11

    const/16 v7, 0x11

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, p0

    .line 501
    invoke-direct/range {v5 .. v11}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    move-object v4, v5

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 503
    new-instance v2, Landroid/widget/EditText;

    iget-object v3, v4, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    const/4 v3, 0x0

    .line 504
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 505
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    const-string v3, "\u641c\u7d22\u5f53\u524d\u6587\u4ef6\u5939"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 506
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    iget v3, v4, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    const/16 v5, 0xcc

    invoke-static {v3, v5}, Lcom/termux/app/ux/UxFilesPage;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 507
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    iget v3, v4, Lcom/termux/app/ux/UxFilesPage;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 508
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    const/high16 v3, 0x41580000    # 13.5f

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 509
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 510
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 511
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 512
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setMinHeight(I)V

    .line 513
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setMinimumHeight(I)V

    .line 514
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setIncludeFontPadding(Z)V

    .line 515
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    new-instance v3, Lcom/termux/app/ux/UxFilesPage$5;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxFilesPage$5;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 528
    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42280000    # 42.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, v4, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, v4, Lcom/termux/app/ux/UxFilesPage;->clearBtn:Landroid/widget/ImageView;

    .line 531
    const-string v2, "ux_ic_close"

    const-string v3, "drawable"

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxFilesPage;->icon(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 532
    iget-object v1, v4, Lcom/termux/app/ux/UxFilesPage;->clearBtn:Landroid/widget/ImageView;

    iget v2, v4, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 533
    iget-object v1, v4, Lcom/termux/app/ux/UxFilesPage;->clearBtn:Landroid/widget/ImageView;

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v2

    invoke-virtual {v1, v3, v5, v6, v2}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 534
    iget-object v1, v4, Lcom/termux/app/ux/UxFilesPage;->clearBtn:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 535
    iget-object v1, v4, Lcom/termux/app/ux/UxFilesPage;->clearBtn:Landroid/widget/ImageView;

    new-instance v2, Lcom/termux/app/ux/UxFilesPage$6;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFilesPage$6;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 540
    iget-object v1, v4, Lcom/termux/app/ux/UxFilesPage;->clearBtn:Landroid/widget/ImageView;

    const/4 v10, 0x0

    const/16 v5, 0x1e

    const/16 v6, 0x1e

    const/4 v7, 0x2

    invoke-direct/range {v4 .. v10}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 542
    iget-object v1, v4, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    const/16 v9, 0x10

    const/4 v5, -0x1

    const/4 v6, -0x2

    const/16 v7, 0x10

    const/16 v8, 0xc

    invoke-direct/range {v4 .. v10}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addStat()V
    .locals 5

    .line 546
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->statLine:Landroid/widget/TextView;

    const/high16 v1, 0x41380000    # 11.5f

    .line 547
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 548
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->statLine:Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    const/16 v2, 0xdd

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesPage;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 549
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->statLine:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 550
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->statLine:Landroid/widget/TextView;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 551
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->statLine:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private applyFilter(Z)V
    .locals 6

    .line 779
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 780
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->query:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 781
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->all:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxFilesPage$Entry;

    .line 782
    iget-boolean v4, p0, Lcom/termux/app/ux/UxFilesPage;->showHidden:Z

    if-nez v4, :cond_0

    iget-object v4, v3, Lcom/termux/app/ux/UxFilesPage$Entry;->name:Ljava/lang/String;

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 785
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1

    iget-object v4, v3, Lcom/termux/app/ux/UxFilesPage$Entry;->name:Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_1

    goto :goto_0

    .line 788
    :cond_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 790
    :cond_2
    iget v1, p0, Lcom/termux/app/ux/UxFilesPage;->sortKey:I

    .line 791
    iget-boolean v2, p0, Lcom/termux/app/ux/UxFilesPage;->sortAsc:Z

    .line 792
    new-instance v3, Lcom/termux/app/ux/UxFilesPage$12;

    invoke-direct {v3, p0, v1, v2}, Lcom/termux/app/ux/UxFilesPage$12;-><init>(Lcom/termux/app/ux/UxFilesPage;IZ)V

    invoke-static {v0, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 811
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->shown:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 812
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->shown:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 813
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->adapter:Lcom/termux/app/ux/UxFilesPage$Adapter;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFilesPage$Adapter;->notifyDataSetChanged()V

    if-eqz p1, :cond_3

    .line 815
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    .line 817
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->updateHeaderStats()V

    .line 818
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->updateState()V

    return-void
.end method

.method private buildStateBox()V
    .locals 14

    .line 588
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBox:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    .line 589
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 590
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBox:Landroid/widget/LinearLayout;

    const/16 v7, 0x11

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 591
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBox:Landroid/widget/LinearLayout;

    const/high16 v2, 0x42000000    # 32.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v3

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v2

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 592
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBox:Landroid/widget/LinearLayout;

    const/16 v9, 0x8

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 594
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateIcon:Landroid/widget/ImageView;

    .line 595
    const-string v2, "ux_ic_folder"

    const-string v3, "drawable"

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxFilesPage;->icon(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 596
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->stateIcon:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42500000    # 52.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 598
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateTitle:Landroid/widget/TextView;

    const/high16 v2, 0x41680000    # 14.5f

    .line 599
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 600
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateTitle:Landroid/widget/TextView;

    const-string v10, "sans-serif-medium"

    const/4 v11, 0x0

    invoke-static {v10, v11}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 601
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateTitle:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxFilesPage;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 602
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateTitle:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 603
    iget-object v12, p0, Lcom/termux/app/ux/UxFilesPage;->stateBox:Landroid/widget/LinearLayout;

    iget-object v13, p0, Lcom/termux/app/ux/UxFilesPage;->stateTitle:Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0xe

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 605
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateHint:Landroid/widget/TextView;

    const/high16 v2, 0x41480000    # 12.5f

    .line 606
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 607
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateHint:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 608
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateHint:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 609
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateHint:Landroid/widget/TextView;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 610
    iget-object v12, p0, Lcom/termux/app/ux/UxFilesPage;->stateBox:Landroid/widget/LinearLayout;

    iget-object v13, p0, Lcom/termux/app/ux/UxFilesPage;->stateHint:Landroid/widget/TextView;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 612
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    const/high16 v2, 0x41500000    # 13.0f

    .line 613
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 614
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    invoke-static {v10, v11}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 615
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 616
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 617
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v3

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 618
    iget v1, p0, Lcom/termux/app/ux/UxFilesPage;->accent:I

    const/16 v2, 0xc

    invoke-direct {p0, v1, v2, v11, v11}, Lcom/termux/app/ux/UxFilesPage;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 619
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    const v4, 0x33ffffff

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v3, v4, v1, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 620
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 621
    iget-object v7, p0, Lcom/termux/app/ux/UxFilesPage;->stateBox:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0x10

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildUi()V
    .locals 2

    .line 356
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 357
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 358
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/termux/app/ux/UxFilesPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 359
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->addHeader()V

    .line 360
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->addCrumbs()V

    .line 361
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->addSearch()V

    .line 362
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->addStat()V

    .line 363
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->addList()V

    .line 364
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->query:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 365
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->renderCrumbs()V

    return-void

    .line 368
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->resolveTheme()V

    .line 369
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 370
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 371
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/termux/app/ux/UxFilesPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 372
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    const-string v1, "ux_files_page"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 373
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->addHeader()V

    .line 374
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->addCrumbs()V

    .line 375
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->addSearch()V

    .line 376
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->addStat()V

    .line 377
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->addList()V

    return-void
.end method

.method private canGoUp()Z
    .locals 2

    .line 337
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->rootDir:Ljava/io/File;

    .line 338
    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesPage;->underRoot(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private chip(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 1296
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1297
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 1298
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    .line 1299
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1300
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method private confirmDelete(Lcom/termux/app/ux/UxFilesPage$Entry;)V
    .locals 4

    .line 1109
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->dir:Z

    if-eqz v0, :cond_0

    .line 1110
    const-string v0, "\u6587\u4ef6\u5939\u5185\u7684\u6240\u6709\u5185\u5bb9\u90fd\u4f1a\u88ab\u5220\u9664\uff0c\u4e14\u65e0\u6cd5\u6062\u590d\u3002"

    goto :goto_0

    .line 1111
    :cond_0
    const-string v0, "\u6587\u4ef6\u5c06\u88ab\u6c38\u4e45\u5220\u9664\uff0c\u65e0\u6cd5\u6062\u590d\u3002"

    .line 1112
    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5220\u9664\u300c"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u300d\uff1f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1113
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1114
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxFilesPage$16;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxFilesPage$16;-><init>(Lcom/termux/app/ux/UxFilesPage;Lcom/termux/app/ux/UxFilesPage$Entry;)V

    .line 1115
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 1122
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1123
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static countChildren(Ljava/io/File;)I
    .locals 1

    const/4 v0, -0x1

    .line 762
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return v0

    .line 763
    :cond_0
    array-length p0, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method private static deleteRecursive(Ljava/io/File;)Z
    .locals 5

    const/4 v0, 0x0

    .line 1128
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1129
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1131
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 1132
    invoke-static {v4}, Lcom/termux/app/ux/UxFilesPage;->deleteRecursive(Ljava/io/File;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1136
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method private details(Ljava/io/File;)V
    .locals 4

    .line 1143
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u8def\u5f84\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1144
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1145
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1146
    const-string v2, "\u7c7b\u578b\n\u6587\u4ef6\u5939\n\n\u5305\u542b\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1147
    invoke-static {p1}, Lcom/termux/app/ux/UxFilesPage;->countChildren(Ljava/io/File;)I

    move-result v2

    if-gez v2, :cond_0

    .line 1148
    const-string v2, "\u65e0\u6cd5\u8bfb\u53d6"

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u9879"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1150
    :cond_1
    const-string v1, "\u7c7b\u578b\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/UxFilesPage;->extOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u6587\u4ef6\n\n\u5927\u5c0f\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1151
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesPage;->readableSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u5b57\u8282\uff09\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1153
    :goto_1
    const-string v1, "\u4fee\u6539\u65f6\u95f4\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesPage;->formatTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n\u6743\u9650\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1154
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->safeSymbolic(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->safeOctal(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1155
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1156
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1157
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u5173\u95ed"

    const/4 v2, 0x0

    .line 1158
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxFilesPage$17;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxFilesPage$17;-><init>(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)V

    .line 1159
    const-string p1, "\u590d\u5236\u8def\u5f84"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1168
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private dirFreeSpace(Ljava/io/File;)J
    .locals 2

    .line 771
    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 772
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private dp(F)I
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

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

    .line 1625
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 1626
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static extOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2e

    .line 1591
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    .line 1592
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method private static formatTime(J)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    .line 1580
    const-string p0, "-"

    return-object p0

    .line 1582
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1583
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 1584
    invoke-virtual {v1, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v2, 0x1

    .line 1585
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 1586
    const-string v0, "MM-dd HH:mm"

    goto :goto_0

    :cond_1
    const-string v0, "yyyy-MM-dd"

    .line 1587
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

.method private handleMenu(Lcom/termux/app/ux/UxFilesPage$Entry;IZ)V
    .locals 2

    if-nez p2, :cond_0

    .line 1024
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->openEntry(Lcom/termux/app/ux/UxFilesPage$Entry;)V

    return-void

    .line 1027
    :cond_0
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->dir:Z

    const/4 v1, 0x1

    if-nez v0, :cond_2

    if-ne p2, v1, :cond_1

    .line 1029
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->file:Ljava/io/File;

    const-string p2, "*/*"

    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxFilesPage;->openWithSystem(Ljava/io/File;Ljava/lang/String;)Z

    return-void

    :cond_1
    const/4 v1, 0x2

    :cond_2
    if-eqz p3, :cond_4

    add-int/lit8 p3, v1, 0x1

    if-ne p2, v1, :cond_3

    .line 1035
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->openEditor(Ljava/io/File;)V

    return-void

    :cond_3
    move v1, p3

    :cond_4
    add-int/lit8 p3, v1, 0x1

    if-ne p2, v1, :cond_5

    .line 1040
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->rename(Lcom/termux/app/ux/UxFilesPage$Entry;)V

    return-void

    :cond_5
    add-int/lit8 v0, v1, 0x2

    if-ne p2, p3, :cond_6

    .line 1045
    :try_start_0
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p3, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->file:Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/termux/app/ux/UxShellActivity;->copyToClipboard(Ljava/lang/String;)V

    .line 1046
    const-string p2, "\u5df2\u590d\u5236\u8def\u5f84"

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxFilesPage;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 1048
    :catchall_0
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->toast(Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    add-int/lit8 p3, v1, 0x3

    if-ne p2, v0, :cond_7

    .line 1053
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->permissions(Ljava/io/File;)V

    return-void

    :cond_7
    add-int/lit8 v0, v1, 0x4

    if-ne p2, p3, :cond_8

    .line 1057
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->details(Ljava/io/File;)V

    return-void

    .line 1060
    :cond_8
    iget-boolean p3, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->dir:Z

    if-nez p3, :cond_a

    add-int/lit8 v1, v1, 0x5

    if-ne p2, v0, :cond_9

    .line 1063
    :try_start_1
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/termux/app/ux/UxShellActivity;->openTerminalAt(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    .line 1065
    :catchall_1
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u7ec8\u7aef"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->toast(Ljava/lang/String;)V

    goto :goto_0

    :cond_9
    move v0, v1

    :cond_a
    if-ne p2, v0, :cond_b

    .line 1071
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->confirmDelete(Lcom/termux/app/ux/UxFilesPage$Entry;)V

    :cond_b
    :goto_0
    return-void
.end method

.method private hasAccess()Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 343
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->hasStorageAccess()Z

    move-result v2

    if-nez v2, :cond_1

    iget v2, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v2, v1, :cond_0

    goto :goto_0

    :cond_0
    return v0

    :cond_1
    :goto_0
    return v1

    :catchall_0
    nop

    .line 345
    iget v2, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    if-ne v2, v1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private homeRoot()Ljava/io/File;
    .locals 2

    .line 313
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 314
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 315
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 319
    :catchall_0
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private icon(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 1691
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    const/4 p1, 0x0

    return p1
.end method

.method private iconView(Ljava/lang/String;I)Landroid/widget/ImageView;
    .locals 3

    .line 441
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 442
    const-string v1, "drawable"

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/UxFilesPage;->icon(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 443
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    const/high16 p1, 0x41000000    # 8.0f

    .line 444
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result p2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result p1

    invoke-virtual {v0, p2, v1, v2, p1}, Landroid/widget/ImageView;->setPadding(IIII)V

    return-object v0
.end method

.method private kindColor(Ljava/lang/String;)I
    .locals 3

    .line 1648
    const-string v0, "dir"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1649
    const-string p1, "ux_file_folder"

    goto :goto_0

    .line 1650
    :cond_0
    const-string v0, "image"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1651
    const-string p1, "ux_file_image"

    goto :goto_0

    .line 1652
    :cond_1
    const-string v0, "video"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1653
    const-string p1, "ux_file_video"

    goto :goto_0

    .line 1654
    :cond_2
    const-string v0, "music"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1655
    const-string p1, "ux_file_music"

    goto :goto_0

    .line 1656
    :cond_3
    const-string v0, "text"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1657
    const-string p1, "ux_file_text"

    goto :goto_0

    .line 1658
    :cond_4
    const-string v0, "code"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1659
    const-string p1, "ux_file_code"

    goto :goto_0

    .line 1660
    :cond_5
    const-string v0, "archive"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1661
    const-string p1, "ux_file_archive"

    goto :goto_0

    .line 1660
    :cond_6
    const-string p1, "ux_file_other"

    .line 1664
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "color"

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_7

    .line 1666
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 1670
    :catchall_0
    :cond_7
    iget p1, p0, Lcom/termux/app/ux/UxFilesPage;->accent:I

    return p1
.end method

.method static kindOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 35

    .line 1597
    invoke-static/range {p0 .. p0}, Lcom/termux/app/ux/UxFilesPage;->extOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1598
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "other"

    if-nez v1, :cond_0

    return-object v2

    .line 1601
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

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1602
    const-string v0, "image"

    return-object v0

    .line 1604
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

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1605
    const-string v0, "video"

    return-object v0

    .line 1607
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

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1608
    const-string v0, "music"

    return-object v0

    .line 1610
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

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1611
    const-string v0, "archive"

    return-object v0

    .line 1613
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

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1616
    const-string v0, "code"

    return-object v0

    .line 1618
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

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->eq(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1619
    const-string v0, "text"

    return-object v0

    :cond_6
    return-object v2
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 1288
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1289
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41400000    # 12.0f

    .line 1290
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1291
    iget p1, p0, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method private load()V
    .locals 4

    .line 706
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 707
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->rootDir:Ljava/io/File;

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    .line 709
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    .line 710
    iget v1, p0, Lcom/termux/app/ux/UxFilesPage;->loadSeq:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxFilesPage;->loadSeq:I

    const/4 v2, 0x0

    .line 711
    iput-boolean v2, p0, Lcom/termux/app/ux/UxFilesPage;->loaded:Z

    .line 712
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->thinBar:Landroid/widget/ProgressBar;

    if-eqz v3, :cond_1

    .line 713
    invoke-virtual {v3, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 715
    :cond_1
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/termux/app/ux/UxFilesPage$11;

    invoke-direct {v3, p0, v0, v1}, Lcom/termux/app/ux/UxFilesPage$11;-><init>(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;I)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 757
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 381
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p3

    .line 382
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result p1

    int-to-float p2, p4

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result p2

    int-to-float p3, p5

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result p3

    int-to-float p4, p6

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result p4

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method private metaOf(Lcom/termux/app/ux/UxFilesPage$Entry;)Ljava/lang/String;
    .locals 3

    .line 1481
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->dir:Z

    if-eqz v0, :cond_2

    .line 1482
    iget v0, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->childCount:I

    if-gez v0, :cond_0

    .line 1483
    const-string p1, "\u6587\u4ef6\u5939"

    return-object p1

    .line 1485
    :cond_0
    iget v0, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->childCount:I

    if-nez v0, :cond_1

    const-string p1, "\u7a7a\u6587\u4ef6\u5939"

    return-object p1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->childCount:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u9879"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1487
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->size:J

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesPage;->readableSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->mtime:J

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesPage;->formatTime(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static mimeOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1634
    const-string v0, "image"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1635
    const-string p0, "image/*"

    return-object p0

    .line 1637
    :cond_0
    const-string v0, "video"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1638
    const-string p0, "video/*"

    return-object p0

    .line 1640
    :cond_1
    const-string v0, "music"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1641
    const-string p0, "audio/*"

    return-object p0

    .line 1643
    :cond_2
    const-string p0, "*/*"

    return-object p0
.end method

.method private navigateTo(Ljava/io/File;)V
    .locals 1

    if-eqz p1, :cond_2

    .line 691
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 695
    :cond_0
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    .line 696
    const-string p1, ""

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->query:Ljava/lang/String;

    .line 697
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    .line 698
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 700
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->savePrefs()V

    .line 701
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->renderCrumbs()V

    .line 702
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->load()V

    return-void

    .line 692
    :cond_2
    :goto_0
    const-string p1, "\u65e0\u6cd5\u8fdb\u5165\u8be5\u76ee\u5f55"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private openEditor(Ljava/io/File;)V
    .locals 3

    .line 952
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->editor:Lcom/termux/app/ux/UxTextEditor;

    if-nez v0, :cond_0

    .line 953
    new-instance v0, Lcom/termux/app/ux/UxTextEditor;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPageContainer()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxTextEditor;-><init>(Lcom/termux/app/ux/UxShellActivity;Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->editor:Lcom/termux/app/ux/UxTextEditor;

    .line 955
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->editor:Lcom/termux/app/ux/UxTextEditor;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxTextEditor;->open(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 957
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u6253\u4e0d\u5f00\u8fd9\u4e2a\u6587\u4ef6\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private openEntry(Lcom/termux/app/ux/UxFilesPage$Entry;)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    .line 933
    :cond_0
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->dir:Z

    if-eqz v0, :cond_1

    .line 934
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->navigateTo(Ljava/io/File;)V

    return-void

    .line 937
    :cond_1
    iget-object v0, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesPage;->kindOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 938
    const-string v1, "text"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "code"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 942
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

    .line 943
    :cond_3
    iget-object v1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->file:Ljava/io/File;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesPage;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesPage;->openWithSystem(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    :goto_0
    return-void

    .line 947
    :cond_4
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->EntryMenu(Lcom/termux/app/ux/UxFilesPage$Entry;)V

    return-void

    .line 939
    :cond_5
    :goto_1
    iget-object p1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->openEditor(Ljava/io/File;)V

    return-void
.end method

.method private openFtp()V
    .locals 4

    .line 963
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    if-nez v0, :cond_0

    .line 964
    new-instance v0, Lcom/termux/app/ux/UxFtpBrowser;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPageContainer()Landroid/view/ViewGroup;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    invoke-direct {v0, v1, v2, v3}, Lcom/termux/app/ux/UxFtpBrowser;-><init>(Lcom/termux/app/ux/UxShellActivity;Landroid/view/ViewGroup;Ljava/io/File;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    .line 966
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser;->open()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 968
    :catchall_0
    const-string v0, "FTP \u6d4f\u89c8\u5668\u4e0d\u53ef\u7528"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesPage;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private openWithSystem(Ljava/io/File;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    .line 974
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-static {v1, p1}, Lcom/termux/app/ux/UxFileProvider;->uriFor(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_0

    return v0

    .line 978
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 979
    invoke-virtual {v1, p1, p2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x1

    .line 980
    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 981
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {p2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 984
    :catchall_0
    const-string p1, "\u6ca1\u6709\u53ef\u6253\u5f00\u8be5\u7c7b\u578b\u6587\u4ef6\u7684\u5e94\u7528"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->toast(Ljava/lang/String;)V

    return v0
.end method

.method private overflowMenu()V
    .locals 3

    .line 1315
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1316
    const-string v1, "\u6392\u5e8f\u65b9\u5f0f"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1317
    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesPage;->showHidden:Z

    if-eqz v1, :cond_0

    const-string v1, "\u9690\u85cf\u9690\u85cf\u6587\u4ef6"

    goto :goto_0

    :cond_0
    const-string v1, "\u663e\u793a\u9690\u85cf\u6587\u4ef6"

    :goto_0
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1318
    iget v1, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const-string v1, "\u5207\u6362\u5230\u5185\u90e8\u5b58\u50a8"

    goto :goto_1

    :cond_1
    const-string v1, "\u5207\u6362\u5230 Termux \u4e3b\u76ee\u5f55"

    :goto_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1319
    const-string v1, "\u901a\u8fc7 FTP \u8fde\u63a5"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1320
    const-string v1, "\u6587\u4ef6\u8bbf\u95ee\u6743\u9650"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1321
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    .line 1322
    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/termux/app/ux/UxFilesPage$23;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFilesPage$23;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1354
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private paintChips([Landroid/widget/TextView;I)V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1305
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_4

    if-ne v1, p2, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    .line 1307
    :goto_1
    aget-object v3, p1, v1

    if-eqz v2, :cond_1

    const/4 v4, -0x1

    goto :goto_2

    :cond_1
    iget v4, p0, Lcom/termux/app/ux/UxFilesPage;->textMain:I

    :goto_2
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v2, :cond_2

    .line 1308
    iget v3, p0, Lcom/termux/app/ux/UxFilesPage;->accent:I

    goto :goto_3

    :cond_2
    iget v3, p0, Lcom/termux/app/ux/UxFilesPage;->inputBg:I

    :goto_3
    const/16 v4, 0xa

    invoke-direct {p0, v3, v4, v0, v0}, Lcom/termux/app/ux/UxFilesPage;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    .line 1309
    aget-object v4, p1, v1

    new-instance v5, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v2, :cond_3

    const v2, 0x33ffffff

    goto :goto_4

    .line 1310
    :cond_3
    iget v2, p0, Lcom/termux/app/ux/UxFilesPage;->accent:I

    const v6, 0xffffff

    and-int/2addr v2, v6

    const/high16 v6, 0x22000000

    or-int/2addr v2, v6

    :goto_4
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    const/4 v6, 0x0

    invoke-direct {v5, v2, v3, v6}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1309
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private permissions(Ljava/io/File;)V
    .locals 5

    .line 1172
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x2

    .line 1173
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 1174
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->safeOctal(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1175
    const-string v1, "\u4f8b\u5982 644"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    .line 1176
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 1177
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1178
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u6743\u9650"

    .line 1179
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5f53\u524d\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1180
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->safeSymbolic(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->safeOctal(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n\u8f93\u5165\u516b\u8fdb\u5236\u6743\u9650\uff0c\u4f8b\u5982 644 / 755"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1181
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesPage$18;

    invoke-direct {v2, p0, v0, p1}, Lcom/termux/app/ux/UxFilesPage$18;-><init>(Lcom/termux/app/ux/UxFilesPage;Landroid/widget/EditText;Ljava/io/File;)V

    .line 1182
    const-string p1, "\u5e94\u7528"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 1194
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1195
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static readableSize(J)Ljava/lang/String;
    .locals 7

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 1555
    const-string p0, "-"

    return-object p0

    :cond_0
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_1

    .line 1558
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " B"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    long-to-double p0, p0

    .line 1561
    const-string v0, "TB"

    const-string v1, "PB"

    const-string v2, "KB"

    const-string v3, "MB"

    const-string v4, "GB"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    :goto_0
    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    cmpl-double v4, p0, v2

    if-ltz v4, :cond_2

    const/4 v4, 0x4

    if-ge v1, v4, :cond_2

    div-double/2addr p0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmpl-double v6, p0, v2

    if-ltz v6, :cond_3

    .line 1569
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v5, [Ljava/lang/Object;

    aput-object p0, p1, v4

    const-string p0, "%.0f"

    invoke-static {v2, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_3
    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    cmpl-double v6, p0, v2

    if-ltz v6, :cond_4

    .line 1571
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v5, [Ljava/lang/Object;

    aput-object p0, p1, v4

    const-string p0, "%.1f"

    invoke-static {v2, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1573
    :cond_4
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v5, [Ljava/lang/Object;

    aput-object p0, p1, v4

    const-string p0, "%.2f"

    invoke-static {v2, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 1575
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p0, v0, v1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private rebuild()V
    .locals 0

    .line 294
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->buildUi()V

    .line 295
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->load()V

    return-void
.end method

.method private rename(Lcom/termux/app/ux/UxFilesPage$Entry;)V
    .locals 5

    .line 1076
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1077
    iget-object v1, p1, Lcom/termux/app/ux/UxFilesPage$Entry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    .line 1078
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1079
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 1080
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1081
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u91cd\u547d\u540d"

    .line 1082
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1083
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesPage$15;

    invoke-direct {v2, p0, v0, p1}, Lcom/termux/app/ux/UxFilesPage$15;-><init>(Lcom/termux/app/ux/UxFilesPage;Landroid/widget/EditText;Lcom/termux/app/ux/UxFilesPage$Entry;)V

    .line 1084
    const-string p1, "\u786e\u5b9a"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 1104
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1105
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private renderCrumbs()V
    .locals 10

    .line 627
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 628
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    if-nez v0, :cond_0

    return-void

    .line 631
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 632
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    :cond_1
    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 634
    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 635
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->rootDir:Ljava/io/File;

    invoke-virtual {v1, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    .line 638
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 639
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesPage;->underRoot(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_1

    :cond_3
    :goto_0
    const/4 v1, 0x0

    .line 644
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_a

    .line 645
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 646
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    if-ne v1, v4, :cond_4

    const/4 v4, 0x1

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :goto_2
    if-lez v1, :cond_5

    .line 648
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 649
    const-string v7, "\u203a"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41500000    # 13.0f

    .line 650
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 651
    iget v7, p0, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    const/16 v8, 0x99

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxFilesPage;->withAlpha(II)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x40000000    # 2.0f

    .line 652
    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v7

    invoke-virtual {v6, v8, v2, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 653
    iget-object v7, p0, Lcom/termux/app/ux/UxFilesPage;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 655
    :cond_5
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-nez v1, :cond_6

    .line 656
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->rootLabel()Ljava/lang/String;

    move-result-object v7

    goto :goto_3

    :cond_6
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    .line 657
    :goto_3
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_7

    .line 658
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    .line 660
    :cond_7
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41480000    # 12.5f

    .line 661
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 662
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 663
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v5, 0x43160000    # 150.0f

    .line 664
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setMaxWidth(I)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 665
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v7

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v9

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v8

    invoke-virtual {v6, v7, v9, v5, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz v4, :cond_8

    .line 666
    iget v5, p0, Lcom/termux/app/ux/UxFilesPage;->accent:I

    goto :goto_4

    :cond_8
    iget v5, p0, Lcom/termux/app/ux/UxFilesPage;->textMain:I

    :goto_4
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 667
    const-string v5, "sans-serif"

    invoke-static {v5, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-nez v4, :cond_9

    .line 670
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    iget v5, p0, Lcom/termux/app/ux/UxFilesPage;->accent:I

    const v7, 0xffffff

    and-int/2addr v5, v7

    const/high16 v7, 0x22000000

    or-int/2addr v5, v7

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    iget v7, p0, Lcom/termux/app/ux/UxFilesPage;->cardBg:I

    const/16 v8, 0x8

    .line 671
    invoke-direct {p0, v7, v8, v2, v2}, Lcom/termux/app/ux/UxFilesPage;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v4, v5, v7, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 670
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 672
    new-instance v4, Lcom/termux/app/ux/UxFilesPage$9;

    invoke-direct {v4, p0, v3}, Lcom/termux/app/ux/UxFilesPage$9;-><init>(Lcom/termux/app/ux/UxFilesPage;Ljava/io/File;)V

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 678
    :cond_9
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->crumbRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    .line 680
    :cond_a
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->upBtn:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->canGoUp()Z

    move-result v1

    if-eqz v1, :cond_b

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_5

    :cond_b
    const v1, 0x3ecccccd    # 0.4f

    :goto_5
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 681
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxFilesPage$10;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesPage$10;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private requestStorage()V
    .locals 1

    .line 905
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->requestStorageAccess()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 907
    :catchall_0
    const-string v0, "\u8bf7\u5230\u7cfb\u7edf\u8bbe\u7f6e\u91cc\u5f00\u542f\u6587\u4ef6\u8bbf\u95ee\u6743\u9650"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesPage;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private resolveTheme()V
    .locals 4

    .line 270
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->systemDark()Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFilesPage;->dark:Z

    if-eqz v0, :cond_0

    const v0, -0xedecea

    goto :goto_0

    :cond_0
    const v0, -0x80706

    .line 271
    :goto_0
    const-string v1, "uxBg"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->pageBg:I

    .line 272
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesPage;->dark:Z

    if-eqz v0, :cond_1

    const v0, -0xe3e1de

    goto :goto_1

    :cond_1
    const/4 v0, -0x1

    :goto_1
    const-string v1, "uxSurface"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->cardBg:I

    .line 273
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesPage;->dark:Z

    if-eqz v0, :cond_2

    const v0, -0xd5d2cd

    goto :goto_2

    :cond_2
    const v0, -0x161411

    :goto_2
    const-string v1, "uxDivider"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->stroke:I

    .line 274
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesPage;->dark:Z

    if-eqz v0, :cond_3

    const v0, -0x191716

    goto :goto_3

    :cond_3
    const v0, -0xe9e7e3

    :goto_3
    const-string v1, "uxText"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->textMain:I

    .line 275
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesPage;->dark:Z

    if-eqz v0, :cond_4

    const v0, -0x655f56

    goto :goto_4

    :cond_4
    const v0, -0x837968

    :goto_4
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    .line 276
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesPage;->dark:Z

    if-eqz v0, :cond_5

    const v0, -0xdcd9d5

    goto :goto_5

    :cond_5
    const v0, -0x100e0b

    :goto_5
    const-string v1, "uxInputBg"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxFilesPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->inputBg:I

    .line 277
    const-string v0, "colorPrimary"

    const v1, -0xc28101

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxFilesPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->accent:I

    if-ne v0, v1, :cond_6

    .line 280
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "ux_accent"

    const-string v2, "color"

    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_6

    .line 282
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->accent:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_6
    return-void
.end method

.method private rootDirFor(I)Ljava/io/File;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 323
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->homeRoot()Ljava/io/File;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->storageRoot()Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method private rootLabel()Ljava/lang/String;
    .locals 2

    .line 350
    iget v0, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v0, "Termux \u4e3b\u76ee\u5f55"

    return-object v0

    :cond_0
    const-string v0, "\u5185\u90e8\u5b58\u50a8"

    return-object v0
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 387
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 388
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p2

    .line 389
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-lez p3, :cond_0

    int-to-float p1, p3

    .line 391
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private roundIcon(Landroid/view/View;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 6

    .line 449
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 450
    iget v1, p0, Lcom/termux/app/ux/UxFilesPage;->cardBg:I

    iget v2, p0, Lcom/termux/app/ux/UxFilesPage;->stroke:I

    const/16 v3, 0xb

    const/4 v4, 0x1

    invoke-direct {p0, v1, v3, v4, v2}, Lcom/termux/app/ux/UxFilesPage;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 451
    iget v2, p0, Lcom/termux/app/ux/UxFilesPage;->accent:I

    const v3, 0xffffff

    and-int/2addr v2, v3

    const/high16 v3, 0x33000000

    or-int/2addr v2, v3

    .line 452
    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    const/4 v5, 0x0

    invoke-direct {v3, v2, v1, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 453
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 454
    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 455
    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setClickable(Z)V

    return-object v0
.end method

.method private safeOctal(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 1683
    :try_start_0
    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->modeOf(Ljava/io/File;)I

    move-result p1

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->octal(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1685
    :catchall_0
    const-string p1, "-"

    return-object p1
.end method

.method private safeSymbolic(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 1675
    :try_start_0
    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->modeOf(Ljava/io/File;)I

    move-result p1

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissions;->symbolic(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1677
    :catchall_0
    const-string p1, "-"

    return-object p1
.end method

.method private savePrefs()V
    .locals 3

    .line 913
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->prefs:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    goto :goto_1

    .line 916
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sort_key"

    iget v2, p0, Lcom/termux/app/ux/UxFilesPage;->sortKey:I

    .line 917
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sort_asc"

    iget-boolean v2, p0, Lcom/termux/app/ux/UxFilesPage;->sortAsc:Z

    .line 918
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "show_hidden"

    iget-boolean v2, p0, Lcom/termux/app/ux/UxFilesPage;->showHidden:Z

    .line 919
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "root_mode"

    iget v2, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    .line 920
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_path"

    .line 921
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    if-nez v2, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 922
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_1
    return-void
.end method

.method private showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 879
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 880
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->stateBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 881
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->stateTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 882
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage;->stateHint:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 883
    iget-object p2, p0, Lcom/termux/app/ux/UxFilesPage;->stateIcon:Landroid/widget/ImageView;

    if-nez p1, :cond_0

    const-string p1, "ux_ic_storage"

    goto :goto_0

    :cond_0
    const-string p1, "ux_ic_folder"

    :goto_0
    const-string p3, "drawable"

    invoke-direct {p0, p1, p3}, Lcom/termux/app/ux/UxFilesPage;->icon(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 884
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->stateIcon:Landroid/widget/ImageView;

    iget p2, p0, Lcom/termux/app/ux/UxFilesPage;->textDim:I

    const/16 p3, 0x66

    invoke-static {p2, p3}, Lcom/termux/app/ux/UxFilesPage;->withAlpha(II)I

    move-result p2

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    if-nez p4, :cond_1

    .line 886
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 887
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 889
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 890
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 891
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->stateBtn:Landroid/widget/TextView;

    new-instance p2, Lcom/termux/app/ux/UxFilesPage$13;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/UxFilesPage$13;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private sortDialog()V
    .locals 19

    move-object/from16 v0, p0

    .line 1199
    iget v1, v0, Lcom/termux/app/ux/UxFilesPage;->sortKey:I

    filled-new-array {v1}, [I

    move-result-object v7

    .line 1200
    iget-boolean v1, v0, Lcom/termux/app/ux/UxFilesPage;->sortAsc:Z

    const/4 v8, 0x1

    new-array v9, v8, [Z

    const/4 v10, 0x0

    aput-boolean v1, v9, v10

    .line 1201
    iget-boolean v1, v0, Lcom/termux/app/ux/UxFilesPage;->showHidden:Z

    new-array v11, v8, [Z

    aput-boolean v1, v11, v10

    .line 1203
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1204
    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 1205
    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v3

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    invoke-virtual {v12, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1207
    const-string v1, "\u6392\u5e8f\u4f9d\u636e"

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 1208
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v13, -0x2

    invoke-direct {v2, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1210
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1211
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v1, 0x3

    .line 1212
    new-array v15, v1, [Landroid/widget/TextView;

    .line 1213
    const-string v2, "\u5927\u5c0f"

    const-string v3, "\u65f6\u95f4"

    const-string v4, "\u540d\u79f0"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v5, 0x42100000    # 36.0f

    const/high16 v6, 0x3f800000    # 1.0f

    if-ge v3, v1, :cond_0

    .line 1216
    aget-object v1, v2, v3

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    aput-object v1, v15, v3

    const/16 v17, 0x1

    .line 1217
    new-instance v8, Lcom/termux/app/ux/UxFilesPage$19;

    invoke-direct {v8, v0, v7, v3, v15}, Lcom/termux/app/ux/UxFilesPage$19;-><init>(Lcom/termux/app/ux/UxFilesPage;[II[Landroid/widget/TextView;)V

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1223
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    invoke-direct {v1, v10, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1224
    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1225
    aget-object v4, v15, v3

    invoke-virtual {v14, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    const/4 v1, 0x3

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    const/16 v17, 0x1

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v3, 0x42100000    # 36.0f

    const/4 v5, 0x0

    const/4 v1, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    const/high16 v16, 0x42100000    # 36.0f

    const/4 v3, 0x0

    const/high16 v18, 0x41000000    # 8.0f

    const/16 v4, 0x8

    const/high16 v13, 0x42100000    # 36.0f

    .line 1227
    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1229
    const-string v1, "\u987a\u5e8f"

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxFilesPage;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v14

    const/4 v5, 0x0

    const/4 v1, -0x1

    const/16 v4, 0xe

    .line 1230
    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1232
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1233
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v1, 0x2

    .line 1234
    new-array v2, v1, [Landroid/widget/TextView;

    .line 1235
    const-string v3, "\u5347\u5e8f"

    const-string v4, "\u964d\u5e8f"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v1, :cond_2

    if-nez v4, :cond_1

    const/4 v5, 0x1

    goto :goto_2

    :cond_1
    const/4 v5, 0x0

    .line 1238
    :goto_2
    aget-object v6, v3, v4

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxFilesPage;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    aput-object v6, v2, v4

    .line 1239
    new-instance v1, Lcom/termux/app/ux/UxFilesPage$20;

    invoke-direct {v1, v0, v9, v5, v2}, Lcom/termux/app/ux/UxFilesPage$20;-><init>(Lcom/termux/app/ux/UxFilesPage;[ZZ[Landroid/widget/TextView;)V

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1245
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v5

    invoke-direct {v1, v10, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 1246
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxFilesPage;->dp(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1247
    aget-object v6, v2, v4

    invoke-virtual {v14, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    const/4 v1, 0x2

    goto :goto_1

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

    .line 1249
    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1251
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1252
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 1253
    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1254
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1255
    const-string v2, "\u663e\u793a\u9690\u85cf\u6587\u4ef6"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41580000    # 13.5f

    .line 1256
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1257
    iget v2, v0, Lcom/termux/app/ux/UxFilesPage;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1258
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v10, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1259
    new-instance v1, Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 1260
    aget-boolean v2, v11, v10

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 1261
    new-instance v2, Lcom/termux/app/ux/UxFilesPage$21;

    invoke-direct {v2, v0, v11}, Lcom/termux/app/ux/UxFilesPage$21;-><init>(Lcom/termux/app/ux/UxFilesPage;[Z)V

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1266
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/16 v4, 0x12

    .line 1267
    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxFilesPage;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1269
    aget v1, v7, v10

    invoke-direct {v0, v15, v1}, Lcom/termux/app/ux/UxFilesPage;->paintChips([Landroid/widget/TextView;I)V

    .line 1270
    aget-boolean v1, v9, v10

    xor-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v13, v1}, Lcom/termux/app/ux/UxFilesPage;->paintChips([Landroid/widget/TextView;I)V

    .line 1272
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1273
    invoke-virtual {v1, v12}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFilesPage$22;

    invoke-direct {v2, v0, v7, v9, v11}, Lcom/termux/app/ux/UxFilesPage$22;-><init>(Lcom/termux/app/ux/UxFilesPage;[I[Z[Z)V

    .line 1274
    const-string v3, "\u5b8c\u6210"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    .line 1283
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1284
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private storageRoot()Ljava/io/File;
    .locals 2

    .line 302
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 304
    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 308
    :catchall_0
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private systemDark()Z
    .locals 2

    .line 244
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 250
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 254
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 255
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 256
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 258
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 260
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 261
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_2
    :goto_0
    return p2
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 1703
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 1705
    :catchall_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->act:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private underRoot(Ljava/io/File;)Z
    .locals 3

    const/4 v0, 0x0

    .line 328
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    .line 329
    iget v1, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFilesPage;->rootDirFor(I)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    .line 330
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    return v0

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1

    :catchall_0
    return v0
.end method

.method private updateHeaderStats()V
    .locals 10

    .line 825
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->shown:Ljava/util/List;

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

    check-cast v7, Lcom/termux/app/ux/UxFilesPage$Entry;

    .line 826
    iget-boolean v8, v7, Lcom/termux/app/ux/UxFilesPage$Entry;->dir:Z

    if-eqz v8, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 830
    iget-wide v7, v7, Lcom/termux/app/ux/UxFilesPage$Entry;->size:J

    add-long/2addr v5, v7

    goto :goto_0

    .line 833
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->subtitle:Landroid/widget/TextView;

    const-string v7, " \u00b7 "

    if-eqz v0, :cond_2

    .line 834
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->rootLabel()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u4e2a\u6587\u4ef6\u5939 \u00b7 "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u4e2a\u6587\u4ef6"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 836
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->statLine:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    .line 837
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 838
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->query:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const-string v8, " \u9879"

    if-lez v1, :cond_3

    .line 839
    const-string v1, "\u5339\u914d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->shown:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 841
    :cond_3
    const-string v1, "\u5171 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->shown:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    if-lez v4, :cond_4

    .line 844
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxFilesPage;->readableSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 846
    :cond_4
    iget v1, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    if-nez v1, :cond_5

    iget-wide v4, p0, Lcom/termux/app/ux/UxFilesPage;->freeBytes:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_5

    .line 847
    const-string v1, " \u00b7 \u53ef\u7528 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/termux/app/ux/UxFilesPage;->freeBytes:J

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxFilesPage;->readableSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 849
    :cond_5
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage;->statLine:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    return-void
.end method

.method private updateState()V
    .locals 4

    .line 854
    iget v0, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_0

    .line 856
    const-string v0, "\u6388\u6743\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u6743\u9650\u300d\u540e\u624d\u80fd\u6d4f\u89c8\u5185\u90e8\u5b58\u50a8\u3002"

    const-string v2, "\u53bb\u6388\u6743"

    const-string v3, "\u9700\u8981\u6587\u4ef6\u8bbf\u95ee\u6743\u9650"

    invoke-direct {p0, v1, v3, v0, v2}, Lcom/termux/app/ux/UxFilesPage;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 860
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesPage;->loaded:Z

    if-nez v0, :cond_1

    .line 861
    const-string v0, "\u53ef\u80fd\u5df2\u88ab\u5220\u9664\u6216\u6ca1\u6709\u8bfb\u53d6\u6743\u9650\u3002"

    const-string v1, "\u91cd\u8bd5"

    const/4 v2, 0x3

    const-string v3, "\u65e0\u6cd5\u8bfb\u53d6\u8fd9\u4e2a\u6587\u4ef6\u5939"

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/termux/app/ux/UxFilesPage;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 864
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 865
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_2

    .line 866
    const-string v0, "\u6ca1\u6709\u5339\u914d\u7684\u6587\u4ef6"

    const-string v2, "\u6362\u4e2a\u5173\u952e\u8bcd\u8bd5\u8bd5\uff0c\u53ea\u5728\u5f53\u524d\u6587\u4ef6\u5939\u5185\u641c\u7d22\u3002"

    const/4 v3, 0x2

    invoke-direct {p0, v3, v0, v2, v1}, Lcom/termux/app/ux/UxFilesPage;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 869
    :cond_2
    const-string v0, "\u8fd9\u4e2a\u6587\u4ef6\u5939\u662f\u7a7a\u7684"

    const-string v2, "\u901a\u8fc7 Web \u6587\u4ef6\u670d\u52a1\u5668\u6216 FTP \u4f20\u70b9\u4e1c\u897f\u8fdb\u6765\u3002"

    const/4 v3, 0x1

    invoke-direct {p0, v3, v0, v2, v1}, Lcom/termux/app/ux/UxFilesPage;->showState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 874
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->stateBox:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 875
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    return-void
.end method

.method private static withAlpha(II)I
    .locals 1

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

    .line 209
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 210
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->ftp:Lcom/termux/app/ux/UxFtpBrowser;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser;->onBackPressed()Z

    return v1

    .line 213
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->editor:Lcom/termux/app/ux/UxTextEditor;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/termux/app/ux/UxTextEditor;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 214
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->editor:Lcom/termux/app/ux/UxTextEditor;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxTextEditor;->attemptClose()V

    return v1

    .line 217
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->query:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 218
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->searchBox:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return v1

    .line 221
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->canGoUp()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 222
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->currentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesPage;->navigateTo(Ljava/io/File;)V

    return v1

    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 2

    .line 186
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->buildUi()V

    .line 187
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->shell:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage;->root:Landroid/view/View;

    .line 189
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->load()V

    return-void
.end method

.method public onHide()V
    .locals 0

    return-void
.end method

.method public onShow()V
    .locals 2

    .line 194
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFilesPage;->dark:Z

    .line 195
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->resolveTheme()V

    .line 196
    iget-boolean v1, p0, Lcom/termux/app/ux/UxFilesPage;->dark:Z

    if-eq v0, v1, :cond_0

    .line 197
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->rebuild()V

    return-void

    .line 200
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->load()V

    return-void
.end method

.method public openStorageNow()V
    .locals 1

    const/4 v0, 0x0

    .line 230
    iput v0, p0, Lcom/termux/app/ux/UxFilesPage;->rootMode:I

    .line 231
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesPage;->rootDirFor(I)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->rootDir:Ljava/io/File;

    .line 232
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->savePrefs()V

    .line 233
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage;->rootDir:Ljava/io/File;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFilesPage;->navigateTo(Ljava/io/File;)V

    return-void
.end method

.method public refresh()V
    .locals 0

    .line 238
    invoke-direct {p0}, Lcom/termux/app/ux/UxFilesPage;->load()V

    return-void
.end method
