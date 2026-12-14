.class public Lorg/mozilla/gecko/util/ImageResource$Collection;
.super Ljava/lang/Object;
.source "ImageResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/ImageResource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Collection"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;,
        Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;
    }
.end annotation


# instance fields
.field private final mImages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/gecko/util/ImageResource;",
            ">;"
        }
    .end annotation
.end field

.field private final mSizeIndex:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmImages(Lorg/mozilla/gecko/util/ImageResource$Collection;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection;->mImages:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSizeIndex(Lorg/mozilla/gecko/util/ImageResource$Collection;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection;->mSizeIndex:Ljava/util/List;

    return-object p0
.end method

.method constructor <init>()V
    .locals 1

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection;->mImages:Ljava/util/List;

    .line 172
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection;->mSizeIndex:Ljava/util/List;

    .line 173
    return-void
.end method

.method public static fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/gecko/util/ImageResource$Collection;
    .locals 11

    .line 272
    new-instance v0, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;-><init>()V

    .line 274
    invoke-virtual {p0}, Lorg/mozilla/gecko/util/GeckoBundle;->keys()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    .line 275
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    .line 276
    if-nez v6, :cond_0

    .line 277
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Non-integer image key: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ImageResource"

    invoke-static {v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    goto :goto_1

    .line 285
    :cond_0
    invoke-virtual {p0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lorg/mozilla/gecko/util/ImageResource$Collection;->getImageValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 286
    if-eqz v5, :cond_1

    .line 290
    new-instance v7, Lorg/mozilla/gecko/util/ImageResource;

    const/4 v8, 0x1

    new-array v8, v8, [Lorg/mozilla/gecko/util/ImageResource$Size;

    new-instance v9, Lorg/mozilla/gecko/util/ImageResource$Size;

    .line 291
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {v9, v10, v6}, Lorg/mozilla/gecko/util/ImageResource$Size;-><init>(II)V

    aput-object v9, v8, v3

    const/4 v6, 0x0

    invoke-direct {v7, v5, v6, v8}, Lorg/mozilla/gecko/util/ImageResource;-><init>(Ljava/lang/String;Ljava/lang/String;[Lorg/mozilla/gecko/util/ImageResource$Size;)V

    .line 292
    invoke-virtual {v0, v7}, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->add(Lorg/mozilla/gecko/util/ImageResource;)Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;

    .line 274
    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 295
    :cond_2
    invoke-virtual {v0}, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->build()Lorg/mozilla/gecko/util/ImageResource$Collection;

    move-result-object p0

    return-object p0
.end method

.method private static getImageValue(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    .line 301
    instance-of v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x0

    const-string v2, "ImageResource"

    if-eqz v0, :cond_1

    .line 304
    check-cast p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 305
    const-string v0, "default"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 307
    instance-of v0, p0, Ljava/lang/String;

    if-nez v0, :cond_0

    .line 311
    const-string p0, "Unexpected themed_icon value."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    return-object v1

    .line 315
    :cond_0
    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 319
    :cond_1
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 320
    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 328
    :cond_2
    const-string p0, "Unexpected image value."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    return-object v1
.end method


# virtual methods
.method public getBest(I)Lorg/mozilla/gecko/util/ImageResource;
    .locals 5

    .line 236
    iget-object v0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection;->mSizeIndex:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 237
    const/4 p1, 0x0

    return-object p1

    .line 239
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection;->mSizeIndex:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;

    iget v0, v0, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;->idx:I

    .line 240
    nop

    .line 241
    iget-object v1, p0, Lorg/mozilla/gecko/util/ImageResource$Collection;->mSizeIndex:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, p1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;

    .line 242
    iget v4, v3, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;->width:I

    sub-int/2addr v4, p1

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    .line 243
    if-gt v2, v4, :cond_1

    .line 247
    goto :goto_1

    .line 249
    :cond_1
    nop

    .line 250
    iget v0, v3, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;->idx:I

    .line 251
    move v2, v4

    goto :goto_0

    .line 252
    :cond_2
    :goto_1
    iget-object p1, p0, Lorg/mozilla/gecko/util/ImageResource$Collection;->mImages:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/util/ImageResource;

    return-object p1
.end method

.method public getBitmap(I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 264
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/ImageResource$Collection;->getBest(I)Lorg/mozilla/gecko/util/ImageResource;

    move-result-object v0

    .line 265
    if-nez v0, :cond_0

    .line 266
    const/4 p1, 0x0

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 268
    :cond_0
    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/util/ImageResource;->getBitmap(I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ImageResource.Collection {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 218
    const-string v1, "images=["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    iget-object v1, p0, Lorg/mozilla/gecko/util/ImageResource$Collection;->mImages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/util/ImageResource;

    .line 221
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    goto :goto_0

    .line 223
    :cond_0
    const-string v1, "]}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
