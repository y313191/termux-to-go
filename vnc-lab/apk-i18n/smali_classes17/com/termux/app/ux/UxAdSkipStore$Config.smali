.class public Lcom/termux/app/ux/UxAdSkipStore$Config;
.super Ljava/lang/Object;
.source "UxAdSkipStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxAdSkipStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Config"
.end annotation


# instance fields
.field public blacklist:Ljava/lang/String;

.field public enabled:Z

.field public lastSkipAt:J

.field public lastSkipPkg:Ljava/lang/String;

.field public scanIntervalMs:I

.field public scanWindowMs:I

.field public skippedCount:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxAdSkipStore$Config;->enabled:Z

    .line 27
    const/16 v1, 0x1f40

    iput v1, p0, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanWindowMs:I

    .line 29
    const/16 v1, 0x190

    iput v1, p0, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanIntervalMs:I

    .line 31
    const-string v1, ""

    iput-object v1, p0, Lcom/termux/app/ux/UxAdSkipStore$Config;->blacklist:Ljava/lang/String;

    .line 33
    iput v0, p0, Lcom/termux/app/ux/UxAdSkipStore$Config;->skippedCount:I

    .line 35
    iput-object v1, p0, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipPkg:Ljava/lang/String;

    .line 37
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipAt:J

    return-void
.end method


# virtual methods
.method public isBlacklisted(Ljava/lang/String;)Z
    .locals 4

    .line 40
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipStore$Config;->blacklist:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_0

    .line 43
    :cond_0
    new-instance v1, Ljava/util/StringTokenizer;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipStore$Config;->blacklist:Ljava/lang/String;

    const-string v3, ",; \n\t"

    invoke-direct {v1, v2, v3}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    :cond_1
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 45
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 46
    const/4 p1, 0x1

    return p1

    .line 49
    :cond_2
    return v0

    .line 41
    :cond_3
    :goto_0
    return v0
.end method
