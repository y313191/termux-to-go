.class public final Lcom/termux/app/ux/UxVpnHistory$Session;
.super Ljava/lang/Object;
.source "UxVpnHistory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxVpnHistory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Session"
.end annotation


# instance fields
.field public final end:J

.field public final in:J

.field public final out:J

.field public final profile:Ljava/lang/String;

.field public final start:J


# direct methods
.method constructor <init>(JJJJLjava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-wide p1, p0, Lcom/termux/app/ux/UxVpnHistory$Session;->start:J

    .line 44
    iput-wide p3, p0, Lcom/termux/app/ux/UxVpnHistory$Session;->end:J

    .line 45
    iput-wide p5, p0, Lcom/termux/app/ux/UxVpnHistory$Session;->in:J

    .line 46
    iput-wide p7, p0, Lcom/termux/app/ux/UxVpnHistory$Session;->out:J

    .line 47
    if-nez p9, :cond_0

    const-string p9, ""

    :cond_0
    iput-object p9, p0, Lcom/termux/app/ux/UxVpnHistory$Session;->profile:Ljava/lang/String;

    .line 48
    return-void
.end method


# virtual methods
.method public seconds()J
    .locals 5

    .line 52
    iget-wide v0, p0, Lcom/termux/app/ux/UxVpnHistory$Session;->end:J

    iget-wide v2, p0, Lcom/termux/app/ux/UxVpnHistory$Session;->start:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 53
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    move-wide v0, v2

    :cond_0
    return-wide v0
.end method
