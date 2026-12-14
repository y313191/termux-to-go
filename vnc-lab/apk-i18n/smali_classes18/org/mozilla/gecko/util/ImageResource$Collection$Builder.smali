.class public Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;
.super Ljava/lang/Object;
.source "ImageResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/ImageResource$Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field final mCollection:Lorg/mozilla/gecko/util/ImageResource$Collection;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    new-instance v0, Lorg/mozilla/gecko/util/ImageResource$Collection;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/ImageResource$Collection;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->mCollection:Lorg/mozilla/gecko/util/ImageResource$Collection;

    .line 181
    return-void
.end method

.method static synthetic lambda$build$0(Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;)I
    .locals 0

    .line 210
    iget p0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;->width:I

    iget p1, p1, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;->width:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public add(Lorg/mozilla/gecko/util/ImageResource;)Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;
    .locals 7

    .line 190
    iget-object v0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->mCollection:Lorg/mozilla/gecko/util/ImageResource$Collection;

    invoke-static {v0}, Lorg/mozilla/gecko/util/ImageResource$Collection;->-$$Nest$fgetmImages(Lorg/mozilla/gecko/util/ImageResource$Collection;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 192
    iget-object v1, p1, Lorg/mozilla/gecko/util/ImageResource;->sizes:[Lorg/mozilla/gecko/util/ImageResource$Size;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 194
    iget-object v1, p0, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->mCollection:Lorg/mozilla/gecko/util/ImageResource$Collection;

    invoke-static {v1}, Lorg/mozilla/gecko/util/ImageResource$Collection;->-$$Nest$fgetmSizeIndex(Lorg/mozilla/gecko/util/ImageResource$Collection;)Ljava/util/List;

    move-result-object v1

    new-instance v3, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;

    invoke-direct {v3, v2, v0}, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;-><init>(II)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 196
    :cond_0
    iget-object v1, p1, Lorg/mozilla/gecko/util/ImageResource;->sizes:[Lorg/mozilla/gecko/util/ImageResource$Size;

    array-length v3, v1

    :goto_0
    if-ge v2, v3, :cond_1

    aget-object v4, v1, v2

    .line 197
    iget-object v5, p0, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->mCollection:Lorg/mozilla/gecko/util/ImageResource$Collection;

    invoke-static {v5}, Lorg/mozilla/gecko/util/ImageResource$Collection;->-$$Nest$fgetmSizeIndex(Lorg/mozilla/gecko/util/ImageResource$Collection;)Ljava/util/List;

    move-result-object v5

    new-instance v6, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;

    iget v4, v4, Lorg/mozilla/gecko/util/ImageResource$Size;->width:I

    invoke-direct {v6, v4, v0}, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;-><init>(II)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 200
    :cond_1
    :goto_1
    iget-object v0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->mCollection:Lorg/mozilla/gecko/util/ImageResource$Collection;

    invoke-static {v0}, Lorg/mozilla/gecko/util/ImageResource$Collection;->-$$Nest$fgetmImages(Lorg/mozilla/gecko/util/ImageResource$Collection;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 201
    return-object p0
.end method

.method public build()Lorg/mozilla/gecko/util/ImageResource$Collection;
    .locals 2

    .line 210
    iget-object v0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->mCollection:Lorg/mozilla/gecko/util/ImageResource$Collection;

    invoke-static {v0}, Lorg/mozilla/gecko/util/ImageResource$Collection;->-$$Nest$fgetmSizeIndex(Lorg/mozilla/gecko/util/ImageResource$Collection;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 211
    iget-object v0, p0, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->mCollection:Lorg/mozilla/gecko/util/ImageResource$Collection;

    return-object v0
.end method
