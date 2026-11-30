.class public Lcom/termux/app/ux/UxClickStore$Script;
.super Ljava/lang/Object;
.source "UxClickStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxClickStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Script"
.end annotation


# instance fields
.field public h:I

.field public id:J

.field public name:Ljava/lang/String;

.field public final points:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxClickStore$Point;",
            ">;"
        }
    .end annotation
.end field

.field public w:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public duration()I
    .locals 2

    .line 108
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickStore$Script;->totalDelay()I

    move-result v0

    iget-object v1, p0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3c

    add-int/2addr v0, v1

    return v0
.end method

.method public totalDelay()I
    .locals 3

    .line 99
    nop

    .line 100
    iget-object v0, p0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxClickStore$Point;

    .line 101
    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Point;->d:I

    add-int/2addr v1, v2

    .line 102
    goto :goto_0

    .line 103
    :cond_0
    return v1
.end method
