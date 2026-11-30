.class public final Lcom/termux/app/ux/UxFtpBrowser;
.super Ljava/lang/Object;
.source "UxFtpBrowser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxFtpBrowser$Row;,
        Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;,
        Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "UxFtpBrowser"


# instance fields
.field private final mActivity:Lcom/termux/app/ux/UxShellActivity;

.field private volatile mCancelled:Z

.field private mClient:Lcom/termux/app/ux/UxFtpClient;

.field private mConnectButton:Landroid/widget/TextView;

.field private final mHandler:Landroid/os/Handler;

.field private mLocalAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

.field private mLocalDir:Ljava/io/File;

.field private mLocalList:Landroid/widget/ListView;

.field private mLocalPath:Landroid/widget/TextView;

.field private final mLocalRows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxFtpBrowser$Row;",
            ">;"
        }
    .end annotation
.end field

.field private mLocalSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

.field private final mParent:Landroid/view/ViewGroup;

.field private mProgressLastBytes:J

.field private mProgressLastTime:J

.field private mProgressStart:J

.field private mRemoteAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

.field private mRemoteDir:Ljava/lang/String;

.field private mRemoteList:Landroid/widget/ListView;

.field private mRemotePath:Landroid/widget/TextView;

.field private final mRemoteRows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxFtpBrowser$Row;",
            ">;"
        }
    .end annotation
.end field

.field private mRemoteSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

.field private mRoot:Landroid/view/View;

.field private mSelectedColor:I

.field private mSubtitle:Landroid/widget/TextView;

.field private volatile mTransferring:Z

.field private mTransparent:I


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;Landroid/view/ViewGroup;Ljava/io/File;)V
    .locals 2
    .param p1, "activity"    # Lcom/termux/app/ux/UxShellActivity;
    .param p2, "parent"    # Landroid/view/ViewGroup;
    .param p3, "startDir"    # Ljava/io/File;

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalRows:Ljava/util/List;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteRows:Ljava/util/List;

    .line 91
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mTransparent:I

    .line 94
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    .line 95
    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mParent:Landroid/view/ViewGroup;

    .line 96
    if-nez p3, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v0, p3

    :goto_0
    iput-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalDir:Ljava/io/File;

    .line 97
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxFtpBrowser;)Lcom/termux/app/ux/UxShellActivity;
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxFtpBrowser;

    .line 52
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    return-object v0
.end method

