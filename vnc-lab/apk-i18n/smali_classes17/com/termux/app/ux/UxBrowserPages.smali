.class public final Lcom/termux/app/ux/UxBrowserPages;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxBrowserPages$Host;
    }
.end annotation


# static fields
.field private static final TAG_DL_STATE:Ljava/lang/String; = "ux_dl_state"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;[Landroid/widget/TextView;I)V
    .locals 0

    .line 39
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPages;->selectTab(Landroid/app/Activity;[Landroid/widget/TextView;I)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 0

    .line 39
    invoke-static {p0, p1, p2, p3}, Lcom/termux/app/ux/UxBrowserPages;->fillBookmarks(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 39
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxBrowserPages;->clearDownloads(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->describe(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Landroid/app/Activity;)Landroid/content/SharedPreferences;
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->historyPrefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0

    .line 39
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPages;->fillHistory(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0

    .line 39
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPages;->fillOffline(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;)Landroid/content/SharedPreferences;
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->bmPrefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(IIF)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 39
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPages;->lparam(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V
    .locals 0

    .line 39
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPages;->setEditMode(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V

    return-void
.end method

.method static synthetic access$700(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0

    .line 39
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPages;->deleteSelected(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$800(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V
    .locals 0

    .line 39
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPages;->openSelected(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    return-void
.end method

.method static synthetic access$900(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V
    .locals 0

    .line 39
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPages;->selectAll(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V

    return-void
.end method

.method private static bmPrefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;
    .locals 2

    .line 914
    const-string v0, "ux_browser_bookmarks"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static bookmarkRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 0

    .line 589
    invoke-static {p0, p1, p2, p3}, Lcom/termux/app/ux/UxBrowserPages;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static bottomBar(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 5

    .line 565
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 566
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 567
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 568
    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 569
    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 570
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->divider(Landroid/app/Activity;)Landroid/view/View;

    .line 572
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42480000    # 50.0f

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result p0

    const/4 v2, -0x1

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 573
    return-object v0
.end method

.method private static bottomButton(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 3

    .line 577
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 578
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 579
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 580
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 581
    if-eqz p2, :cond_0

    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 582
    xor-int/lit8 p1, p2, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 583
    const/high16 p1, 0x40800000    # 4.0f

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result p2

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v2

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result p1

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-virtual {v0, p2, v2, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 584
    return-object v0
.end method

.method private static clearDownloads(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 1

    .line 412
    invoke-static {}, Lcom/termux/app/ux/UxDownloader;->clearFinished()V

    .line 413
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/termux/app/ux/UxBrowserPages;->fillDownloads(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 414
    const-string p1, "\u5df2\u6e05\u9664\u5df2\u5b8c\u6210\u7684\u4e0b\u8f7d"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 415
    return-void
.end method

.method private static deleteSelected(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 8

    .line 805
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->bmPrefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 806
    const-string v1, "items"

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->load(Landroid/app/Activity;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 807
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 808
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_2

    .line 809
    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    .line 810
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_0

    check-cast v6, Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "\u2713"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x1

    goto :goto_1

    :cond_0
    move v6, v4

    .line 811
    :goto_1
    if-nez v6, :cond_1

    array-length v6, v2

    if-ge v5, v6, :cond_1

    .line 812
    aget-object v6, v2, v5

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 808
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 815
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 816
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 817
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_3

    .line 818
    const/16 v5, 0xa

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 820
    :cond_3
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 821
    goto :goto_2

    .line 822
    :cond_4
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 823
    const-string v0, ""

    invoke-static {p0, p1, p2, v0}, Lcom/termux/app/ux/UxBrowserPages;->fillBookmarks(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 824
    return-void
.end method

.method private static describe(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;
    .locals 5

    .line 709
    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    packed-switch v0, :pswitch_data_0

    .line 728
    const-string p0, "\u6392\u961f\u4e2d"

    return-object p0

    .line 715
    :pswitch_0
    const-string p0, "\u5df2\u53d6\u6d88"

    return-object p0

    .line 713
    :pswitch_1
    const-string p0, "\u5931\u8d25"

    return-object p0

    .line 711
    :pswitch_2
    iget-wide v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPages;->humanSize(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 717
    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 718
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDownloader$Task;->percent()I

    move-result v1

    if-ltz v1, :cond_0

    .line 719
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDownloader$Task;->percent()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "% \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 721
    :cond_0
    iget-wide v1, p0, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxBrowserPages;->humanSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 722
    iget-wide v1, p0, Lcom/termux/app/ux/UxDownloader$Task;->speedBps:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    .line 723
    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/termux/app/ux/UxDownloader$Task;->speedBps:J

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxBrowserPages;->humanSize(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/s"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 725
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static divider(Landroid/app/Activity;)Landroid/view/View;
    .locals 3

    .line 558
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 559
    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 560
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result p0

    const/4 v2, 0x1

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 v2, -0x1

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    return-object v0
.end method

.method private static downloadRow(Landroid/app/Activity;Lcom/termux/app/ux/UxDownloader$Task;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 7

    .line 667
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 668
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 669
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 670
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v2

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 671
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 672
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 673
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->selectableBg(Landroid/app/Activity;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 675
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 676
    iget-object v3, p1, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    invoke-static {v3}, Lcom/termux/app/ux/UxBrowserPages;->isApk(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "APK"

    goto :goto_0

    :cond_0
    iget-object v3, p1, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    invoke-static {v3}, Lcom/termux/app/ux/UxBrowserPages;->fileType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 677
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 678
    const/16 v4, 0x11

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 679
    sget v4, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 680
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v5, 0xa

    invoke-static {p0, v4, v5}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 681
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {p0, v5}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v6

    invoke-static {p0, v5}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 682
    invoke-static {p0, v3}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 683
    invoke-virtual {v0, p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 685
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 686
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 687
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 689
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 690
    iget-object v4, p1, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 691
    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 692
    sget v4, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 693
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 694
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 695
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 697
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 698
    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPages;->describe(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 699
    const/high16 p1, 0x41300000    # 11.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 700
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 701
    const/high16 p1, 0x40400000    # 3.0f

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-virtual {v2, v1, p0, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 702
    const-string p0, "ux_dl_state"

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 703
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 705
    return-object v0
.end method

.method private static dp(Landroid/app/Activity;F)I
    .locals 0

    .line 927
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static emptyState(Landroid/app/Activity;)Landroid/view/View;
    .locals 5

    .line 760
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 761
    const-string v1, "\u00af\\_(\u30c4)_/\u00af"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 762
    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 763
    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 764
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 765
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v2

    const/high16 v3, 0x42700000    # 60.0f

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-virtual {v0, v2, v3, v4, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 766
    return-object v0
.end method

.method private static fileType(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 855
    if-nez p0, :cond_0

    .line 856
    const-string p0, "?"

    return-object p0

    .line 858
    :cond_0
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 859
    if-ltz v0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 862
    :cond_1
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 863
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-le v0, v1, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0

    .line 860
    :cond_3
    :goto_0
    const-string p0, "FILE"

    return-object p0
.end method

.method private static fillBookmarks(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 8

    .line 238
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 239
    const-string v0, "items"

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxBrowserPages;->load(Landroid/app/Activity;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 240
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 241
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v0, v4

    .line 242
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 243
    goto :goto_1

    .line 245
    :cond_0
    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 246
    invoke-virtual {p3, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 247
    :cond_1
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 250
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_4

    .line 251
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->emptyState(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    return-void

    .line 254
    :cond_4
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 255
    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 256
    if-ltz v1, :cond_5

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_5
    move-object v2, v0

    .line 257
    :goto_3
    if-ltz v1, :cond_6

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 258
    :cond_6
    new-instance v1, Lcom/termux/app/ux/UxBrowserPages$10;

    invoke-direct {v1, v0, p2}, Lcom/termux/app/ux/UxBrowserPages$10;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-static {p0, v2, v0, v1}, Lcom/termux/app/ux/UxBrowserPages;->bookmarkRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 264
    goto :goto_2

    .line 265
    :cond_7
    return-void
.end method

.method private static fillDownloads(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V
    .locals 2

    .line 386
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 387
    new-instance p2, Ljava/util/ArrayList;

    invoke-static {}, Lcom/termux/app/ux/UxDownloader;->tasks()Ljava/util/List;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 388
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 389
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->emptyState(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 390
    return-void

    .line 392
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxDownloader$Task;

    .line 393
    new-instance v1, Lcom/termux/app/ux/UxBrowserPages$17;

    invoke-direct {v1, v0, p0}, Lcom/termux/app/ux/UxBrowserPages$17;-><init>(Lcom/termux/app/ux/UxDownloader$Task;Landroid/app/Activity;)V

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPages;->downloadRow(Landroid/app/Activity;Lcom/termux/app/ux/UxDownloader$Task;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 406
    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 407
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 408
    goto :goto_0

    .line 409
    :cond_1
    return-void
.end method

.method private static fillHistory(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 7

    .line 268
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 269
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->loadHistory(Landroid/app/Activity;)[Ljava/lang/String;

    move-result-object v0

    .line 270
    array-length v1, v0

    if-nez v1, :cond_0

    .line 271
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->emptyState(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 272
    return-void

    .line 274
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, v0, v3

    .line 275
    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 276
    if-ltz v5, :cond_1

    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_1
    move-object v6, v4

    .line 277
    :goto_1
    if-ltz v5, :cond_2

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 278
    :cond_2
    new-instance v5, Lcom/termux/app/ux/UxBrowserPages$11;

    invoke-direct {v5, v4, p2}, Lcom/termux/app/ux/UxBrowserPages$11;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-static {p0, v6, v4, v5}, Lcom/termux/app/ux/UxBrowserPages;->historyRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 274
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 285
    :cond_3
    return-void
.end method

.method private static fillOffline(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 4

    .line 288
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 289
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 290
    const-string v0, "\u6682\u65e0\u79bb\u7ebf\u9875\u9762"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 291
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 292
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 293
    const/16 v0, 0x11

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 294
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v1

    const/high16 v2, 0x42700000    # 60.0f

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v2

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-virtual {p2, v1, v2, v3, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 295
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p0, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    return-void
.end method

.method private static historyPrefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;
    .locals 2

    .line 923
    const-string v0, "ux_browser_history"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static historyRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 0

    .line 594
    invoke-static {p0, p1, p2, p3}, Lcom/termux/app/ux/UxBrowserPages;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static hostLetter(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 840
    invoke-static {p0}, Lcom/termux/app/ux/UxSiteIcon;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 841
    const-string v0, "www."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 842
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 844
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 845
    const-string p0, "?"

    return-object p0

    .line 847
    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static humanSize(J)Ljava/lang/String;
    .locals 4

    .line 867
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 868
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

    .line 870
    :cond_0
    const-wide/32 v2, 0x100000

    cmp-long v2, p0, v2

    if-gez v2, :cond_1

    .line 871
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

    .line 873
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

.method private static isApk(Ljava/lang/String;)Z
    .locals 1

    .line 851
    if-eqz p0, :cond_0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".apk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static load(Landroid/app/Activity;Ljava/lang/String;)[Ljava/lang/String;
    .locals 5

    .line 878
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->bmPrefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, ""

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 879
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 882
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 883
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 884
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 885
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 883
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 888
    :cond_2
    new-array p0, v0, [Ljava/lang/String;

    invoke-interface {p1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0

    .line 880
    :cond_3
    :goto_1
    new-array p0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 889
    :catchall_0
    move-exception p0

    .line 890
    new-array p0, v0, [Ljava/lang/String;

    return-object p0
.end method

.method private static loadHistory(Landroid/app/Activity;)[Ljava/lang/String;
    .locals 6

    .line 896
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->historyPrefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "items"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 897
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 900
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 901
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    .line 902
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    .line 903
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 901
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 906
    :cond_2
    new-array p0, v0, [Ljava/lang/String;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0

    .line 898
    :cond_3
    :goto_1
    new-array p0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 907
    :catchall_0
    move-exception p0

    .line 908
    new-array p0, v0, [Ljava/lang/String;

    return-object p0
.end method

.method private static lparam(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 931
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private static lparam(IIF)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 935
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method private static openSelected(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V
    .locals 3

    .line 827
    const/4 p2, 0x0

    move v0, p2

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 828
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    .line 829
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u2713"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 827
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 833
    :cond_1
    const-string p1, "\u5df2\u6253\u5f00\u9009\u4e2d\u4e66\u7b7e"

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 834
    return-void
.end method

.method private static pageRoot(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 2

    .line 492
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 493
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 494
    sget p0, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 495
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    return-object v0
.end method

.method private static row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 9

    .line 599
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 600
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 601
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 602
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v2

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 603
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 604
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 605
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->selectableBg(Landroid/app/Activity;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 609
    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 610
    sget v3, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v4, 0xa

    invoke-static {p0, v3, v4}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {p3, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 611
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v5

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 612
    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {p0, v5}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 613
    invoke-virtual {v0, p3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 615
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 616
    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPages;->hostLetter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 617
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 618
    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 619
    sget v5, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 620
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 621
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 623
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 624
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 625
    const/high16 v7, 0x40e00000    # 7.0f

    invoke-static {p0, v7}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v7

    .line 626
    invoke-virtual {v5, v7, v7, v7, v7}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 627
    const/4 v7, 0x4

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 628
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v8

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v4

    invoke-direct {v7, v8, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v5, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 630
    new-instance p3, Lcom/termux/app/ux/UxBrowserPages$23;

    invoke-direct {p3, v5, v3}, Lcom/termux/app/ux/UxBrowserPages$23;-><init>(Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-static {p0, p2, p3}, Lcom/termux/app/ux/UxSiteIcon;->load(Landroid/content/Context;Ljava/lang/String;Lcom/termux/app/ux/UxSiteIcon$Callback;)V

    .line 641
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 642
    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 643
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 645
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 646
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 647
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 648
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 649
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 650
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 651
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 653
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 654
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 655
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 656
    sget p2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 657
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 658
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 659
    const/high16 p2, 0x40400000    # 3.0f

    invoke-static {p0, p2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-virtual {p1, v1, p0, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 660
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 662
    return-object v0
.end method

.method private static selectAll(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V
    .locals 2

    .line 794
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-ge p0, v0, :cond_2

    .line 795
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 796
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 797
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_1

    .line 798
    check-cast v0, Landroid/widget/TextView;

    if-eqz p2, :cond_0

    const-string v1, "\u2713"

    goto :goto_1

    :cond_0
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 794
    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 801
    :cond_2
    return-void
.end method

.method private static selectTab(Landroid/app/Activity;[Landroid/widget/TextView;I)V
    .locals 2

    .line 551
    const/4 p0, 0x0

    :goto_0
    array-length v0, p1

    if-ge p0, v0, :cond_2

    .line 552
    aget-object v0, p1, p0

    if-ne p0, p2, :cond_0

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_1

    :cond_0
    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 553
    aget-object v0, p1, p0

    if-ne p0, p2, :cond_1

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v1

    goto :goto_2

    :cond_1
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 551
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 555
    :cond_2
    return-void
.end method

.method private static selectableBg(Landroid/app/Activity;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 771
    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 772
    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz v1, :cond_0

    .line 774
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 777
    :cond_0
    goto :goto_0

    .line 776
    :catchall_0
    move-exception p0

    .line 778
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static setEditMode(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V
    .locals 3

    .line 784
    const/4 p0, 0x0

    move v0, p0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 785
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 786
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    .line 787
    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_1

    .line 788
    check-cast v1, Landroid/view/View;

    if-eqz p2, :cond_0

    move v2, p0

    goto :goto_1

    :cond_0
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 784
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 791
    :cond_2
    return-void
.end method

.method private static settingRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 6

    .line 734
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 735
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 736
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 737
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {p0, v5}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v5

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 738
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 739
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 740
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->selectableBg(Landroid/app/Activity;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 742
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 743
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 744
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 745
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 746
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    invoke-direct {p1, v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 748
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 749
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 750
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 751
    const/high16 p0, 0x41500000    # 13.0f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 752
    sget p0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 753
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 756
    :cond_0
    return-object v0
.end method

.method private static settingsPrefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;
    .locals 2

    .line 919
    const-string v0, "ux_browser_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static showBookmarks(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V
    .locals 1

    .line 68
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/termux/app/ux/UxBrowserPages;->showBookmarks(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;I)V

    .line 69
    return-void
.end method

.method public static showBookmarks(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;I)V
    .locals 19

    .line 73
    move-object/from16 v1, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v6, 0x0

    invoke-direct {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 74
    new-instance v5, Lcom/termux/app/ux/UxBrowserPages$1;

    invoke-direct {v5, v0, v9}, Lcom/termux/app/ux/UxBrowserPages$1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 81
    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPages;->pageRoot(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 84
    const-string v0, "\u4e66\u7b7e"

    invoke-static {v1, v5, v0}, Lcom/termux/app/ux/UxBrowserPages;->titleBar(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 85
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 89
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 90
    const/4 v12, 0x1

    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 91
    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v1, v8}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v2

    invoke-static {v1, v8}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v3

    invoke-static {v1, v8}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v13

    invoke-virtual {v4, v2, v6, v3, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 92
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v2, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v4, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 96
    invoke-virtual {v15, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v3

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v8

    invoke-virtual {v15, v3, v6, v8, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 98
    invoke-static {v13, v14}, Lcom/termux/app/ux/UxBrowserPages;->lparam(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v11, v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    const/4 v8, 0x3

    move v3, v2

    new-array v2, v8, [Landroid/widget/TextView;

    .line 101
    const-string v3, "\u5386\u53f2"

    const-string v13, "\u79bb\u7ebf\u9875\u9762"

    filled-new-array {v0, v3, v13}, [Ljava/lang/String;

    move-result-object v13

    .line 102
    move v3, v6

    :goto_0
    const/high16 v0, 0x3f800000    # 1.0f

    if-ge v3, v8, :cond_0

    .line 103
    nop

    .line 104
    aget-object v8, v13, v3

    invoke-static {v1, v8}, Lcom/termux/app/ux/UxBrowserPages;->tab(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    aput-object v8, v2, v3

    .line 105
    aget-object v8, v2, v3

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42380000    # 46.0f

    invoke-static {v1, v12}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v12

    invoke-direct {v14, v6, v12, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    aget-object v8, v2, v3

    new-instance v0, Lcom/termux/app/ux/UxBrowserPages$2;

    const/high16 v12, 0x41800000    # 16.0f

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxBrowserPages$2;-><init>(Landroid/app/Activity;[Landroid/widget/TextView;ILandroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    move-object v14, v5

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    add-int/lit8 v3, v3, 0x1

    const/4 v8, 0x3

    const/4 v12, 0x1

    const/4 v14, -0x2

    goto :goto_0

    .line 123
    :cond_0
    move-object v14, v5

    const/high16 v12, 0x41800000    # 16.0f

    invoke-static {v1, v2, v10}, Lcom/termux/app/ux/UxBrowserPages;->selectTab(Landroid/app/Activity;[Landroid/widget/TextView;I)V

    .line 124
    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPages;->divider(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    new-instance v13, Landroid/widget/EditText;

    invoke-direct {v13, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 128
    const/4 v2, 0x1

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 129
    const-string v2, "\u641c\u7d22"

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 130
    sget v2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 131
    sget v2, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 132
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 133
    invoke-static {v1, v12}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v2

    const/high16 v3, 0x41100000    # 9.0f

    invoke-static {v1, v3}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v5

    invoke-static {v1, v12}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v8

    invoke-static {v1, v3}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v3

    invoke-virtual {v13, v2, v5, v8, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 134
    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v3, 0x3e7

    invoke-static {v1, v2, v3}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v13, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 135
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 136
    invoke-static {v1, v12}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v5

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v1, v8}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v8

    invoke-static {v1, v12}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v12

    const/high16 v15, 0x41000000    # 8.0f

    invoke-static {v1, v15}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v15

    invoke-virtual {v2, v5, v8, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 137
    invoke-virtual {v11, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    invoke-static {v3, v6, v0}, Lcom/termux/app/ux/UxBrowserPages;->lparam(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v11, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPages;->bottomBar(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 143
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    const-string v3, "\u66f4\u591a"

    invoke-static {v1, v3, v6}, Lcom/termux/app/ux/UxBrowserPages;->bottomButton(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v12

    .line 146
    const-string v3, "\u7f16\u8f91"

    invoke-static {v1, v3, v6}, Lcom/termux/app/ux/UxBrowserPages;->bottomButton(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v15

    .line 147
    const-string v3, "\u5168\u9009"

    invoke-static {v1, v3, v6}, Lcom/termux/app/ux/UxBrowserPages;->bottomButton(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 148
    const-string v5, "\u79fb\u52a8"

    const/4 v7, 0x1

    invoke-static {v1, v5, v7}, Lcom/termux/app/ux/UxBrowserPages;->bottomButton(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    .line 149
    const-string v8, "\u5220\u9664"

    invoke-static {v1, v8, v7}, Lcom/termux/app/ux/UxBrowserPages;->bottomButton(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 150
    const-string v7, "\u6253\u5f00"

    invoke-static {v1, v7, v6}, Lcom/termux/app/ux/UxBrowserPages;->bottomButton(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    .line 151
    const-string v0, "\u5b8c\u6210"

    invoke-static {v1, v0, v6}, Lcom/termux/app/ux/UxBrowserPages;->bottomButton(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 152
    move-object/from16 v17, v0

    move-object/from16 v16, v3

    move-object/from16 v18, v5

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    invoke-static {v6, v3, v0}, Lcom/termux/app/ux/UxBrowserPages;->lparam(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    invoke-static {v6, v3, v0}, Lcom/termux/app/ux/UxBrowserPages;->lparam(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    new-instance v0, Lcom/termux/app/ux/UxBrowserPages$3;

    invoke-direct {v0, v1, v4, v14}, Lcom/termux/app/ux/UxBrowserPages$3;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    new-instance v0, Lcom/termux/app/ux/UxBrowserPages$4;

    move-object v3, v8

    move-object v8, v4

    move-object v4, v3

    move-object v5, v7

    move-object/from16 v6, v17

    move-object/from16 v3, v18

    move-object v7, v1

    move-object v1, v2

    move-object/from16 v2, v16

    invoke-direct/range {v0 .. v8}, Lcom/termux/app/ux/UxBrowserPages$4;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    move-object v7, v4

    move-object v4, v8

    move-object v6, v2

    move-object v8, v5

    invoke-virtual {v15, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    new-instance v0, Lcom/termux/app/ux/UxBrowserPages$5;

    move-object v5, v4

    move-object v2, v12

    move-object v3, v15

    move-object/from16 v12, v17

    move-object/from16 v4, p0

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxBrowserPages$5;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    move-object v1, v4

    move-object v4, v5

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    new-instance v0, Lcom/termux/app/ux/UxBrowserPages$6;

    invoke-direct {v0, v1, v4, v14}, Lcom/termux/app/ux/UxBrowserPages$6;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 199
    new-instance v0, Lcom/termux/app/ux/UxBrowserPages$7;

    invoke-direct {v0, v1, v4, v9, v14}, Lcom/termux/app/ux/UxBrowserPages$7;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    new-instance v0, Lcom/termux/app/ux/UxBrowserPages$8;

    invoke-direct {v0, v1, v4}, Lcom/termux/app/ux/UxBrowserPages$8;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    new-instance v0, Lcom/termux/app/ux/UxBrowserPages$9;

    invoke-direct {v0, v1, v4, v14}, Lcom/termux/app/ux/UxBrowserPages$9;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 224
    const/4 v2, 0x1

    if-ne v10, v2, :cond_1

    .line 225
    invoke-static {v1, v4, v14}, Lcom/termux/app/ux/UxBrowserPages;->fillHistory(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    goto :goto_1

    .line 226
    :cond_1
    const/4 v0, 0x2

    if-ne v10, v0, :cond_2

    .line 227
    invoke-static {v1, v4, v14}, Lcom/termux/app/ux/UxBrowserPages;->fillOffline(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    goto :goto_1

    .line 229
    :cond_2
    const-string v0, ""

    invoke-static {v1, v4, v14, v0}, Lcom/termux/app/ux/UxBrowserPages;->fillBookmarks(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 231
    :goto_1
    invoke-interface {v9, v11}, Lcom/termux/app/ux/UxBrowserPages$Host;->showPage(Landroid/view/View;)V

    .line 232
    return-void
.end method

.method public static showDownloads(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V
    .locals 10

    .line 301
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 302
    new-instance v2, Lcom/termux/app/ux/UxBrowserPages$12;

    invoke-direct {v2, v0, p1}, Lcom/termux/app/ux/UxBrowserPages$12;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 309
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->pageRoot(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 311
    const-string v3, "\u4e0b\u8f7d"

    invoke-static {p0, v2, v3}, Lcom/termux/app/ux/UxBrowserPages;->titleBar(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 312
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 313
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->divider(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 315
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 316
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 317
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 318
    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {p0, v5}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {p0, v7}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v7

    invoke-static {p0, v5}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v8

    invoke-static {p0, v5}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v5

    invoke-virtual {v4, v6, v7, v8, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 319
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 320
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v6, v1, v5}, Lcom/termux/app/ux/UxBrowserPages;->lparam(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->bottomBar(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 323
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 324
    const-string v6, "\u65b0\u5efa"

    invoke-static {p0, v6, v1}, Lcom/termux/app/ux/UxBrowserPages;->bottomButton(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    .line 325
    const-string v8, "\u7f16\u8f91"

    invoke-static {p0, v8, v1}, Lcom/termux/app/ux/UxBrowserPages;->bottomButton(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 326
    invoke-static {v1, v7, v5}, Lcom/termux/app/ux/UxBrowserPages;->lparam(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v3, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 327
    invoke-static {v1, v7, v5}, Lcom/termux/app/ux/UxBrowserPages;->lparam(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    new-instance v1, Lcom/termux/app/ux/UxBrowserPages$13;

    invoke-direct {v1, v2, p0}, Lcom/termux/app/ux/UxBrowserPages$13;-><init>(Ljava/lang/Runnable;Landroid/app/Activity;)V

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 334
    new-instance v1, Lcom/termux/app/ux/UxBrowserPages$14;

    invoke-direct {v1, p0, v4}, Lcom/termux/app/ux/UxBrowserPages$14;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 340
    invoke-static {p0, v4, p1}, Lcom/termux/app/ux/UxBrowserPages;->fillDownloads(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 344
    new-instance p0, Lcom/termux/app/ux/UxBrowserPages$15;

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPages$15;-><init>(Landroid/widget/LinearLayout;)V

    .line 369
    invoke-static {p0}, Lcom/termux/app/ux/UxDownloader;->addListener(Lcom/termux/app/ux/UxDownloader$Listener;)V

    .line 370
    new-instance v1, Lcom/termux/app/ux/UxBrowserPages$16;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPages$16;-><init>(Lcom/termux/app/ux/UxDownloader$Listener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 378
    invoke-interface {p1, v0}, Lcom/termux/app/ux/UxBrowserPages$Host;->showPage(Landroid/view/View;)V

    .line 379
    return-void
.end method

.method public static showSettings(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V
    .locals 7

    .line 420
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 421
    new-instance v2, Lcom/termux/app/ux/UxBrowserPages$18;

    invoke-direct {v2, v0, p1}, Lcom/termux/app/ux/UxBrowserPages$18;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 428
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->pageRoot(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 430
    const-string v3, "\u8bbe\u7f6e"

    invoke-static {p0, v2, v3}, Lcom/termux/app/ux/UxBrowserPages;->titleBar(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 431
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 432
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->divider(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 434
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->settingsPrefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 437
    const-string v4, "desktop"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "\u7535\u8111\u7248"

    goto :goto_0

    :cond_0
    const-string v4, "\u624b\u673a\u7248"

    :goto_0
    new-instance v5, Lcom/termux/app/ux/UxBrowserPages$19;

    invoke-direct {v5, v3, v2, p0}, Lcom/termux/app/ux/UxBrowserPages$19;-><init>(Landroid/content/SharedPreferences;Ljava/lang/Runnable;Landroid/app/Activity;)V

    const-string v6, "\u7535\u8111\u6a21\u5f0f (UA)"

    invoke-static {p0, v6, v4, v5}, Lcom/termux/app/ux/UxBrowserPages;->settingRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 448
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->divider(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 450
    const-string v4, "incognito"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "\u5df2\u5f00\u542f"

    goto :goto_1

    :cond_1
    const-string v4, "\u5df2\u5173\u95ed"

    :goto_1
    new-instance v5, Lcom/termux/app/ux/UxBrowserPages$20;

    invoke-direct {v5, v3, v2, p0}, Lcom/termux/app/ux/UxBrowserPages$20;-><init>(Landroid/content/SharedPreferences;Ljava/lang/Runnable;Landroid/app/Activity;)V

    const-string v2, "\u65e0\u75d5\u6a21\u5f0f"

    invoke-static {p0, v2, v4, v5}, Lcom/termux/app/ux/UxBrowserPages;->settingRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 459
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->divider(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 461
    new-instance v2, Lcom/termux/app/ux/UxBrowserPages$21;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxBrowserPages$21;-><init>(Landroid/app/Activity;)V

    const-string v3, "\u6e05\u9664\u6d4f\u89c8\u6570\u636e"

    const-string v4, ""

    invoke-static {p0, v3, v4, v2}, Lcom/termux/app/ux/UxBrowserPages;->settingRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 476
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPages;->divider(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 478
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 479
    const-string v3, "\u5185\u7f6e\u6d4f\u89c8\u5668 \u00b7 GeckoView"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 481
    sget v3, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 482
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 483
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v4

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-virtual {v2, v1, v4, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 484
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 486
    invoke-interface {p1, v0}, Lcom/termux/app/ux/UxBrowserPages$Host;->showPage(Landroid/view/View;)V

    .line 487
    return-void
.end method

.method private static tab(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    .line 541
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 542
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 543
    const/high16 p0, 0x41600000    # 14.0f

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 544
    const/16 p0, 0x11

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 545
    sget p0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 546
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 547
    return-object v0
.end method

.method private static titleBar(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 8

    .line 501
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 502
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 503
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 504
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v4

    invoke-virtual {v0, v3, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 505
    sget v3, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 507
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 508
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "drawable"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "ux_ic_back"

    invoke-virtual {v4, v7, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 509
    if-eqz v4, :cond_0

    .line 510
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 512
    :cond_0
    sget v4, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 513
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v6

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v2

    invoke-virtual {v3, v4, v5, v6, v2}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 514
    invoke-static {p0, v1}, Lcom/termux/app/ux/UxTokens;->pill(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 515
    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 516
    const-string v1, "\u8fd4\u56de"

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 517
    new-instance v1, Lcom/termux/app/ux/UxBrowserPages$22;

    invoke-direct {v1, p1}, Lcom/termux/app/ux/UxBrowserPages$22;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 524
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v1

    invoke-direct {p1, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 525
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 526
    invoke-virtual {v0, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 528
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 529
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 530
    const/high16 p2, 0x41880000    # 17.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 531
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 532
    sget p2, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 533
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {p2, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 535
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42580000    # 54.0f

    invoke-static {p0, p2}, Lcom/termux/app/ux/UxBrowserPages;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-direct {p1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 536
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 537
    return-object v0
.end method
