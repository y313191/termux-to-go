.class public Lcom/termux/app/ux/UxSmartStore$Step;
.super Ljava/lang/Object;
.source "UxSmartStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxSmartStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Step"
.end annotation


# instance fields
.field public cls:Ljava/lang/String;

.field public delay:I

.field public desc:Ljava/lang/String;

.field public dur:I

.field public pkg:Ljava/lang/String;

.field public text:Ljava/lang/String;

.field public timeout:I

.field public type:I

.field public viewId:Ljava/lang/String;

.field public win:Ljava/lang/String;

.field public x:I

.field public x2:I

.field public y:I

.field public y2:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    .line 51
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->pkg:Ljava/lang/String;

    .line 52
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    .line 53
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    .line 54
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    .line 55
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    .line 56
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->cls:Ljava/lang/String;

    .line 63
    const/16 v0, 0x12c

    iput v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->dur:I

    .line 65
    const/16 v0, 0x190

    iput v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    .line 70
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    .line 51
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->pkg:Ljava/lang/String;

    .line 52
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    .line 53
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    .line 54
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    .line 55
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    .line 56
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->cls:Ljava/lang/String;

    .line 63
    const/16 v0, 0x12c

    iput v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->dur:I

    .line 65
    const/16 v0, 0x190

    iput v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    .line 73
    iput p1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    .line 74
    return-void
.end method

.method private static shortId(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 121
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 125
    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0

    .line 122
    :cond_2
    :goto_0
    const-string p0, ""

    return-object p0
.end method


# virtual methods
.method public describe()Ljava/lang/String;
    .locals 5

    .line 78
    iget v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    const/4 v1, 0x1

    const-string v2, "ms"

    if-ne v0, v1, :cond_3

    .line 79
    iget v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->y2:I

    iget v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->x2:I

    iget v3, p0, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    sub-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 80
    iget v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->y2:I

    iget v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    if-ge v0, v1, :cond_0

    const-string v0, "\u2191"

    goto :goto_0

    :cond_0
    const-string v0, "\u2193"

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->x2:I

    iget v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    if-ge v0, v1, :cond_2

    const-string v0, "\u2190"

    goto :goto_0

    :cond_2
    const-string v0, "\u2192"

    .line 81
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6ed1\u52a8 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->dur:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 83
    :cond_3
    iget v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7b49\u5f85 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    const/16 v3, 0x3e8

    if-lt v1, v3, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    int-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "s"

    goto :goto_1

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 86
    :cond_5
    iget v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_6

    .line 87
    const-string v0, "\u8fd4\u56de"

    return-object v0

    .line 89
    :cond_6
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    invoke-static {v2}, Lcom/termux/app/ux/UxSmartStore$Step;->shortId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxSmartStore$Step;->cls:Ljava/lang/String;

    const-string v4, "\u5750\u6807"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartStore;->firstNonEmpty([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 90
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u70b9\u51fb "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public selector()Ljava/lang/String;
    .locals 4

    .line 95
    iget v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") \u2192 ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/termux/app/ux/UxSmartStore$Step;->x2:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->y2:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 98
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_7

    iget v0, p0, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    goto/16 :goto_0

    .line 101
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 102
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 103
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    .line 106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 107
    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    :cond_3
    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 111
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5

    .line 112
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_6

    .line 115
    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x2c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 117
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 99
    :cond_7
    :goto_0
    const-string v0, ""

    return-object v0
.end method
