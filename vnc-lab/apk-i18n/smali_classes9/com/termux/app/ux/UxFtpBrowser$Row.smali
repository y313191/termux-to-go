.class final Lcom/termux/app/ux/UxFtpBrowser$Row;
.super Ljava/lang/Object;
.source "UxFtpBrowser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxFtpBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Row"
.end annotation


# instance fields
.field directory:Z

.field local:Ljava/io/File;

.field modified:J

.field name:Ljava/lang/String;

.field remote:Lcom/termux/app/ux/UxFtpClient$Entry;

.field size:J


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 846
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static forLocal(Ljava/io/File;)Lcom/termux/app/ux/UxFtpBrowser$Row;
    .locals 3
    .param p0, "file"    # Ljava/io/File;

    .line 855
    new-instance v0, Lcom/termux/app/ux/UxFtpBrowser$Row;

    invoke-direct {v0}, Lcom/termux/app/ux/UxFtpBrowser$Row;-><init>()V

    .line 856
    .local v0, "row":Lcom/termux/app/ux/UxFtpBrowser$Row;
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    .line 857
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    iput-boolean v1, v0, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    .line 858
    iget-boolean v1, v0, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    if-eqz v1, :cond_0

    const-wide/16 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    :goto_0
    iput-wide v1, v0, Lcom/termux/app/ux/UxFtpBrowser$Row;->size:J

    .line 859
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/termux/app/ux/UxFtpBrowser$Row;->modified:J

    .line 860
    iput-object p0, v0, Lcom/termux/app/ux/UxFtpBrowser$Row;->local:Ljava/io/File;

    .line 861
    return-object v0
.end method

.method static forRemote(Lcom/termux/app/ux/UxFtpClient$Entry;)Lcom/termux/app/ux/UxFtpBrowser$Row;
    .locals 3
    .param p0, "entry"    # Lcom/termux/app/ux/UxFtpClient$Entry;

    .line 865
    new-instance v0, Lcom/termux/app/ux/UxFtpBrowser$Row;

    invoke-direct {v0}, Lcom/termux/app/ux/UxFtpBrowser$Row;-><init>()V

    .line 866
    .local v0, "row":Lcom/termux/app/ux/UxFtpBrowser$Row;
    iget-object v1, p0, Lcom/termux/app/ux/UxFtpClient$Entry;->name:Ljava/lang/String;

    iput-object v1, v0, Lcom/termux/app/ux/UxFtpBrowser$Row;->name:Ljava/lang/String;

    .line 867
    iget-boolean v1, p0, Lcom/termux/app/ux/UxFtpClient$Entry;->directory:Z

    iput-boolean v1, v0, Lcom/termux/app/ux/UxFtpBrowser$Row;->directory:Z

    .line 868
    iget-wide v1, p0, Lcom/termux/app/ux/UxFtpClient$Entry;->size:J

    iput-wide v1, v0, Lcom/termux/app/ux/UxFtpBrowser$Row;->size:J

    .line 869
    iget-wide v1, p0, Lcom/termux/app/ux/UxFtpClient$Entry;->modified:J

    iput-wide v1, v0, Lcom/termux/app/ux/UxFtpBrowser$Row;->modified:J

    .line 870
    iput-object p0, v0, Lcom/termux/app/ux/UxFtpBrowser$Row;->remote:Lcom/termux/app/ux/UxFtpClient$Entry;

    .line 871
    return-object v0
.end method
