.class public final Lcom/termux/app/ux/UxFtpClient$Entry;
.super Ljava/lang/Object;
.source "UxFtpClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxFtpClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entry"
.end annotation


# instance fields
.field public final directory:Z

.field public final modified:J

.field public final name:Ljava/lang/String;

.field public final size:J


# direct methods
.method constructor <init>(Ljava/lang/String;ZJJ)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "directory"    # Z
    .param p3, "size"    # J
    .param p5, "modified"    # J

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpClient$Entry;->name:Ljava/lang/String;

    .line 62
    iput-boolean p2, p0, Lcom/termux/app/ux/UxFtpClient$Entry;->directory:Z

    .line 63
    iput-wide p3, p0, Lcom/termux/app/ux/UxFtpClient$Entry;->size:J

    .line 64
    iput-wide p5, p0, Lcom/termux/app/ux/UxFtpClient$Entry;->modified:J

    .line 65
    return-void
.end method