.method static synthetic access$100(J)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # J

    .line 52
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->readableSize(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxFtpBrowser;)Lcom/termux/app/ux/UxFtpBrowser$Row;
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxFtpBrowser;

    .line 52
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    return-object v0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxFtpBrowser;)Lcom/termux/app/ux/UxFtpBrowser$Row;
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxFtpBrowser;

    .line 52
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    return-object v0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxFtpBrowser;)I
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxFtpBrowser;

    .line 52
    iget v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mSelectedColor:I

    return v0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxFtpBrowser;)I
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxFtpBrowser;

    .line 52
    iget v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mTransparent:I

    return v0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/UxFtpBrowser;
    .param p1, "x1"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 52
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->showLocalMenu(Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    return-void
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/UxFtpBrowser;
    .param p1, "x1"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 52
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->showRemoteMenu(Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/UxFtpBrowser;
    .param p1, "x1"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 52
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->onLocalClicked(Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/UxFtpBrowser;
    .param p1, "x1"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 52
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->onRemoteClicked(Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    return-void
.end method

.method private build()V
    .locals 5

    .line 154
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/termux/R$layout;->ux_ftp_browser:I

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mParent:Landroid/view/ViewGroup;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    .line 155
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mParent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 159
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v1, Lcom/termux/R$color;->ux_accent:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 160
    .local v0, "accent":I
    const v1, 0xffffff

    and-int/2addr v1, v0

    const/high16 v2, 0x33000000

    or-int/2addr v1, v2

    iput v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mSelectedColor:I

    .line 162
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    sget v2, Lcom/termux/R$id;->ux_ftp_subtitle:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mSubtitle:Landroid/widget/TextView;

    .line 163
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    sget v2, Lcom/termux/R$id;->ux_ftp_connect:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mConnectButton:Landroid/widget/TextView;

    .line 165
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    sget v2, Lcom/termux/R$id;->ux_ftp_close:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda2;-><init>(Lcom/termux/app/ux/UxFtpBrowser;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mConnectButton:Landroid/widget/TextView;

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda3;-><init>(Lcom/termux/app/ux/UxFtpBrowser;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    sget v2, Lcom/termux/R$id;->ux_local_list:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalList:Landroid/widget/ListView;

    .line 173
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    sget v2, Lcom/termux/R$id;->ux_local_path:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalPath:Landroid/widget/TextView;

    .line 174
    new-instance v1, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalRows:Ljava/util/List;

    const/4 v4, 0x1

    invoke-direct {v1, p0, v2, v4}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/util/List;Z)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    .line 175
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalList:Landroid/widget/ListView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 176
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    sget v2, Lcom/termux/R$id;->ux_local_up:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda4;-><init>(Lcom/termux/app/ux/UxFtpBrowser;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    sget v2, Lcom/termux/R$id;->ux_remote_list:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteList:Landroid/widget/ListView;

    .line 180
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    sget v2, Lcom/termux/R$id;->ux_remote_path:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemotePath:Landroid/widget/TextView;

    .line 181
    new-instance v1, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteRows:Ljava/util/List;

    invoke-direct {v1, p0, v2, v3}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/util/List;Z)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    .line 182
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteList:Landroid/widget/ListView;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 183
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    sget v2, Lcom/termux/R$id;->ux_remote_up:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda5;-><init>(Lcom/termux/app/ux/UxFtpBrowser;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 185
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    sget v2, Lcom/termux/R$id;->ux_ftp_upload:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda6;-><init>(Lcom/termux/app/ux/UxFtpBrowser;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 186
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    sget v2, Lcom/termux/R$id;->ux_ftp_download:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda7;-><init>(Lcom/termux/app/ux/UxFtpBrowser;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 187
    return-void
.end method

.method private buildProgressDialog(Ljava/lang/String;)Landroid/app/Dialog;
    .locals 8
    .param p1, "name"    # Ljava/lang/String;

    .line 736
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/termux/R$layout;->ux_ftp_progress:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 737
    .local v0, "content":Landroid/view/View;
    sget v1, Lcom/termux/R$id;->ux_ftp_progress_name:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 738
    .local v1, "nameView":Landroid/widget/TextView;
    sget v2, Lcom/termux/R$id;->ux_ftp_progress_detail:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 739
    .local v2, "detailView":Landroid/widget/TextView;
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 740
    sget v4, Lcom/termux/R$string;->ux_ftp_transferring:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(I)V

    .line 742
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/termux/app/ux/UxFtpBrowser;->mProgressStart:J

    .line 743
    iput-wide v4, p0, Lcom/termux/app/ux/UxFtpBrowser;->mProgressLastBytes:J

    .line 744
    iput-wide v4, p0, Lcom/termux/app/ux/UxFtpBrowser;->mProgressLastTime:J

    .line 746
    iget-object v4, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    .line 747
    .local v4, "client":Lcom/termux/app/ux/UxFtpClient;
    new-instance v5, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v6, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    .line 748
    invoke-virtual {v5, v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setView(Landroid/view/View;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v5

    sget v6, Lcom/termux/R$string;->ux_ftp_cancel_transfer:I

    new-instance v7, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda16;

    invoke-direct {v7, p0, v4}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda16;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpClient;)V

    .line 749
    invoke-virtual {v5, v6, v7}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v5

    .line 754
    invoke-virtual {v5, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setCancelable(Z)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v3

    .line 755
    invoke-virtual {v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v3

    .line 756
    .local v3, "dialog":Landroid/app/Dialog;
    new-instance v5, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0, v4}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda17;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpClient;)V

    invoke-virtual {v3, v5}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 762
    return-object v3
.end method

.method private static closeQuietly(Ljava/io/Closeable;)V
    .locals 1
    .param p0, "closeable"    # Ljava/io/Closeable;

    .line 834
    if-nez p0, :cond_0

    return-void

    .line 836
    :cond_0
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 839
    goto :goto_0

    .line 837
    :catch_0
    move-exception v0

    .line 840
    :goto_0
    return-void
.end method

.method private confirmDeleteRemote(Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 6
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 551
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/termux/R$string;->ux_ftp_remote_delete:I

    .line 552
    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(I)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_file_delete_confirm:I

    iget-object v3, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    .line 553
    invoke-virtual {v1, v2, v4}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_confirm:I

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda9;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    .line 554
    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_cancel:I

    .line 560
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 561
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 562
    return-void
.end method

.method private confirmDisconnect()V
    .locals 3

    .line 325
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/termux/R$string;->ux_ftp_disconnect:I

    .line 326
    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(I)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_ftp_disconnect_confirm:I

    .line 327
    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_confirm:I

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/ux/UxFtpBrowser;)V

    .line 328
    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_cancel:I

    .line 329
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 330
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 331
    return-void
.end method

.method private connect(Lcom/termux/app/ux/UxFtpProfile;)V
    .locals 2
    .param p1, "profile"    # Lcom/termux/app/ux/UxFtpProfile;

    .line 292
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mSubtitle:Landroid/widget/TextView;

    sget v1, Lcom/termux/R$string;->ux_ftp_connecting:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 293
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemotePath:Landroid/widget/TextView;

    sget v1, Lcom/termux/R$string;->ux_ftp_connecting:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 295
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda18;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpProfile;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 321
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 322
    return-void
.end method

.method private disconnect()V
    .locals 2

    .line 334
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 336
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpClient;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 339
    goto :goto_0

    .line 337
    :catch_0
    move-exception v0

    .line 340
    :goto_0
    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    .line 342
    :cond_0
    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    .line 343
    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 346
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 347
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->notifyDataSetChanged()V

    .line 348
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->updateConnectionUi()V

    .line 349
    return-void
.end method

.method private doDownload(Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Ljava/io/File;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 8
    .param p1, "client"    # Lcom/termux/app/ux/UxFtpClient;
    .param p2, "source"    # Ljava/lang/String;
    .param p3, "target"    # Ljava/io/File;
    .param p4, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 698
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mCancelled:Z

    .line 699
    iget-object v0, p4, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpBrowser;->buildProgressDialog(Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v7

    .line 701
    .local v7, "progress":Landroid/app/Dialog;
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move-object v3, p3

    move-object v6, p4

    .end local p1    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local p2    # "source":Ljava/lang/String;
    .end local p3    # "target":Ljava/io/File;
    .end local p4    # "row":Lcom/termux/app/ux/UxFtpBrowser$Row;
    .local v3, "target":Ljava/io/File;
    .local v4, "client":Lcom/termux/app/ux/UxFtpClient;
    .local v5, "source":Ljava/lang/String;
    .local v6, "row":Lcom/termux/app/ux/UxFtpBrowser$Row;
    invoke-direct/range {v1 .. v7}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/io/File;Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/app/Dialog;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 730
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 732
    invoke-virtual {v7}, Landroid/app/Dialog;->show()V

    .line 733
    return-void
.end method

.method private firstSavedProfile()Lcom/termux/app/ux/UxFtpProfile;
    .locals 2

    .line 287
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpProfile;->loadAll(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 288
    .local v0, "saved":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxFtpProfile;

    :goto_0
    return-object v1
.end method

.method private hide()V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 148
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 149
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->disconnect()V

    .line 150
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->refreshFilesPage()V

    .line 151
    return-void
.end method

.method private hideKeyboard(Landroid/view/View;)V
    .locals 3
    .param p1, "view"    # Landroid/view/View;

    .line 828
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    .line 829
    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 830
    .local v0, "manager":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 831
    :cond_0
    return-void
.end method

.method private static joinRemote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "dir"    # Ljava/lang/String;
    .param p1, "name"    # Ljava/lang/String;

    .line 814
    const-string v0, "/"

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 815
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 816
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 814
    :cond_2
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$loadLocal$13(Ljava/io/File;Ljava/io/File;)I
    .locals 4
    .param p0, "a"    # Ljava/io/File;
    .param p1, "b"    # Ljava/io/File;

    .line 376
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    .line 377
    .local v0, "aDir":Z
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    .line 378
    .local v1, "bDir":Z
    if-eq v0, v1, :cond_1

    if-eqz v0, :cond_0

    const/4 v2, -0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    :goto_0
    return v2

    .line 379
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    return v2
.end method

.method static synthetic lambda$loadRemote$17(Lcom/termux/app/ux/UxFtpBrowser$Row;Lcom/termux/app/ux/UxFtpBrowser$Row;)I
    .locals 2
    .param p0, "a"    # Lcom/termux/app/ux/UxFtpBrowser$Row;
    .param p1, "b"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 458
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    iget-boolean v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eq v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    .line 459
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    iget-object v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static synthetic lambda$promptConnect$6(Ljava/util/List;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p0, "saved"    # Ljava/util/List;
    .param p1, "hostInput"    # Landroid/widget/EditText;
    .param p2, "portInput"    # Landroid/widget/EditText;
    .param p3, "userInput"    # Landroid/widget/EditText;
    .param p4, "passwordInput"    # Landroid/widget/EditText;
    .param p5, "secureBox"    # Landroid/widget/CheckBox;
    .param p6, "trustBox"    # Landroid/widget/CheckBox;
    .param p7, "d"    # Landroid/content/DialogInterface;
    .param p8, "which"    # I

    .line 236
    invoke-interface {p0, p8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxFtpProfile;

    .line 237
    .local v0, "profile":Lcom/termux/app/ux/UxFtpProfile;
    iget-object v1, v0, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 238
    iget v1, v0, Lcom/termux/app/ux/UxFtpProfile;->port:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 239
    iget-object v1, v0, Lcom/termux/app/ux/UxFtpProfile;->user:Ljava/lang/String;

    invoke-virtual {p3, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 240
    iget-object v1, v0, Lcom/termux/app/ux/UxFtpProfile;->password:Ljava/lang/String;

    invoke-virtual {p4, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget-boolean v1, v0, Lcom/termux/app/ux/UxFtpProfile;->secure:Z

    invoke-virtual {p5, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 242
    iget-boolean v1, v0, Lcom/termux/app/ux/UxFtpProfile;->trustAll:Z

    invoke-virtual {p6, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 243
    return-void
.end method

.method private loadLocal()V
    .locals 3

    .line 367
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalDir:Ljava/io/File;

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalDir:Ljava/io/File;

    .line 368
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalPath:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->prettyPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 370
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalDir:Ljava/io/File;

    .line 371
    .local v0, "dir":Ljava/io/File;
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda21;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 388
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 389
    return-void
.end method

.method private loadRemote(Ljava/lang/String;)V
    .locals 3
    .param p1, "path"    # Ljava/lang/String;

    .line 448
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    if-nez v0, :cond_0

    return-void

    .line 449
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemotePath:Landroid/widget/TextView;

    if-nez p1, :cond_1

    const-string v1, "/"

    goto :goto_0

    :cond_1
    move-object v1, p1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 451
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    .line 452
    .local v0, "client":Lcom/termux/app/ux/UxFtpClient;
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, v0, p1}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda13;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 475
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 476
    return-void
.end method

.method private localUp()V
    .locals 3

    .line 356
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalDir:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 357
    .local v0, "parent":Ljava/io/File;
    :goto_0
    if-nez v0, :cond_1

    .line 358
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u7ecf\u5230\u6839\u76ee\u5f55"

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 359
    return-void

    .line 361
    :cond_1
    iput-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalDir:Ljava/io/File;

    .line 362
    iput-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 363
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->loadLocal()V

    .line 364
    return-void
.end method

.method private onLocalClicked(Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 6
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 392
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v0, :cond_0

    .line 393
    iget-object v0, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->local:Ljava/io/File;

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalDir:Ljava/io/File;

    .line 394
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 395
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->loadLocal()V

    .line 396
    return-void

    .line 399
    :cond_0
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 400
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->notifyDataSetChanged()V

    .line 401
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_ftp_local_selected:I

    iget-object v3, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-virtual {v1, v2, v4}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 402
    return-void
.end method

.method private onRemoteClicked(Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 6
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 479
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    if-nez v0, :cond_0

    .line 480
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->promptConnect()V

    .line 481
    return-void

    .line 483
    :cond_0
    iget-boolean v0, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v0, :cond_1

    .line 484
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 485
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    iget-object v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFtpBrowser;->joinRemote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpBrowser;->loadRemote(Ljava/lang/String;)V

    .line 486
    return-void

    .line 488
    :cond_1
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 489
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->notifyDataSetChanged()V

    .line 490
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_ftp_remote_selected:I

    iget-object v3, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-virtual {v1, v2, v4}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 491
    return-void
.end method

.method private promptConnect()V
    .locals 15

    .line 205
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->firstSavedProfile()Lcom/termux/app/ux/UxFtpProfile;

    move-result-object v10

    .line 206
    .local v10, "last":Lcom/termux/app/ux/UxFtpProfile;
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v2, Lcom/termux/R$layout;->ux_ftp_login:I

    const/4 v9, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v9, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v11

    .line 207
    .local v11, "form":Landroid/view/View;
    sget v0, Lcom/termux/R$id;->ux_ftp_host:I

    invoke-virtual {v11, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/widget/EditText;

    .line 208
    .local v2, "hostInput":Landroid/widget/EditText;
    sget v0, Lcom/termux/R$id;->ux_ftp_port:I

    invoke-virtual {v11, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/EditText;

    .line 209
    .local v4, "portInput":Landroid/widget/EditText;
    sget v0, Lcom/termux/R$id;->ux_ftp_user:I

    invoke-virtual {v11, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/EditText;

    .line 210
    .local v5, "userInput":Landroid/widget/EditText;
    sget v0, Lcom/termux/R$id;->ux_ftp_password:I

    invoke-virtual {v11, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/EditText;

    .line 211
    .local v6, "passwordInput":Landroid/widget/EditText;
    sget v0, Lcom/termux/R$id;->ux_ftp_secure:I

    invoke-virtual {v11, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/CheckBox;

    .line 212
    .local v7, "secureBox":Landroid/widget/CheckBox;
    sget v0, Lcom/termux/R$id;->ux_ftp_trust:I

    invoke-virtual {v11, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/CheckBox;

    .line 213
    .local v8, "trustBox":Landroid/widget/CheckBox;
    sget v0, Lcom/termux/R$id;->ux_ftp_saved:I

    invoke-virtual {v11, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/widget/TextView;

    .line 215
    .local v12, "savedView":Landroid/widget/TextView;
    if-eqz v10, :cond_0

    .line 216
    iget-object v0, v10, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 217
    iget v0, v10, Lcom/termux/app/ux/UxFtpProfile;->port:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 218
    iget-object v0, v10, Lcom/termux/app/ux/UxFtpProfile;->user:Ljava/lang/String;

    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 219
    iget-object v0, v10, Lcom/termux/app/ux/UxFtpProfile;->password:Ljava/lang/String;

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 220
    iget-boolean v0, v10, Lcom/termux/app/ux/UxFtpProfile;->secure:Z

    invoke-virtual {v7, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 221
    iget-boolean v0, v10, Lcom/termux/app/ux/UxFtpProfile;->trustAll:Z

    invoke-virtual {v8, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_0

    .line 223
    :cond_0
    const-string v0, "21"

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 227
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpProfile;->loadAll(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 228
    .local v0, "saved":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v13

    const/4 v14, 0x1

    if-le v13, v14, :cond_1

    .line 229
    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 230
    move-object v3, v2

    move-object v2, v0

    .end local v0    # "saved":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    .local v2, "saved":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    .local v3, "hostInput":Landroid/widget/EditText;
    new-instance v0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda29;

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda29;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/util/List;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V

    move-object v13, v2

    .end local v2    # "saved":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    .local v13, "saved":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 228
    .end local v3    # "hostInput":Landroid/widget/EditText;
    .end local v13    # "saved":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    .restart local v0    # "saved":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    .local v2, "hostInput":Landroid/widget/EditText;
    :cond_1
    move-object v13, v0

    move-object v3, v2

    .line 248
    .end local v0    # "saved":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    .end local v2    # "hostInput":Landroid/widget/EditText;
    .restart local v3    # "hostInput":Landroid/widget/EditText;
    .restart local v13    # "saved":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpProfile;>;"
    :goto_1
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    sget v2, Lcom/termux/R$string;->ux_ftp_login_title:I

    .line 249
    invoke-virtual {v0, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(I)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 250
    invoke-virtual {v0, v11}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setView(Landroid/view/View;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v2, Lcom/termux/R$string;->ux_ftp_connect:I

    .line 251
    invoke-virtual {v0, v2, v9}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v2, Lcom/termux/R$string;->ux_cancel:I

    .line 252
    invoke-virtual {v0, v2, v9}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 253
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v9

    .line 254
    .local v9, "dialog":Landroid/app/Dialog;
    invoke-virtual {v9}, Landroid/app/Dialog;->show()V

    .line 257
    move-object v0, v9

    check-cast v0, Landroidx/appcompat/app/AlertDialog;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v14

    new-instance v0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;

    move-object v1, p0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v11

    .end local v11    # "form":Landroid/view/View;
    .restart local v2    # "hostInput":Landroid/widget/EditText;
    .local v3, "portInput":Landroid/widget/EditText;
    .local v4, "userInput":Landroid/widget/EditText;
    .local v5, "passwordInput":Landroid/widget/EditText;
    .local v6, "secureBox":Landroid/widget/CheckBox;
    .local v7, "trustBox":Landroid/widget/CheckBox;
    .local v8, "form":Landroid/view/View;
    invoke-direct/range {v0 .. v9}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/view/View;Landroid/app/Dialog;)V

    move-object v1, v0

    move-object v0, v7

    move-object v7, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    .end local v2    # "hostInput":Landroid/widget/EditText;
    .local v0, "trustBox":Landroid/widget/CheckBox;
    .local v3, "hostInput":Landroid/widget/EditText;
    .local v4, "portInput":Landroid/widget/EditText;
    .local v5, "userInput":Landroid/widget/EditText;
    .local v6, "passwordInput":Landroid/widget/EditText;
    .local v7, "secureBox":Landroid/widget/CheckBox;
    invoke-virtual {v14, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 284
    return-void
.end method

.method private promptMkdirRemote()V
    .locals 4

    .line 565
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 566
    .local v0, "input":Landroid/widget/EditText;
    sget v1, Lcom/termux/R$string;->ux_file_new_hint:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(I)V

    .line 567
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 569
    new-instance v1, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    sget v2, Lcom/termux/R$string;->ux_ftp_remote_new_dir:I

    .line 570
    invoke-virtual {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(I)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    .line 571
    invoke-virtual {v1, v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setView(Landroid/view/View;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    sget v2, Lcom/termux/R$string;->ux_confirm:I

    new-instance v3, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda23;

    invoke-direct {v3, p0, v0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda23;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/widget/EditText;)V

    .line 572
    invoke-virtual {v1, v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    sget v2, Lcom/termux/R$string;->ux_cancel:I

    .line 577
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    .line 578
    invoke-virtual {v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 579
    return-void
.end method

.method private promptRenameRemote(Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 4
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 533
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 534
    .local v0, "input":Landroid/widget/EditText;
    iget-object v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 535
    iget-object v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 537
    new-instance v1, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    sget v2, Lcom/termux/R$string;->ux_ftp_remote_rename:I

    .line 538
    invoke-virtual {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(I)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    .line 539
    invoke-virtual {v1, v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setView(Landroid/view/View;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    sget v2, Lcom/termux/R$string;->ux_confirm:I

    new-instance v3, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda34;

    invoke-direct {v3, p0, v0, p1}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda34;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/widget/EditText;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    .line 540
    invoke-virtual {v1, v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    sget v2, Lcom/termux/R$string;->ux_cancel:I

    .line 546
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    .line 547
    invoke-virtual {v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 548
    return-void
.end method

.method private static readableSize(J)Ljava/lang/String;
    .locals 6
    .param p0, "bytes"    # J

    .line 820
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " B"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 821
    :cond_0
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0.#"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    .line 822
    .local v0, "format":Ljava/text/DecimalFormat;
    const-wide/32 v1, 0x100000

    cmp-long v3, p0, v1

    if-gez v3, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    long-to-double v2, p0

    const-wide/high16 v4, 0x4090000000000000L    # 1024.0

    div-double/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " KB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 823
    :cond_1
    const-wide/32 v1, 0x40000000

    cmp-long v3, p0, v1

    if-gez v3, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    long-to-double v2, p0

    const-wide/high16 v4, 0x4130000000000000L    # 1048576.0

    div-double/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " MB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 824
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    long-to-double v2, p0

    const-wide/high16 v4, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " GB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private remoteUp()V
    .locals 3

    .line 436
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_1

    .line 437
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 438
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u5df2\u7ecf\u5230\u6839\u76ee\u5f55"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 439
    return-void

    .line 441
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    const/16 v2, 0x2f

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 442
    .local v0, "slash":I
    if-gtz v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 443
    .local v1, "parent":Ljava/lang/String;
    :goto_0
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 444
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFtpBrowser;->loadRemote(Ljava/lang/String;)V

    .line 445
    return-void

    .line 436
    .end local v0    # "slash":I
    .end local v1    # "parent":Ljava/lang/String;
    :cond_3
    :goto_1
    return-void
.end method

.method private runRemoteCommand(Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;)V
    .locals 3
    .param p1, "action"    # Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;

    .line 587
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    if-nez v0, :cond_0

    return-void

    .line 588
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    .line 589
    .local v0, "client":Lcom/termux/app/ux/UxFtpClient;
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda35;

    invoke-direct {v2, p0, p1, v0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda35;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;Lcom/termux/app/ux/UxFtpClient;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 598
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 599
    return-void
.end method

.method private showLocalMenu(Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 4
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 405
    if-nez p1, :cond_0

    return-void

    .line 406
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 407
    .local v0, "items":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-boolean v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_file_open:I

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 408
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_ftp_upload:I

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 409
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_file_copy_path:I

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 411
    new-instance v1, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    iget-object v2, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    .line 412
    invoke-virtual {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    .line 413
    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v3, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda20;

    invoke-direct {v3, p0, p1}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda20;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    invoke-virtual {v1, v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    .line 428
    invoke-virtual {v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 429
    return-void
.end method

.method private showRemoteMenu(Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 4
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 494
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    if-nez v0, :cond_0

    .line 495
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->promptConnect()V

    .line 496
    return-void

    .line 498
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 499
    .local v0, "items":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-boolean v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_file_open:I

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 500
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_ftp_download:I

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 501
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_ftp_remote_rename:I

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 502
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_ftp_remote_delete:I

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 503
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_ftp_remote_new_dir:I

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 505
    new-instance v1, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    iget-object v2, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    .line 506
    invoke-virtual {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    .line 507
    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v3, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda19;

    invoke-direct {v3, p0, p1}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda19;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    invoke-virtual {v1, v2, v3}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    .line 529
    invoke-virtual {v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 530
    return-void
.end method

.method private startDownload()V
    .locals 8

    .line 667
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    if-nez v0, :cond_0

    .line 668
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->promptConnect()V

    .line 669
    return-void

    .line 671
    :cond_0
    iget-object v6, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 672
    .local v6, "row":Lcom/termux/app/ux/UxFtpBrowser$Row;
    if-nez v6, :cond_1

    .line 673
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v1, Lcom/termux/R$string;->ux_ftp_select_remote:I

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(I)V

    .line 674
    return-void

    .line 676
    :cond_1
    iget-boolean v0, v6, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v0, :cond_2

    .line 677
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v1, Lcom/termux/R$string;->ux_ftp_dir_not_supported:I

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(I)V

    .line 678
    return-void

    .line 681
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    iget-object v1, v6, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFtpBrowser;->joinRemote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 682
    .local v4, "source":Ljava/lang/String;
    new-instance v5, Ljava/io/File;

    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalDir:Ljava/io/File;

    iget-object v1, v6, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-direct {v5, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 683
    .local v5, "target":Ljava/io/File;
    iget-object v3, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    .line 685
    .local v3, "client":Lcom/termux/app/ux/UxFtpClient;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 686
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    iget-object v1, v6, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    .line 687
    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 688
    const-string v1, "\u672c\u5730\u5df2\u5b58\u5728\u540c\u540d\u6587\u4ef6\uff0c\u8981\u8986\u76d6\u5417\uff1f"

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v7, Lcom/termux/R$string;->ux_confirm:I

    new-instance v1, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Ljava/io/File;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    .line 689
    invoke-virtual {v0, v7, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_cancel:I

    .line 690
    const/4 v7, 0x0

    invoke-virtual {v0, v1, v7}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 691
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 692
    return-void

    .line 694
    :cond_3
    move-object v2, p0

    invoke-direct {p0, v3, v4, v5, v6}, Lcom/termux/app/ux/UxFtpBrowser;->doDownload(Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Ljava/io/File;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    .line 695
    return-void
.end method

.method private startUpload()V
    .locals 8

    .line 606
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    if-nez v0, :cond_0

    .line 607
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->promptConnect()V

    .line 608
    return-void

    .line 610
    :cond_0
    iget-object v7, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 611
    .local v7, "row":Lcom/termux/app/ux/UxFtpBrowser$Row;
    if-nez v7, :cond_1

    .line 612
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v1, Lcom/termux/R$string;->ux_ftp_select_local:I

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(I)V

    .line 613
    return-void

    .line 615
    :cond_1
    iget-boolean v0, v7, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v0, :cond_2

    .line 616
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v1, Lcom/termux/R$string;->ux_ftp_dir_not_supported:I

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(I)V

    .line 617
    return-void

    .line 620
    :cond_2
    iget-object v3, v7, Lcom/termux/app/ux/UxFtpBrowser$Row;->local:Ljava/io/File;

    .line 621
    .local v3, "source":Ljava/io/File;
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    iget-object v1, v7, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFtpBrowser;->joinRemote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 622
    .local v5, "target":Ljava/lang/String;
    iget-object v4, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    .line 624
    .local v4, "client":Lcom/termux/app/ux/UxFtpClient;
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mCancelled:Z

    .line 625
    iget-object v0, v7, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpBrowser;->buildProgressDialog(Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v6

    .line 627
    .local v6, "progress":Landroid/app/Dialog;
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda0;

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/io/File;Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Landroid/app/Dialog;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 661
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 663
    invoke-virtual {v6}, Landroid/app/Dialog;->show()V

    .line 664
    return-void
.end method

.method private updateConnectionUi()V
    .locals 7

    .line 190
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 191
    .local v0, "connected":Z
    :goto_0
    iget-object v3, p0, Lcom/termux/app/ux/UxFtpBrowser;->mConnectButton:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    sget v4, Lcom/termux/R$string;->ux_ftp_disconnect:I

    goto :goto_1

    :cond_1
    sget v4, Lcom/termux/R$string;->ux_ftp_connect:I

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    .line 192
    if-eqz v0, :cond_3

    .line 193
    iget-object v3, p0, Lcom/termux/app/ux/UxFtpBrowser;->mSubtitle:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v5, Lcom/termux/R$string;->ux_ftp_connected:I

    iget-object v6, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    if-nez v6, :cond_2

    const-string v6, ""

    goto :goto_2

    :cond_2
    iget-object v6, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    :goto_2
    new-array v1, v1, [Ljava/lang/Object;

    aput-object v6, v1, v2

    invoke-virtual {v4, v5, v1}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 195
    :cond_3
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mSubtitle:Landroid/widget/TextView;

    sget v2, Lcom/termux/R$string;->ux_ftp_not_connected:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 196
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemotePath:Landroid/widget/TextView;

    sget v2, Lcom/termux/R$string;->ux_ftp_remote:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 198
    :goto_3
    return-void
.end method

.method private updateProgress(Landroid/app/Dialog;JJ)V
    .locals 22
    .param p1, "dialog"    # Landroid/app/Dialog;
    .param p2, "done"    # J
    .param p4, "total"    # J

    .line 766
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_3

    .line 767
    :cond_0
    sget v4, Lcom/termux/R$id;->ux_ftp_progress_detail:I

    invoke-virtual {v1, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 768
    .local v4, "content":Landroid/view/View;
    sget v5, Lcom/termux/R$id;->ux_ftp_progress_bar:I

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 770
    .local v5, "bar":Landroid/view/View;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 771
    .local v6, "now":J
    iget-wide v8, v0, Lcom/termux/app/ux/UxFtpBrowser;->mProgressLastTime:J

    const-wide/16 v10, 0x0

    cmp-long v12, v8, v10

    if-nez v12, :cond_1

    .line 772
    iput-wide v6, v0, Lcom/termux/app/ux/UxFtpBrowser;->mProgressLastTime:J

    .line 773
    iput-wide v2, v0, Lcom/termux/app/ux/UxFtpBrowser;->mProgressLastBytes:J

    .line 774
    iput-wide v6, v0, Lcom/termux/app/ux/UxFtpBrowser;->mProgressStart:J

    .line 776
    :cond_1
    const-string v8, ""

    .line 777
    .local v8, "speed":Ljava/lang/String;
    iget-wide v12, v0, Lcom/termux/app/ux/UxFtpBrowser;->mProgressLastTime:J

    sub-long v12, v6, v12

    .line 778
    .local v12, "elapsed":J
    const-wide/16 v14, 0x1f4

    cmp-long v9, v12, v14

    if-ltz v9, :cond_2

    .line 779
    iget-wide v14, v0, Lcom/termux/app/ux/UxFtpBrowser;->mProgressLastBytes:J

    sub-long v14, v2, v14

    .line 780
    .local v14, "bytes":J
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v16, v10

    const-string v10, " \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-wide/16 v10, 0x3e8

    mul-long v10, v10, v14

    div-long/2addr v10, v12

    invoke-static {v10, v11}, Lcom/termux/app/ux/UxFtpBrowser;->readableSize(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/s"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 781
    iput-wide v6, v0, Lcom/termux/app/ux/UxFtpBrowser;->mProgressLastTime:J

    .line 782
    iput-wide v2, v0, Lcom/termux/app/ux/UxFtpBrowser;->mProgressLastBytes:J

    goto :goto_0

    .line 778
    .end local v14    # "bytes":J
    :cond_2
    move-wide/from16 v16, v10

    .line 785
    :goto_0
    instance-of v9, v5, Landroid/widget/ProgressBar;

    const/4 v10, 0x0

    const-wide/16 v14, 0x64

    if-eqz v9, :cond_4

    .line 786
    move-object v9, v5

    check-cast v9, Landroid/widget/ProgressBar;

    .line 787
    .local v9, "progressBar":Landroid/widget/ProgressBar;
    cmp-long v18, p4, v16

    if-lez v18, :cond_3

    .line 788
    invoke-virtual {v9, v10}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 789
    mul-long v18, v2, v14

    const/16 v20, 0x0

    div-long v10, v18, p4

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v11, v10

    invoke-virtual {v9, v11}, Landroid/widget/ProgressBar;->setProgress(I)V

    goto :goto_1

    .line 792
    :cond_3
    const/16 v20, 0x0

    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    goto :goto_1

    .line 785
    .end local v9    # "progressBar":Landroid/widget/ProgressBar;
    :cond_4
    const/16 v20, 0x0

    .line 796
    :goto_1
    instance-of v9, v4, Landroid/widget/TextView;

    if-nez v9, :cond_5

    return-void

    .line 798
    :cond_5
    cmp-long v9, p4, v16

    if-lez v9, :cond_6

    .line 799
    mul-long v9, v2, v14

    div-long v9, v9, p4

    invoke-static {v14, v15, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v10, v9

    .line 800
    .local v10, "percent":I
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    .line 801
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxFtpBrowser;->readableSize(J)Ljava/lang/String;

    move-result-object v14

    invoke-static/range {p4 .. p5}, Lcom/termux/app/ux/UxFtpBrowser;->readableSize(J)Ljava/lang/String;

    move-result-object v15

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v11, v0, v20

    const/16 v21, 0x1

    aput-object v14, v0, v21

    const/4 v11, 0x2

    aput-object v15, v0, v11

    const/4 v11, 0x3

    aput-object v8, v0, v11

    .line 800
    const-string v11, "%d%% \u00b7 %s / %s%s"

    invoke-static {v9, v11, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 802
    .end local v10    # "percent":I
    .local v0, "text":Ljava/lang/String;
    goto :goto_2

    .line 803
    .end local v0    # "text":Ljava/lang/String;
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxFtpBrowser;->readableSize(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 805
    .restart local v0    # "text":Ljava/lang/String;
    :goto_2
    move-object v9, v4

    check-cast v9, Landroid/widget/TextView;

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 806
    return-void

    .line 766
    .end local v0    # "text":Ljava/lang/String;
    .end local v4    # "content":Landroid/view/View;
    .end local v5    # "bar":Landroid/view/View;
    .end local v6    # "now":J
    .end local v8    # "speed":Ljava/lang/String;
    .end local v12    # "elapsed":J
    :cond_7
    :goto_3
    return-void
.end method


# virtual methods
.method public attemptClose()V
    .locals 2

    .line 139
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mTransferring:Z

    if-eqz v0, :cond_0

    .line 140
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v1, Lcom/termux/R$string;->ux_ftp_transferring:I

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(I)V

    .line 141
    return-void

    .line 143
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->hide()V

    .line 144
    return-void
.end method

.method public hideViewOnly()V
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 136
    :cond_0
    return-void
.end method

.method public isOpen()Z
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$build$0$com-termux-app-ux-UxFtpBrowser(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 165
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFtpBrowser;->attemptClose()V

    return-void
.end method

.method synthetic lambda$build$1$com-termux-app-ux-UxFtpBrowser(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 167
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->promptConnect()V

    goto :goto_0

    .line 168
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->confirmDisconnect()V

    .line 169
    :goto_0
    return-void
.end method

.method synthetic lambda$build$2$com-termux-app-ux-UxFtpBrowser(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 176
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->localUp()V

    return-void
.end method

.method synthetic lambda$build$3$com-termux-app-ux-UxFtpBrowser(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 183
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->remoteUp()V

    return-void
.end method

.method synthetic lambda$build$4$com-termux-app-ux-UxFtpBrowser(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 185
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->startUpload()V

    return-void
.end method

.method synthetic lambda$build$5$com-termux-app-ux-UxFtpBrowser(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 186
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->startDownload()V

    return-void
.end method

.method synthetic lambda$buildProgressDialog$42$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpClient;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "client"    # Lcom/termux/app/ux/UxFtpClient;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 750
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mCancelled:Z

    .line 752
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/termux/app/ux/UxFtpClient;->abort()V

    .line 753
    :cond_0
    return-void
.end method

.method synthetic lambda$buildProgressDialog$43$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpClient;Landroid/content/DialogInterface;)V
    .locals 1
    .param p1, "client"    # Lcom/termux/app/ux/UxFtpClient;
    .param p2, "d"    # Landroid/content/DialogInterface;

    .line 757
    iget-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mTransferring:Z

    if-eqz v0, :cond_0

    .line 758
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mCancelled:Z

    .line 759
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/termux/app/ux/UxFtpClient;->abort()V

    .line 761
    :cond_0
    return-void
.end method

.method synthetic lambda$confirmDeleteRemote$24$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpBrowser$Row;Lcom/termux/app/ux/UxFtpClient;)V
    .locals 2
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;
    .param p2, "client"    # Lcom/termux/app/ux/UxFtpClient;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 556
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    iget-object v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFtpBrowser;->joinRemote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 557
    .local v0, "path":Ljava/lang/String;
    iget-boolean v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v1, :cond_0

    invoke-virtual {p2, v0}, Lcom/termux/app/ux/UxFtpClient;->deleteDirectory(Ljava/lang/String;)V

    goto :goto_0

    .line 558
    :cond_0
    invoke-virtual {p2, v0}, Lcom/termux/app/ux/UxFtpClient;->deleteFile(Ljava/lang/String;)V

    .line 559
    :goto_0
    return-void
.end method

.method synthetic lambda$confirmDeleteRemote$25$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 555
    new-instance v0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0, p1}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda28;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpBrowser;->runRemoteCommand(Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;)V

    return-void
.end method

.method synthetic lambda$confirmDisconnect$12$com-termux-app-ux-UxFtpBrowser(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 328
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->disconnect()V

    return-void
.end method

.method synthetic lambda$connect$10$com-termux-app-ux-UxFtpBrowser(Ljava/lang/Exception;)V
    .locals 6
    .param p1, "e"    # Ljava/lang/Exception;

    .line 316
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->updateConnectionUi()V

    .line 317
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_ftp_login_failed:I

    .line 318
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    :goto_0
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    .line 317
    invoke-virtual {v1, v2, v4}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 319
    return-void
.end method

.method synthetic lambda$connect$11$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpProfile;)V
    .locals 6
    .param p1, "profile"    # Lcom/termux/app/ux/UxFtpProfile;

    .line 297
    :try_start_0
    iget-object v0, p1, Lcom/termux/app/ux/UxFtpProfile;->host:Ljava/lang/String;

    iget v1, p1, Lcom/termux/app/ux/UxFtpProfile;->port:I

    iget-object v2, p1, Lcom/termux/app/ux/UxFtpProfile;->user:Ljava/lang/String;

    iget-object v3, p1, Lcom/termux/app/ux/UxFtpProfile;->password:Ljava/lang/String;

    iget-boolean v4, p1, Lcom/termux/app/ux/UxFtpProfile;->secure:Z

    iget-boolean v5, p1, Lcom/termux/app/ux/UxFtpProfile;->trustAll:Z

    invoke-static/range {v0 .. v5}, Lcom/termux/app/ux/UxFtpClient;->open(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZ)Lcom/termux/app/ux/UxFtpClient;

    move-result-object v0

    .line 299
    .local v0, "client":Lcom/termux/app/ux/UxFtpClient;
    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpClient;->pwd()Ljava/lang/String;

    move-result-object v1

    .line 300
    .local v1, "cwd":Ljava/lang/String;
    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2, p1}, Lcom/termux/app/ux/UxFtpProfile;->remember(Landroid/content/Context;Lcom/termux/app/ux/UxFtpProfile;)V

    .line 302
    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda22;

    invoke-direct {v3, p0, v0, v1}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda22;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 320
    nop

    .end local v0    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local v1    # "cwd":Ljava/lang/String;
    goto :goto_0

    .line 313
    :catch_0
    move-exception v0

    .line 314
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FTP connect failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UxFtpBrowser"

    invoke-static {v2, v1}, Lcom/termux/shared/logger/Logger;->logError(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda33;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 321
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$connect$9$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;)V
    .locals 1
    .param p1, "client"    # Lcom/termux/app/ux/UxFtpClient;
    .param p2, "cwd"    # Ljava/lang/String;

    .line 303
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/termux/app/ux/UxFtpClient;->close()V

    return-void

    .line 304
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->disconnect()V

    .line 305
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    .line 306
    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    .line 307
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->updateConnectionUi()V

    .line 310
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->loadLocal()V

    .line 311
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxFtpBrowser;->loadRemote(Ljava/lang/String;)V

    .line 312
    return-void
.end method

.method synthetic lambda$doDownload$37$com-termux-app-ux-UxFtpBrowser(Landroid/app/Dialog;JJ)V
    .locals 0
    .param p1, "progress"    # Landroid/app/Dialog;
    .param p2, "done"    # J
    .param p4, "total"    # J

    .line 707
    invoke-direct/range {p0 .. p5}, Lcom/termux/app/ux/UxFtpBrowser;->updateProgress(Landroid/app/Dialog;JJ)V

    return-void
.end method

.method synthetic lambda$doDownload$38$com-termux-app-ux-UxFtpBrowser(Landroid/app/Dialog;JJ)V
    .locals 8
    .param p1, "progress"    # Landroid/app/Dialog;
    .param p2, "done"    # J
    .param p4, "total"    # J

    .line 707
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda31;

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .end local p1    # "progress":Landroid/app/Dialog;
    .end local p2    # "done":J
    .end local p4    # "total":J
    .local v3, "progress":Landroid/app/Dialog;
    .local v4, "done":J
    .local v6, "total":J
    invoke-direct/range {v1 .. v7}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda31;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/app/Dialog;JJ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$doDownload$39$com-termux-app-ux-UxFtpBrowser(Landroid/app/Dialog;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 6
    .param p1, "progress"    # Landroid/app/Dialog;
    .param p2, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 709
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 710
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mTransferring:Z

    .line 711
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v3, Lcom/termux/R$string;->ux_ftp_download_done:I

    iget-object v4, p2, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v0

    invoke-virtual {v2, v3, v5}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 712
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->loadLocal()V

    .line 713
    return-void
.end method

.method synthetic lambda$doDownload$40$com-termux-app-ux-UxFtpBrowser(Landroid/app/Dialog;ZLjava/lang/Exception;)V
    .locals 6
    .param p1, "progress"    # Landroid/app/Dialog;
    .param p2, "cancelled"    # Z
    .param p3, "e"    # Ljava/lang/Exception;

    .line 721
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 722
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mTransferring:Z

    .line 723
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    .line 724
    if-eqz p2, :cond_0

    sget v3, Lcom/termux/R$string;->ux_ftp_cancelled:I

    goto :goto_0

    :cond_0
    sget v3, Lcom/termux/R$string;->ux_ftp_transfer_failed:I

    .line 725
    :goto_0
    invoke-virtual {p3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    invoke-virtual {p3}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    invoke-virtual {p3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    :goto_1
    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v0

    .line 723
    invoke-virtual {v2, v3, v5}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 726
    return-void
.end method

.method synthetic lambda$doDownload$41$com-termux-app-ux-UxFtpBrowser(Ljava/io/File;Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/app/Dialog;)V
    .locals 8
    .param p1, "target"    # Ljava/io/File;
    .param p2, "client"    # Lcom/termux/app/ux/UxFtpClient;
    .param p3, "source"    # Ljava/lang/String;
    .param p4, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;
    .param p5, "progress"    # Landroid/app/Dialog;

    .line 702
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mTransferring:Z

    .line 703
    const/4 v1, 0x0

    .line 705
    .local v1, "out":Ljava/io/OutputStream;
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object v4, v0

    .line 706
    .end local v1    # "out":Ljava/io/OutputStream;
    .local v4, "out":Ljava/io/OutputStream;
    :try_start_1
    iget-wide v5, p4, Lcom/termux/app/ux/UxFtpBrowser$Row;->size:J

    new-instance v7, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda24;

    invoke-direct {v7, p0, p5}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda24;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/app/Dialog;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v2, p2

    move-object v3, p3

    .end local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local p3    # "source":Ljava/lang/String;
    .local v2, "client":Lcom/termux/app/ux/UxFtpClient;
    .local v3, "source":Ljava/lang/String;
    :try_start_2
    invoke-virtual/range {v2 .. v7}, Lcom/termux/app/ux/UxFtpClient;->download(Ljava/lang/String;Ljava/io/OutputStream;JLcom/termux/app/ux/UxFtpClient$ProgressListener;)V

    .line 708
    iget-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance p3, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda25;

    invoke-direct {p3, p0, p5, p4}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda25;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/app/Dialog;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 728
    invoke-static {v4}, Lcom/termux/app/ux/UxFtpBrowser;->closeQuietly(Ljava/io/Closeable;)V

    .line 729
    goto/16 :goto_1

    .line 728
    :catchall_0
    move-exception v0

    move-object p2, v0

    move-object v1, v4

    goto/16 :goto_2

    .line 714
    :catch_0
    move-exception v0

    move-object p2, v0

    move-object v1, v4

    goto :goto_0

    .line 728
    .end local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local v3    # "source":Ljava/lang/String;
    .restart local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local p3    # "source":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v2, p2

    move-object v3, p3

    move-object p2, v0

    move-object v1, v4

    .end local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local p3    # "source":Ljava/lang/String;
    .restart local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local v3    # "source":Ljava/lang/String;
    goto :goto_2

    .line 714
    .end local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local v3    # "source":Ljava/lang/String;
    .restart local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local p3    # "source":Ljava/lang/String;
    :catch_1
    move-exception v0

    move-object v2, p2

    move-object v3, p3

    move-object p2, v0

    move-object v1, v4

    .end local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local p3    # "source":Ljava/lang/String;
    .restart local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local v3    # "source":Ljava/lang/String;
    goto :goto_0

    .line 728
    .end local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local v3    # "source":Ljava/lang/String;
    .end local v4    # "out":Ljava/io/OutputStream;
    .restart local v1    # "out":Ljava/io/OutputStream;
    .restart local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local p3    # "source":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v2, p2

    move-object v3, p3

    move-object p2, v0

    .end local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local p3    # "source":Ljava/lang/String;
    .restart local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local v3    # "source":Ljava/lang/String;
    goto :goto_2

    .line 714
    .end local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local v3    # "source":Ljava/lang/String;
    .restart local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local p3    # "source":Ljava/lang/String;
    :catch_2
    move-exception v0

    move-object v2, p2

    move-object v3, p3

    move-object p2, v0

    .line 715
    .end local p3    # "source":Ljava/lang/String;
    .restart local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local v3    # "source":Ljava/lang/String;
    .local p2, "e":Ljava/lang/Exception;
    :goto_0
    :try_start_3
    iget-boolean p3, p0, Lcom/termux/app/ux/UxFtpBrowser;->mCancelled:Z

    .line 716
    .local p3, "cancelled":Z
    const-string v0, "UxFtpBrowser"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Download failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/termux/shared/logger/Logger;->logError(Ljava/lang/String;Ljava/lang/String;)V

    .line 718
    invoke-static {v1}, Lcom/termux/app/ux/UxFtpBrowser;->closeQuietly(Ljava/io/Closeable;)V

    .line 719
    if-nez p3, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 720
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance v4, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda26;

    invoke-direct {v4, p0, p5, p3, p2}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda26;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/app/Dialog;ZLjava/lang/Exception;)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 728
    nop

    .end local p2    # "e":Ljava/lang/Exception;
    .end local p3    # "cancelled":Z
    invoke-static {v1}, Lcom/termux/app/ux/UxFtpBrowser;->closeQuietly(Ljava/io/Closeable;)V

    .line 729
    move-object v4, v1

    .line 730
    .end local v1    # "out":Ljava/io/OutputStream;
    .restart local v4    # "out":Ljava/io/OutputStream;
    :goto_1
    return-void

    .line 728
    .end local v4    # "out":Ljava/io/OutputStream;
    .restart local v1    # "out":Ljava/io/OutputStream;
    :catchall_3
    move-exception v0

    move-object p2, v0

    :goto_2
    invoke-static {v1}, Lcom/termux/app/ux/UxFtpBrowser;->closeQuietly(Ljava/io/Closeable;)V

    .line 729
    throw p2
.end method

.method synthetic lambda$loadLocal$14$com-termux-app-ux-UxFtpBrowser(Ljava/util/List;)V
    .locals 1
    .param p1, "rows"    # Ljava/util/List;

    .line 384
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 385
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalRows:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 386
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->notifyDataSetChanged()V

    .line 387
    return-void
.end method

.method synthetic lambda$loadLocal$15$com-termux-app-ux-UxFtpBrowser(Ljava/io/File;)V
    .locals 6
    .param p1, "dir"    # Ljava/io/File;

    .line 372
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 373
    .local v0, "rows":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpBrowser$Row;>;"
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 374
    .local v1, "files":[Ljava/io/File;
    if-eqz v1, :cond_0

    .line 375
    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda36;

    invoke-direct {v2}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda36;-><init>()V

    invoke-static {v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 381
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .local v4, "file":Ljava/io/File;
    invoke-static {v4}, Lcom/termux/app/ux/UxFtpBrowser$Row;->forLocal(Ljava/io/File;)Lcom/termux/app/ux/UxFtpBrowser$Row;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .end local v4    # "file":Ljava/io/File;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 383
    :cond_0
    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda37;

    invoke-direct {v3, p0, v0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda37;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/util/List;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 388
    return-void
.end method

.method synthetic lambda$loadRemote$18$com-termux-app-ux-UxFtpBrowser(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "rows"    # Ljava/util/List;

    .line 463
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    .line 464
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 465
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteRows:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 466
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->notifyDataSetChanged()V

    .line 467
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->updateConnectionUi()V

    .line 468
    return-void
.end method

.method synthetic lambda$loadRemote$19$com-termux-app-ux-UxFtpBrowser(Ljava/lang/Exception;)V
    .locals 6
    .param p1, "e"    # Ljava/lang/Exception;

    .line 471
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_ftp_login_failed:I

    .line 473
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    :goto_0
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    .line 471
    invoke-virtual {v1, v2, v4}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$loadRemote$20$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;)V
    .locals 5
    .param p1, "client"    # Lcom/termux/app/ux/UxFtpClient;
    .param p2, "path"    # Ljava/lang/String;

    .line 454
    :try_start_0
    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxFtpClient;->list(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 455
    .local v0, "entries":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpClient$Entry;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 456
    .local v1, "rows":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpBrowser$Row;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxFtpClient$Entry;

    .local v3, "entry":Lcom/termux/app/ux/UxFtpClient$Entry;
    invoke-static {v3}, Lcom/termux/app/ux/UxFtpBrowser$Row;->forRemote(Lcom/termux/app/ux/UxFtpClient$Entry;)Lcom/termux/app/ux/UxFtpBrowser$Row;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 457
    .end local v3    # "entry":Lcom/termux/app/ux/UxFtpClient$Entry;
    :cond_0
    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda38;

    invoke-direct {v2}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda38;-><init>()V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 462
    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda39;

    invoke-direct {v3, p0, p2, v1}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda39;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 474
    nop

    .end local v0    # "entries":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpClient$Entry;>;"
    .end local v1    # "rows":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/ux/UxFtpBrowser$Row;>;"
    goto :goto_1

    .line 469
    :catch_0
    move-exception v0

    .line 470
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FTP list failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UxFtpBrowser"

    invoke-static {v2, v1}, Lcom/termux/shared/logger/Logger;->logError(Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda40;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda40;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 475
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method synthetic lambda$promptConnect$7$com-termux-app-ux-UxFtpBrowser(Ljava/util/List;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/view/View;)V
    .locals 10
    .param p1, "saved"    # Ljava/util/List;
    .param p2, "hostInput"    # Landroid/widget/EditText;
    .param p3, "portInput"    # Landroid/widget/EditText;
    .param p4, "userInput"    # Landroid/widget/EditText;
    .param p5, "passwordInput"    # Landroid/widget/EditText;
    .param p6, "secureBox"    # Landroid/widget/CheckBox;
    .param p7, "trustBox"    # Landroid/widget/CheckBox;
    .param p8, "v"    # Landroid/view/View;

    .line 231
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 232
    .local v0, "names":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxFtpProfile;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxFtpProfile;->displayName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 233
    .end local v1    # "i":I
    :cond_0
    new-instance v1, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    sget v2, Lcom/termux/R$string;->ux_ftp_saved_servers:I

    .line 234
    invoke-virtual {v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(I)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda32;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    invoke-direct/range {v2 .. v9}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda32;-><init>(Ljava/util/List;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V

    .line 235
    invoke-virtual {v1, v0, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v1

    .line 244
    invoke-virtual {v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 245
    return-void
.end method

.method synthetic lambda$promptConnect$8$com-termux-app-ux-UxFtpBrowser(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/view/View;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 8
    .param p1, "hostInput"    # Landroid/widget/EditText;
    .param p2, "portInput"    # Landroid/widget/EditText;
    .param p3, "userInput"    # Landroid/widget/EditText;
    .param p4, "passwordInput"    # Landroid/widget/EditText;
    .param p5, "secureBox"    # Landroid/widget/CheckBox;
    .param p6, "trustBox"    # Landroid/widget/CheckBox;
    .param p7, "form"    # Landroid/view/View;
    .param p8, "dialog"    # Landroid/app/Dialog;
    .param p9, "v"    # Landroid/view/View;

    .line 258
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 259
    .local v2, "host":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 260
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v1, Lcom/termux/R$string;->ux_ftp_host_required:I

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(I)V

    .line 261
    return-void

    .line 265
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 269
    .local v3, "port":I
    nop

    .line 270
    const/4 v0, 0x1

    if-lt v3, v0, :cond_3

    const v0, 0xffff

    if-le v3, v0, :cond_1

    goto :goto_0

    .line 274
    :cond_1
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 275
    .local v0, "user":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, "anonymous"

    :cond_2
    move-object v4, v0

    .line 277
    .end local v0    # "user":Ljava/lang/String;
    .local v4, "user":Ljava/lang/String;
    new-instance v1, Lcom/termux/app/ux/UxFtpProfile;

    .line 278
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p5}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v6

    invoke-virtual {p6}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v7

    invoke-direct/range {v1 .. v7}, Lcom/termux/app/ux/UxFtpProfile;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZ)V

    .line 280
    .local v1, "profile":Lcom/termux/app/ux/UxFtpProfile;
    invoke-direct {p0, p7}, Lcom/termux/app/ux/UxFtpBrowser;->hideKeyboard(Landroid/view/View;)V

    .line 281
    invoke-virtual/range {p8 .. p8}, Landroid/app/Dialog;->dismiss()V

    .line 282
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFtpBrowser;->connect(Lcom/termux/app/ux/UxFtpProfile;)V

    .line 283
    return-void

    .line 271
    .end local v1    # "profile":Lcom/termux/app/ux/UxFtpProfile;
    .end local v4    # "user":Ljava/lang/String;
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v1, Lcom/termux/R$string;->ux_ftp_port_invalid:I

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(I)V

    .line 272
    return-void

    .line 266
    .end local v3    # "port":I
    :catch_0
    move-exception v0

    .line 267
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v3, Lcom/termux/R$string;->ux_ftp_port_invalid:I

    invoke-virtual {v1, v3}, Lcom/termux/app/ux/UxShellActivity;->toast(I)V

    .line 268
    return-void
.end method

.method synthetic lambda$promptMkdirRemote$26$com-termux-app-ux-UxFtpBrowser(Ljava/lang/String;Lcom/termux/app/ux/UxFtpClient;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "client"    # Lcom/termux/app/ux/UxFtpClient;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 575
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->joinRemote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/termux/app/ux/UxFtpClient;->mkdir(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$promptMkdirRemote$27$com-termux-app-ux-UxFtpBrowser(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "input"    # Landroid/widget/EditText;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 573
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 574
    .local v0, "name":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 575
    :cond_0
    new-instance v1, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, v0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda15;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFtpBrowser;->runRemoteCommand(Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;)V

    .line 576
    return-void
.end method

.method synthetic lambda$promptRenameRemote$22$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpBrowser$Row;Ljava/lang/String;Lcom/termux/app/ux/UxFtpClient;)V
    .locals 2
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "client"    # Lcom/termux/app/ux/UxFtpClient;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 543
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    iget-object v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    .line 544
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFtpBrowser;->joinRemote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    invoke-static {v1, p2}, Lcom/termux/app/ux/UxFtpBrowser;->joinRemote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 543
    invoke-virtual {p3, v0, v1}, Lcom/termux/app/ux/UxFtpClient;->rename(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$promptRenameRemote$23$com-termux-app-ux-UxFtpBrowser(Landroid/widget/EditText;Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "input"    # Landroid/widget/EditText;
    .param p2, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;
    .param p3, "d"    # Landroid/content/DialogInterface;
    .param p4, "w"    # I

    .line 541
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 542
    .local v0, "name":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p2, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 543
    :cond_0
    new-instance v1, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p2, v0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda8;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$Row;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxFtpBrowser;->runRemoteCommand(Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;)V

    .line 545
    return-void

    .line 542
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$runRemoteCommand$28$com-termux-app-ux-UxFtpBrowser()V
    .locals 1

    .line 592
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpBrowser;->loadRemote(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$runRemoteCommand$29$com-termux-app-ux-UxFtpBrowser(Ljava/lang/Exception;)V
    .locals 6
    .param p1, "e"    # Ljava/lang/Exception;

    .line 594
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_ftp_transfer_failed:I

    .line 596
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    :goto_0
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    .line 594
    invoke-virtual {v1, v2, v4}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$runRemoteCommand$30$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;Lcom/termux/app/ux/UxFtpClient;)V
    .locals 3
    .param p1, "action"    # Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;
    .param p2, "client"    # Lcom/termux/app/ux/UxFtpClient;

    .line 591
    :try_start_0
    invoke-interface {p1, p2}, Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;->run(Lcom/termux/app/ux/UxFtpClient;)V

    .line 592
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda10;-><init>(Lcom/termux/app/ux/UxFtpBrowser;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 597
    goto :goto_0

    .line 593
    :catch_0
    move-exception v0

    .line 594
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda12;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 598
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$showLocalMenu$16$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "which"    # I

    .line 414
    const/4 v0, 0x0

    .line 415
    .local v0, "index":I
    iget-boolean v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    .end local v0    # "index":I
    .local v1, "index":I
    if-ne p3, v0, :cond_0

    .line 416
    iget-object v0, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->local:Ljava/io/File;

    iput-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalDir:Ljava/io/File;

    .line 417
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->loadLocal()V

    .line 418
    return-void

    .line 415
    :cond_0
    move v0, v1

    .line 420
    .end local v1    # "index":I
    .restart local v0    # "index":I
    :cond_1
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "index":I
    .restart local v1    # "index":I
    if-ne p3, v0, :cond_2

    .line 421
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 422
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mLocalAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->notifyDataSetChanged()V

    .line 423
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->startUpload()V

    .line 424
    return-void

    .line 426
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->local:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->copyToClipboard(Ljava/lang/String;)V

    .line 427
    return-void
.end method

.method synthetic lambda$showRemoteMenu$21$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "which"    # I

    .line 508
    const/4 v0, 0x0

    .line 509
    .local v0, "index":I
    iget-boolean v1, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    .end local v0    # "index":I
    .local v1, "index":I
    if-ne p3, v0, :cond_0

    .line 510
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    iget-object v2, p1, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxFtpBrowser;->joinRemote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpBrowser;->loadRemote(Ljava/lang/String;)V

    .line 511
    return-void

    .line 509
    :cond_0
    move v0, v1

    .line 513
    .end local v1    # "index":I
    .restart local v0    # "index":I
    :cond_1
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "index":I
    .restart local v1    # "index":I
    if-ne p3, v0, :cond_2

    .line 514
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteSelected:Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 515
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteAdapter:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->notifyDataSetChanged()V

    .line 516
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->startDownload()V

    .line 517
    return-void

    .line 519
    :cond_2
    add-int/lit8 v0, v1, 0x1

    .end local v1    # "index":I
    .restart local v0    # "index":I
    if-ne p3, v1, :cond_3

    .line 520
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->promptRenameRemote(Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    .line 521
    return-void

    .line 523
    :cond_3
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "index":I
    .restart local v1    # "index":I
    if-ne p3, v0, :cond_4

    .line 524
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFtpBrowser;->confirmDeleteRemote(Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    .line 525
    return-void

    .line 527
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->promptMkdirRemote()V

    .line 528
    return-void
.end method

.method synthetic lambda$startDownload$36$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Ljava/io/File;Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "client"    # Lcom/termux/app/ux/UxFtpClient;
    .param p2, "source"    # Ljava/lang/String;
    .param p3, "target"    # Ljava/io/File;
    .param p4, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;
    .param p5, "d"    # Landroid/content/DialogInterface;
    .param p6, "w"    # I

    .line 689
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/termux/app/ux/UxFtpBrowser;->doDownload(Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Ljava/io/File;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    return-void
.end method

.method synthetic lambda$startUpload$31$com-termux-app-ux-UxFtpBrowser(Landroid/app/Dialog;JJ)V
    .locals 0
    .param p1, "progress"    # Landroid/app/Dialog;
    .param p2, "done"    # J
    .param p4, "total"    # J

    .line 633
    invoke-direct/range {p0 .. p5}, Lcom/termux/app/ux/UxFtpBrowser;->updateProgress(Landroid/app/Dialog;JJ)V

    return-void
.end method

.method synthetic lambda$startUpload$32$com-termux-app-ux-UxFtpBrowser(Landroid/app/Dialog;JJ)V
    .locals 8
    .param p1, "progress"    # Landroid/app/Dialog;
    .param p2, "done"    # J
    .param p4, "total"    # J

    .line 633
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda27;

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .end local p1    # "progress":Landroid/app/Dialog;
    .end local p2    # "done":J
    .end local p4    # "total":J
    .local v3, "progress":Landroid/app/Dialog;
    .local v4, "done":J
    .local v6, "total":J
    invoke-direct/range {v1 .. v7}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda27;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/app/Dialog;JJ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$startUpload$33$com-termux-app-ux-UxFtpBrowser(Landroid/app/Dialog;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 6
    .param p1, "progress"    # Landroid/app/Dialog;
    .param p2, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 635
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 636
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mTransferring:Z

    .line 637
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v3, Lcom/termux/R$string;->ux_ftp_upload_done:I

    iget-object v4, p2, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v0

    invoke-virtual {v2, v3, v5}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 638
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpBrowser;->loadRemote(Ljava/lang/String;)V

    .line 639
    return-void
.end method

.method synthetic lambda$startUpload$34$com-termux-app-ux-UxFtpBrowser(Landroid/app/Dialog;ZLjava/lang/Exception;)V
    .locals 6
    .param p1, "progress"    # Landroid/app/Dialog;
    .param p2, "cancelled"    # Z
    .param p3, "e"    # Ljava/lang/Exception;

    .line 652
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 653
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mTransferring:Z

    .line 654
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    .line 655
    if-eqz p2, :cond_0

    sget v3, Lcom/termux/R$string;->ux_ftp_cancelled:I

    goto :goto_0

    :cond_0
    sget v3, Lcom/termux/R$string;->ux_ftp_transfer_failed:I

    .line 656
    :goto_0
    invoke-virtual {p3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    invoke-virtual {p3}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    invoke-virtual {p3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    :goto_1
    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v0

    .line 654
    invoke-virtual {v2, v3, v5}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 657
    return-void
.end method

.method synthetic lambda$startUpload$35$com-termux-app-ux-UxFtpBrowser(Ljava/io/File;Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Landroid/app/Dialog;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 8
    .param p1, "source"    # Ljava/io/File;
    .param p2, "client"    # Lcom/termux/app/ux/UxFtpClient;
    .param p3, "target"    # Ljava/lang/String;
    .param p4, "progress"    # Landroid/app/Dialog;
    .param p5, "row"    # Lcom/termux/app/ux/UxFtpBrowser$Row;

    .line 628
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mTransferring:Z

    .line 629
    const/4 v1, 0x0

    .line 631
    .local v1, "in":Ljava/io/InputStream;
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object v4, v0

    .line 632
    .end local v1    # "in":Ljava/io/InputStream;
    .local v4, "in":Ljava/io/InputStream;
    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v5

    new-instance v7, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda41;

    invoke-direct {v7, p0, p4}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda41;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/app/Dialog;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v2, p2

    move-object v3, p3

    .end local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local p3    # "target":Ljava/lang/String;
    .local v2, "client":Lcom/termux/app/ux/UxFtpClient;
    .local v3, "target":Ljava/lang/String;
    :try_start_2
    invoke-virtual/range {v2 .. v7}, Lcom/termux/app/ux/UxFtpClient;->upload(Ljava/lang/String;Ljava/io/InputStream;JLcom/termux/app/ux/UxFtpClient$ProgressListener;)V

    .line 634
    iget-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance p3, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda42;

    invoke-direct {p3, p0, p4, p5}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda42;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/app/Dialog;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 659
    invoke-static {v4}, Lcom/termux/app/ux/UxFtpBrowser;->closeQuietly(Ljava/io/Closeable;)V

    .line 660
    goto/16 :goto_2

    .line 659
    :catchall_0
    move-exception v0

    move-object p2, v0

    move-object v1, v4

    goto/16 :goto_3

    .line 640
    :catch_0
    move-exception v0

    move-object p2, v0

    move-object v1, v4

    goto :goto_0

    .line 659
    .end local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local v3    # "target":Ljava/lang/String;
    .restart local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local p3    # "target":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v2, p2

    move-object v3, p3

    move-object p2, v0

    move-object v1, v4

    .end local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local p3    # "target":Ljava/lang/String;
    .restart local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local v3    # "target":Ljava/lang/String;
    goto :goto_3

    .line 640
    .end local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local v3    # "target":Ljava/lang/String;
    .restart local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local p3    # "target":Ljava/lang/String;
    :catch_1
    move-exception v0

    move-object v2, p2

    move-object v3, p3

    move-object p2, v0

    move-object v1, v4

    .end local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local p3    # "target":Ljava/lang/String;
    .restart local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local v3    # "target":Ljava/lang/String;
    goto :goto_0

    .line 659
    .end local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local v3    # "target":Ljava/lang/String;
    .end local v4    # "in":Ljava/io/InputStream;
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local p3    # "target":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v2, p2

    move-object v3, p3

    move-object p2, v0

    .end local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local p3    # "target":Ljava/lang/String;
    .restart local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local v3    # "target":Ljava/lang/String;
    goto :goto_3

    .line 640
    .end local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .end local v3    # "target":Ljava/lang/String;
    .restart local p2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local p3    # "target":Ljava/lang/String;
    :catch_2
    move-exception v0

    move-object v2, p2

    move-object v3, p3

    move-object p2, v0

    .line 641
    .end local p3    # "target":Ljava/lang/String;
    .restart local v2    # "client":Lcom/termux/app/ux/UxFtpClient;
    .restart local v3    # "target":Ljava/lang/String;
    .local p2, "e":Ljava/lang/Exception;
    :goto_0
    :try_start_3
    iget-boolean p3, p0, Lcom/termux/app/ux/UxFtpBrowser;->mCancelled:Z

    .line 642
    .local p3, "cancelled":Z
    const-string v0, "UxFtpBrowser"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Upload failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/termux/shared/logger/Logger;->logError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 644
    if-eqz p3, :cond_0

    .line 646
    :try_start_4
    invoke-virtual {v2, v3}, Lcom/termux/app/ux/UxFtpClient;->deleteFile(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 649
    goto :goto_1

    .line 647
    :catch_3
    move-exception v0

    .line 651
    :cond_0
    :goto_1
    :try_start_5
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mHandler:Landroid/os/Handler;

    new-instance v4, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda43;

    invoke-direct {v4, p0, p4, p3, p2}, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda43;-><init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/app/Dialog;ZLjava/lang/Exception;)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 659
    nop

    .end local p2    # "e":Ljava/lang/Exception;
    .end local p3    # "cancelled":Z
    invoke-static {v1}, Lcom/termux/app/ux/UxFtpBrowser;->closeQuietly(Ljava/io/Closeable;)V

    .line 660
    move-object v4, v1

    .line 661
    .end local v1    # "in":Ljava/io/InputStream;
    .restart local v4    # "in":Ljava/io/InputStream;
    :goto_2
    return-void

    .line 659
    .end local v4    # "in":Ljava/io/InputStream;
    .restart local v1    # "in":Ljava/io/InputStream;
    :catchall_3
    move-exception v0

    move-object p2, v0

    :goto_3
    invoke-static {v1}, Lcom/termux/app/ux/UxFtpBrowser;->closeQuietly(Ljava/io/Closeable;)V

    .line 660
    throw p2
.end method

.method public onBackPressed()Z
    .locals 1

    .line 125
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFtpBrowser;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 126
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFtpBrowser;->attemptClose()V

    .line 127
    const/4 v0, 0x1

    return v0
.end method

.method public open()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->build()V

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 111
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRoot:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    .line 113
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->loadLocal()V

    .line 114
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mClient:Lcom/termux/app/ux/UxFtpClient;

    if-nez v0, :cond_1

    .line 115
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->updateConnectionUi()V

    .line 116
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->promptConnect()V

    goto :goto_0

    .line 118
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxFtpBrowser;->updateConnectionUi()V

    .line 119
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser;->mRemoteDir:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxFtpBrowser;->loadRemote(Ljava/lang/String;)V

    .line 121
    :goto_0
    return-void
.end method
