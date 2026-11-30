.class final Lcom/termux/app/ux/UxSshView$Host;
.super Ljava/lang/Object;
.source "UxSshView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxSshView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Host"
.end annotation


# instance fields
.field auth:Ljava/lang/String;

.field host:Ljava/lang/String;

.field id:Ljava/lang/String;

.field keyPath:Ljava/lang/String;

.field name:Ljava/lang/String;

.field password:Ljava/lang/String;

.field port:Ljava/lang/String;

.field user:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 732
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 733
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxSshView$Host;->id:Ljava/lang/String;

    .line 734
    iput-object v0, p0, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    .line 735
    iput-object v0, p0, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    .line 736
    const-string v1, "22"

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView$Host;->port:Ljava/lang/String;

    .line 737
    const-string v1, "root"

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView$Host;->user:Ljava/lang/String;

    .line 738
    const-string v1, "pwd"

    iput-object v1, p0, Lcom/termux/app/ux/UxSshView$Host;->auth:Ljava/lang/String;

    .line 739
    iput-object v0, p0, Lcom/termux/app/ux/UxSshView$Host;->password:Ljava/lang/String;

    .line 740
    const-string v0, "$HOME/.ssh/id_ed25519"

    iput-object v0, p0, Lcom/termux/app/ux/UxSshView$Host;->keyPath:Ljava/lang/String;

    return-void
.end method
