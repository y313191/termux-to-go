.class public final Lcom/termux/app/ux/UxSigninStore$Task;
.super Ljava/lang/Object;
.source "UxSigninStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxSigninStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Task"
.end annotation


# instance fields
.field public at:Ljava/lang/String;

.field public disabled:Z

.field public hasState:Z

.field public ms:I

.field public msg:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public ok:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    .line 68
    iput-object v0, p0, Lcom/termux/app/ux/UxSigninStore$Task;->msg:Ljava/lang/String;

    .line 69
    iput-object v0, p0, Lcom/termux/app/ux/UxSigninStore$Task;->at:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public file()Ljava/io/File;
    .locals 3

    .line 73
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/termux/app/ux/UxSigninStore$Task;->disabled:Z

    if-eqz v2, :cond_0

    const-string v2, ".py.off"

    goto :goto_0

    :cond_0
    const-string v2, ".py"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "/data/data/com.termux/files/home/.signin/tasks"

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
