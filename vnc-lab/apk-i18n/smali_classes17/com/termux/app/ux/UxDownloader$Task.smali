.class public final Lcom/termux/app/ux/UxDownloader$Task;
.super Ljava/lang/Object;
.source "UxDownloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Task"
.end annotation


# instance fields
.field public final dest:Ljava/io/File;

.field public volatile error:Ljava/lang/String;

.field public final installWhenDone:Z

.field public final name:Ljava/lang/String;

.field public volatile received:J

.field public volatile speedBps:J

.field public volatile state:I

.field public volatile total:J

.field public final url:Ljava/lang/String;

.field volatile worker:Ljava/lang/Thread;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Z)V
    .locals 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->total:J

    .line 59
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    .line 61
    iput-wide v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->speedBps:J

    .line 62
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    .line 63
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->error:Ljava/lang/String;

    .line 67
    iput-object p1, p0, Lcom/termux/app/ux/UxDownloader$Task;->url:Ljava/lang/String;

    .line 68
    iput-object p2, p0, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    .line 69
    iput-object p3, p0, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    .line 70
    iput-boolean p4, p0, Lcom/termux/app/ux/UxDownloader$Task;->installWhenDone:Z

    .line 71
    return-void
.end method


# virtual methods
.method public percent()I
    .locals 8

    .line 74
    iget-wide v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->total:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    .line 75
    const/4 v0, -0x1

    return v0

    .line 77
    :cond_0
    iget-wide v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    const-wide/16 v4, 0x64

    mul-long/2addr v0, v4

    iget-wide v6, p0, Lcom/termux/app/ux/UxDownloader$Task;->total:J

    div-long/2addr v0, v6

    .line 78
    cmp-long v6, v0, v2

    if-gez v6, :cond_1

    goto :goto_0

    :cond_1
    cmp-long v2, v0, v4

    if-lez v2, :cond_2

    move-wide v2, v4

    goto :goto_0

    :cond_2
    move-wide v2, v0

    :goto_0
    long-to-int v0, v2

    return v0
.end method
