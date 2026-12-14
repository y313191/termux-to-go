.class final Lcom/termux/app/ux/UxFilesView$Entry;
.super Ljava/lang/Object;
.source "UxFilesView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxFilesView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field childCount:I

.field dir:Z

.field file:Ljava/io/File;

.field kind:Ljava/lang/String;

.field mtime:J

.field name:Ljava/lang/String;

.field size:J


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1956
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1962
    const/4 v0, -0x1

    iput v0, p0, Lcom/termux/app/ux/UxFilesView$Entry;->childCount:I

    return-void
.end method

.method static of(Ljava/io/File;)Lcom/termux/app/ux/UxFilesView$Entry;
    .locals 3

    .line 1966
    new-instance v0, Lcom/termux/app/ux/UxFilesView$Entry;

    invoke-direct {v0}, Lcom/termux/app/ux/UxFilesView$Entry;-><init>()V

    .line 1967
    iput-object p0, v0, Lcom/termux/app/ux/UxFilesView$Entry;->file:Ljava/io/File;

    .line 1968
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 1969
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    :cond_0
    iput-object v1, v0, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    .line 1970
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    iput-boolean v1, v0, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    .line 1971
    iget-boolean v1, v0, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v1, :cond_1

    const-wide/16 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    :goto_0
    iput-wide v1, v0, Lcom/termux/app/ux/UxFilesView$Entry;->size:J

    .line 1972
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/termux/app/ux/UxFilesView$Entry;->mtime:J

    .line 1973
    iget-boolean p0, v0, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz p0, :cond_2

    const-string p0, "dir"

    goto :goto_1

    :cond_2
    iget-object p0, v0, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-static {p0}, Lcom/termux/app/ux/UxFilesView;->kindOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    iput-object p0, v0, Lcom/termux/app/ux/UxFilesView$Entry;->kind:Ljava/lang/String;

    .line 1974
    return-object v0
.end method
