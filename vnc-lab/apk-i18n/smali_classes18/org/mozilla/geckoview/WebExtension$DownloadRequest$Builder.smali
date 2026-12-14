.class Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Builder"
.end annotation


# instance fields
.field private mAllowHttpErrors:Z

.field private mConflictActionFlag:I

.field private mDownloadFlags:I

.field private mFilename:Ljava/lang/String;

.field private final mRequest:Lorg/mozilla/geckoview/WebRequest;

.field private mSaveAs:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmAllowHttpErrors(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mAllowHttpErrors:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmConflictActionFlag(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mConflictActionFlag:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDownloadFlags(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mDownloadFlags:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFilename(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mFilename:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequest(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Lorg/mozilla/geckoview/WebRequest;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mRequest:Lorg/mozilla/geckoview/WebRequest;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSaveAs(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mSaveAs:Z

    return p0
.end method

.method constructor <init>(Lorg/mozilla/geckoview/WebRequest;)V
    .locals 2

    .line 3117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3111
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mDownloadFlags:I

    .line 3112
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mFilename:Ljava/lang/String;

    .line 3113
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mConflictActionFlag:I

    .line 3114
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mSaveAs:Z

    .line 3115
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mAllowHttpErrors:Z

    .line 3118
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mRequest:Lorg/mozilla/geckoview/WebRequest;

    .line 3119
    return-void
.end method


# virtual methods
.method allowHttpErrors(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 3142
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mAllowHttpErrors:Z

    .line 3143
    return-object p0
.end method

.method build()Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
    .locals 1

    .line 3147
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;-><init>(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)V

    return-object v0
.end method

.method conflictAction(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 3132
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mConflictActionFlag:I

    .line 3133
    return-object p0
.end method

.method downloadFlags(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 3122
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mDownloadFlags:I

    .line 3123
    return-object p0
.end method

.method filename(Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 3127
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mFilename:Ljava/lang/String;

    .line 3128
    return-object p0
.end method

.method saveAs(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 3137
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mSaveAs:Z

    .line 3138
    return-object p0
.end method
