.class public Lorg/mozilla/gecko/util/ImageResource;
.super Ljava/lang/Object;
.source "ImageResource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/ImageResource$Size;,
        Lorg/mozilla/gecko/util/ImageResource$Collection;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "ImageResource"


# instance fields
.field public final sizes:[Lorg/mozilla/gecko/util/ImageResource$Size;

.field public final src:Ljava/lang/String;

.field public final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 82
    invoke-static {p3}, Lorg/mozilla/gecko/util/ImageResource;->parseSizes(Ljava/lang/String;)[Lorg/mozilla/gecko/util/ImageResource$Size;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/util/ImageResource;-><init>(Ljava/lang/String;Ljava/lang/String;[Lorg/mozilla/gecko/util/ImageResource$Size;)V

    .line 83
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[Lorg/mozilla/gecko/util/ImageResource$Size;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Lorg/mozilla/gecko/util/ImageResource;->src:Ljava/lang/String;

    .line 67
    if-eqz p2, :cond_0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/mozilla/gecko/util/ImageResource;->type:Ljava/lang/String;

    .line 68
    iput-object p3, p0, Lorg/mozilla/gecko/util/ImageResource;->sizes:[Lorg/mozilla/gecko/util/ImageResource$Size;

    .line 69
    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/gecko/util/ImageResource;
    .locals 4

    .line 117
    new-instance v0, Lorg/mozilla/gecko/util/ImageResource;

    .line 118
    const-string v1, "src"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "type"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "sizes"

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lorg/mozilla/gecko/util/ImageResource;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    return-object v0
.end method

.method private static parseSizes(Ljava/lang/String;)[Lorg/mozilla/gecko/util/ImageResource$Size;
    .locals 10

    .line 86
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 90
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 91
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 93
    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v6, v1, v5

    .line 94
    const-string v7, "any"

    invoke-virtual {p0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 96
    new-instance v6, Lorg/mozilla/gecko/util/ImageResource$Size;

    invoke-direct {v6, v4, v4}, Lorg/mozilla/gecko/util/ImageResource$Size;-><init>(II)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    goto :goto_1

    .line 99
    :cond_1
    const-string v7, "x"

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 100
    array-length v7, v6

    const/4 v8, 0x2

    if-eq v7, v8, :cond_2

    .line 102
    goto :goto_1

    .line 105
    :cond_2
    :try_start_0
    new-instance v7, Lorg/mozilla/gecko/util/ImageResource$Size;

    aget-object v8, v6, v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v9, 0x1

    aget-object v6, v6, v9

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {v7, v8, v6}, Lorg/mozilla/gecko/util/ImageResource$Size;-><init>(II)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 108
    goto :goto_1

    .line 106
    :catch_0
    move-exception v6

    .line 107
    const-string v7, "ImageResource"

    const-string v8, "Invalid image resource size"

    invoke-static {v7, v8, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 93
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 110
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 111
    return-object v0

    .line 113
    :cond_4
    new-array p0, v4, [Lorg/mozilla/gecko/util/ImageResource$Size;

    invoke-interface {v2, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lorg/mozilla/gecko/util/ImageResource$Size;

    return-object p0

    .line 87
    :cond_5
    :goto_2
    return-object v0
.end method


# virtual methods
.method public getBitmap(I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 144
    invoke-static {}, Lorg/mozilla/gecko/util/ImageDecoder;->instance()Lorg/mozilla/gecko/util/ImageDecoder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/util/ImageResource;->src:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/ImageDecoder;->decode(Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ImageResource {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 124
    nop

    .line 125
    const-string v1, "src="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/ImageResource;->src:Ljava/lang/String;

    .line 126
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 127
    const-string v2, "type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/ImageResource;->type:Ljava/lang/String;

    .line 128
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 129
    const-string v2, "sizes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/ImageResource;->sizes:[Lorg/mozilla/gecko/util/ImageResource$Size;

    .line 130
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 131
    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
