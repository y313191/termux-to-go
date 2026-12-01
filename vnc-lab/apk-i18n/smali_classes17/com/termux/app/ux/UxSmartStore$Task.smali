.class public Lcom/termux/app/ux/UxSmartStore$Task;
.super Ljava/lang/Object;
.source "UxSmartStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxSmartStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Task"
.end annotation


# instance fields
.field public fallbackCoord:Z

.field public id:J

.field public name:Ljava/lang/String;

.field public pkg:Ljava/lang/String;

.field public final steps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxSmartStore$Step;",
            ">;"
        }
    .end annotation
.end field

.field public timeout:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    .line 133
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Task;->pkg:Ljava/lang/String;

    .line 134
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    .line 136
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxSmartStore$Task;->fallbackCoord:Z

    .line 138
    const/16 v0, 0x1770

    iput v0, p0, Lcom/termux/app/ux/UxSmartStore$Task;->timeout:I

    return-void
.end method


# virtual methods
.method public clicks()I
    .locals 3

    .line 141
    nop

    .line 142
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxSmartStore$Step;

    .line 143
    iget v2, v2, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    if-nez v2, :cond_0

    .line 144
    add-int/lit8 v1, v1, 0x1

    .line 146
    :cond_0
    goto :goto_0

    .line 147
    :cond_1
    return v1
.end method

.method public summary()Ljava/lang/String;
    .locals 4

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 162
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6b65"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    invoke-virtual {p0}, Lcom/termux/app/ux/UxSmartStore$Task;->swipes()I

    move-result v1

    const-string v2, " \u00b7 "

    if-lez v1, :cond_0

    .line 164
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/termux/app/ux/UxSmartStore$Task;->swipes()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u6ed1\u52a8"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Task;->pkg:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Task;->pkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 167
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartStore$Task;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public swipes()I
    .locals 4

    .line 151
    nop

    .line 152
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxSmartStore$Step;

    .line 153
    iget v2, v2, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 154
    add-int/lit8 v1, v1, 0x1

    .line 156
    :cond_0
    goto :goto_0

    .line 157
    :cond_1
    return v1
.end method
