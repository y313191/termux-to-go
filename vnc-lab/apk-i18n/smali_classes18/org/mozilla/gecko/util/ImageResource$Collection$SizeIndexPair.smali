.class Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;
.super Ljava/lang/Object;
.source "ImageResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/ImageResource$Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SizeIndexPair"
.end annotation


# instance fields
.field public final idx:I

.field public final width:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    iput p1, p0, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;->width:I

    .line 159
    iput p2, p0, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;->idx:I

    .line 160
    return-void
.end method
