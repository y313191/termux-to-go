.class public final Lcom/termux/app/ux/UxOvpnDoc;
.super Ljava/lang/Object;
.source "UxOvpnDoc.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxOvpnDoc$Parsed;
    }
.end annotation


# instance fields
.field private final lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final meta:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxOvpnDoc$Parsed;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    .line 32
    return-void
.end method

.method private findBlockEnd(I)I
    .locals 2

    .line 320
    add-int/lit8 v0, p1, 0x1

    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 321
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/UxOvpnDoc;->isBlockEnd(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 322
    return v0

    .line 320
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 325
    :cond_1
    return p1
.end method

.method private findBlockStart(Ljava/lang/String;)I
    .locals 3

    .line 310
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 311
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    .line 312
    iget-boolean v2, v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->inBlock:Z

    if-eqz v2, :cond_0

    iget-object v1, v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->blockTag:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 313
    return v0

    .line 310
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 316
    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private insertionPoint()I
    .locals 3

    .line 265
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 266
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    .line 267
    iget-boolean v2, v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->inBlock:Z

    if-eqz v2, :cond_0

    iget-object v1, v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->blockTag:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 268
    return v0

    .line 265
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 271
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method private static isBlockEnd(Ljava/lang/String;)Z
    .locals 1

    .line 61
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 62
    const-string v0, "</"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ">"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static load(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnDoc;
    .locals 9

    .line 35
    new-instance v0, Lcom/termux/app/ux/UxOvpnDoc;

    invoke-direct {v0}, Lcom/termux/app/ux/UxOvpnDoc;-><init>()V

    .line 36
    const-string v1, ""

    if-nez p0, :cond_0

    move-object p0, v1

    .line 37
    :cond_0
    nop

    .line 38
    const-string v2, "\r?\n"

    const/4 v3, -0x1

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    move-object v4, v1

    :goto_0
    const/4 v5, 0x1

    if-ge v3, v2, :cond_3

    aget-object v6, p0, v3

    .line 39
    iget-object v7, v0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    iget-object v7, v0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-static {v6, v4}, Lcom/termux/app/ux/UxOvpnDoc;->parseLine(Ljava/lang/String;Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 41
    iget-object v7, v0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    iget-object v8, v0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v5

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    .line 42
    iget-boolean v7, v5, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->inBlock:Z

    if-eqz v7, :cond_2

    .line 43
    iget-object v7, v5, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->blockTag:Ljava/lang/String;

    if-eqz v7, :cond_1

    .line 44
    iget-object v4, v5, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->blockTag:Ljava/lang/String;

    goto :goto_1

    .line 45
    :cond_1
    invoke-static {v6}, Lcom/termux/app/ux/UxOvpnDoc;->isBlockEnd(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 46
    move-object v4, v1

    .line 38
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 51
    :cond_3
    :goto_2
    iget-object p0, v0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    iget-object p0, v0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    iget-object v1, v0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v5

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    iget-object p0, v0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    .line 52
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-le p0, v5, :cond_4

    iget-object p0, v0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    iget-object v1, v0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v5

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    iget-object p0, p0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    if-nez p0, :cond_4

    iget-object p0, v0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    iget-object v1, v0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    .line 53
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v5

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    iget-boolean p0, p0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->inBlock:Z

    if-nez p0, :cond_4

    .line 54
    iget-object p0, v0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    iget-object v1, v0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v5

    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 55
    iget-object p0, v0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    iget-object v1, v0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v5

    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_2

    .line 57
    :cond_4
    return-object v0
.end method

.method private static parseLine(Ljava/lang/String;Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnDoc$Parsed;
    .locals 4

    .line 66
    new-instance v0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxOvpnDoc$Parsed;-><init>(Lcom/termux/app/ux/UxOvpnDoc$1;)V

    .line 67
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 68
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    const/4 v2, 0x1

    if-nez p1, :cond_1

    .line 69
    iput-boolean v2, v0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->inBlock:Z

    .line 70
    invoke-static {p0}, Lcom/termux/app/ux/UxOvpnDoc;->isBlockEnd(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 71
    iput-object v1, v0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->blockTag:Ljava/lang/String;

    .line 73
    :cond_0
    return-object v0

    .line 75
    :cond_1
    const-string p1, "<"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, ">"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v1, 0x2

    if-le p1, v1, :cond_2

    .line 76
    iput-boolean v2, v0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->inBlock:Z

    .line 77
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v2

    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->blockTag:Ljava/lang/String;

    .line 78
    return-object v0

    .line 80
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "#"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, ";"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    .line 83
    :cond_3
    const-string p1, "\\s+"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 84
    const/4 p1, 0x0

    aget-object v1, p0, p1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    .line 85
    array-length v1, p0

    sub-int/2addr v1, v2

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, v0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->args:[Ljava/lang/String;

    .line 86
    iget-object v1, v0, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->args:[Ljava/lang/String;

    array-length v3, p0

    sub-int/2addr v3, v2

    invoke-static {p0, v2, v1, p1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 87
    return-object v0

    .line 81
    :cond_4
    :goto_0
    return-object v0
.end method

.method private setLines(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 242
    nop

    .line 243
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, -0x1

    :goto_0
    const/4 v2, 0x0

    if-ltz v0, :cond_2

    .line 244
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    .line 245
    iget-object v4, v3, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object v4, v3, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    if-eqz p2, :cond_0

    iget-object v4, v3, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->args:[Ljava/lang/String;

    array-length v4, v4

    if-lez v4, :cond_1

    iget-object v3, v3, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->args:[Ljava/lang/String;

    aget-object v2, v3, v2

    .line 246
    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 247
    :cond_0
    nop

    .line 248
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 249
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move v1, v0

    .line 243
    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 252
    :cond_2
    if-gez v1, :cond_3

    .line 253
    invoke-direct {p0}, Lcom/termux/app/ux/UxOvpnDoc;->insertionPoint()I

    move-result v1

    .line 255
    :cond_3
    nop

    :goto_1
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_4

    .line 256
    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 257
    add-int p2, v1, v2

    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 258
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v0, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 259
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    const-string v3, ""

    invoke-static {p1, v3}, Lcom/termux/app/ux/UxOvpnDoc;->parseLine(Ljava/lang/String;Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    move-result-object p1

    invoke-interface {v0, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 255
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 261
    :cond_4
    return-void
.end method


# virtual methods
.method public get(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 94
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxOvpnDoc;->getArgs(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 95
    array-length v0, p1

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object p1, p1, v0

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method public getAll(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 139
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 140
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    .line 141
    iget-object v3, v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 142
    iget-object v2, v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->args:[Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    :cond_0
    goto :goto_0

    .line 145
    :cond_1
    return-object v0
.end method

.method public getArgs(Ljava/lang/String;)[Ljava/lang/String;
    .locals 4

    .line 99
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 100
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    .line 101
    iget-object v3, v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 102
    iget-object p1, v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->args:[Ljava/lang/String;

    return-object p1

    .line 99
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 105
    :cond_1
    new-array p1, v0, [Ljava/lang/String;

    return-object p1
.end method

.method public getBlock(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 150
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 151
    nop

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 153
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 154
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    .line 155
    iget-object v4, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 156
    if-nez v2, :cond_0

    .line 157
    iget-boolean v4, v3, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->inBlock:Z

    if-eqz v4, :cond_2

    iget-object v3, v3, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->blockTag:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 158
    const/4 v2, 0x1

    goto :goto_1

    .line 161
    :cond_0
    invoke-static {v4}, Lcom/termux/app/ux/UxOvpnDoc;->isBlockEnd(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 162
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 164
    :cond_1
    iget-object v3, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 153
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 167
    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_4
    const-string p1, ""

    :goto_2
    return-object p1
.end method

.method public getDhcp(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 127
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 128
    iget-object v1, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    .line 129
    iget-object v3, v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    if-eqz v3, :cond_0

    const-string v3, "dhcp-option"

    iget-object v4, v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->args:[Ljava/lang/String;

    array-length v3, v3

    const/4 v4, 0x2

    if-lt v3, v4, :cond_0

    iget-object v3, v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->args:[Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    .line 130
    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 131
    iget-object v2, v2, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->args:[Ljava/lang/String;

    const/4 v3, 0x1

    aget-object v2, v2, v3

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    :cond_0
    goto :goto_0

    .line 134
    :cond_1
    return-object v0
.end method

.method public has(Ljava/lang/String;)Z
    .locals 4

    .line 114
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    .line 115
    iget-object v2, v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 116
    return v3

    .line 118
    :cond_0
    iget-boolean v2, v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->inBlock:Z

    if-eqz v2, :cond_1

    iget-object v2, v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->blockTag:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v1, v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->blockTag:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 119
    return v3

    .line 121
    :cond_1
    goto :goto_0

    .line 122
    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public isEmpty()Z
    .locals 2

    .line 329
    iget-object v0, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    .line 330
    iget-object v1, v1, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 331
    const/4 v0, 0x0

    return v0

    .line 333
    :cond_0
    goto :goto_0

    .line 334
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public remove(Ljava/lang/String;)V
    .locals 2

    .line 233
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/termux/app/ux/UxOvpnDoc;->setLines(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 234
    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 174
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 176
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 175
    :cond_1
    :goto_0
    move-object p2, p1

    .line 177
    :goto_1
    const/4 v0, 0x0

    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {p0, p1, v0, p2}, Lcom/termux/app/ux/UxOvpnDoc;->setLines(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 178
    return-void
.end method

.method public setAll(Ljava/lang/String;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 191
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 192
    if-eqz p2, :cond_1

    .line 193
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 194
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 195
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    :cond_0
    goto :goto_0

    .line 199
    :cond_1
    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/termux/app/ux/UxOvpnDoc;->setLines(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 200
    return-void
.end method

.method public setBlock(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 278
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 281
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxOvpnDoc;->findBlockStart(Ljava/lang/String;)I

    move-result v0

    .line 283
    if-ltz v0, :cond_1

    .line 284
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxOvpnDoc;->findBlockEnd(I)I

    move-result v1

    .line 285
    nop

    :goto_0
    if-lt v1, v0, :cond_0

    .line 286
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 287
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 285
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 289
    :cond_0
    nop

    .line 290
    goto :goto_1

    .line 291
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxOvpnDoc;->insertionPoint()I

    move-result v0

    .line 293
    :goto_1
    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_5

    .line 296
    :cond_2
    const-string v1, "\r\n"

    const-string v2, "\n"

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 297
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 298
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ">"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 299
    invoke-virtual {p2, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length v2, p2

    const/4 v3, 0x0

    move v5, v3

    :goto_2
    if-ge v5, v2, :cond_3

    aget-object v6, p2, v5

    .line 300
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 299
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 302
    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "</"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 303
    nop

    :goto_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p2

    if-ge v3, p2, :cond_5

    .line 304
    iget-object p2, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    add-int v2, v0, v3

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {p2, v2, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 305
    iget-object p2, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v3, :cond_4

    const-string v5, ""

    goto :goto_4

    :cond_4
    move-object v5, p1

    :goto_4
    invoke-static {v4, v5}, Lcom/termux/app/ux/UxOvpnDoc;->parseLine(Ljava/lang/String;Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    move-result-object v4

    invoke-interface {p2, v2, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 303
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 307
    :cond_5
    return-void

    .line 294
    :cond_6
    :goto_5
    return-void
.end method

.method public setDhcp(Ljava/lang/String;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 204
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 205
    if-eqz p2, :cond_1

    .line 206
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 207
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 208
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dhcp-option "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    :cond_0
    goto :goto_0

    .line 212
    :cond_1
    nop

    .line 213
    iget-object p2, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/4 v1, 0x1

    sub-int/2addr p2, v1

    const/4 v2, -0x1

    :goto_1
    const/4 v3, 0x0

    if-ltz p2, :cond_3

    .line 214
    iget-object v4, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v4, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    .line 215
    iget-object v5, v4, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    if-eqz v5, :cond_2

    const-string v5, "dhcp-option"

    iget-object v6, v4, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v4, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->args:[Ljava/lang/String;

    array-length v5, v5

    if-lt v5, v1, :cond_2

    iget-object v4, v4, Lcom/termux/app/ux/UxOvpnDoc$Parsed;->args:[Ljava/lang/String;

    aget-object v3, v4, v3

    .line 216
    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 217
    nop

    .line 218
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 219
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move v2, p2

    .line 213
    :cond_2
    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    .line 222
    :cond_3
    if-gez v2, :cond_4

    .line 223
    invoke-direct {p0}, Lcom/termux/app/ux/UxOvpnDoc;->insertionPoint()I

    move-result v2

    .line 225
    :cond_4
    nop

    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-ge v3, p1, :cond_5

    .line 226
    add-int p1, v2, v3

    iget-object p2, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 227
    iget-object p2, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p2, p1, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 228
    iget-object p2, p0, Lcom/termux/app/ux/UxOvpnDoc;->meta:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v4, ""

    invoke-static {v1, v4}, Lcom/termux/app/ux/UxOvpnDoc;->parseLine(Ljava/lang/String;Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnDoc$Parsed;

    move-result-object v1

    invoke-interface {p2, p1, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 225
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 230
    :cond_5
    return-void
.end method

.method public setFlag(Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0

    .line 182
    if-nez p2, :cond_0

    .line 183
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxOvpnDoc;->remove(Ljava/lang/String;)V

    .line 184
    return-void

    .line 186
    :cond_0
    invoke-virtual {p0, p1, p3}, Lcom/termux/app/ux/UxOvpnDoc;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    return-void
.end method

.method public toText()Ljava/lang/String;
    .locals 3

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 339
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 340
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 341
    iget-object v2, p0, Lcom/termux/app/ux/UxOvpnDoc;->lines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_0

    .line 342
    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 339
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 345
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 346
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, ""

    goto :goto_1

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0
.end method
