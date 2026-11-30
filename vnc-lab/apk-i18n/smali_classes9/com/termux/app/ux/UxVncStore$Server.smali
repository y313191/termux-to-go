.class public final Lcom/termux/app/ux/UxVncStore$Server;
.super Ljava/lang/Object;
.source "UxVncStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxVncStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Server"
.end annotation


# instance fields
.field public host:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public password:Ljava/lang/String;

.field public port:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public address()Ljava/lang/String;
    .locals 2

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxVncStore$Server;->port:Ljava/lang/String;

    if-nez v1, :cond_1

    const-string v1, "5901"

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxVncStore$Server;->port:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public label()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/termux/app/ux/UxVncStore$Server;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxVncStore$Server;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxVncStore$Server;->name:Ljava/lang/String;

    return-object v0

    .line 26
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxVncStore$Server;->host:Ljava/lang/String;

    return-object v0

    .line 27
    :cond_1
    const-string v0, "VNC"

    return-object v0
.end method
