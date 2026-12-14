.class final Lcom/termux/app/ux/UxOvpn3Client$Route;
.super Ljava/lang/Object;
.source "UxOvpn3Client.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxOvpn3Client;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Route"
.end annotation


# instance fields
.field final address:Ljava/lang/String;

.field final ipv6:Z

.field final prefix:I


# direct methods
.method constructor <init>(Ljava/lang/String;IZ)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/termux/app/ux/UxOvpn3Client$Route;->address:Ljava/lang/String;

    .line 56
    iput p2, p0, Lcom/termux/app/ux/UxOvpn3Client$Route;->prefix:I

    .line 57
    iput-boolean p3, p0, Lcom/termux/app/ux/UxOvpn3Client$Route;->ipv6:Z

    .line 58
    return-void
.end method
