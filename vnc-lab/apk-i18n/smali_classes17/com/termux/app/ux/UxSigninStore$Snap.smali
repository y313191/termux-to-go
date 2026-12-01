.class public final Lcom/termux/app/ux/UxSigninStore$Snap;
.super Ljava/lang/Object;
.source "UxSigninStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxSigninStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snap"
.end annotation


# instance fields
.field public crond:Z

.field public failToday:I

.field public installed:Z

.field public lastAt:Ljava/lang/String;

.field public nextAt:J

.field public okToday:I

.field public schedule:Ljava/lang/String;

.field public tasks:[Lcom/termux/app/ux/UxSigninStore$Task;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    const-string v0, "10 8 * * *"

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninStore$Snap;->schedule:Ljava/lang/String;

    .line 83
    const/4 v0, 0x0

    new-array v0, v0, [Lcom/termux/app/ux/UxSigninStore$Task;

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninStore$Snap;->tasks:[Lcom/termux/app/ux/UxSigninStore$Task;

    .line 86
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninStore$Snap;->lastAt:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public enabledCount()I
    .locals 5

    .line 89
    nop

    .line 90
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninStore$Snap;->tasks:[Lcom/termux/app/ux/UxSigninStore$Task;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 91
    iget-boolean v4, v4, Lcom/termux/app/ux/UxSigninStore$Task;->disabled:Z

    if-nez v4, :cond_0

    .line 92
    add-int/lit8 v3, v3, 0x1

    .line 90
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 95
    :cond_1
    return v3
.end method
