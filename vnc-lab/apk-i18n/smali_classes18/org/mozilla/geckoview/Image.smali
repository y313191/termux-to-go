.class public Lorg/mozilla/geckoview/Image;
.super Ljava/lang/Object;
.source "Image.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Image$ImageProcessingException;
    }
.end annotation


# instance fields
.field private final mCollection:Lorg/mozilla/gecko/util/ImageResource$Collection;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/util/ImageResource$Collection;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lorg/mozilla/geckoview/Image;->mCollection:Lorg/mozilla/gecko/util/ImageResource$Collection;

    .line 21
    return-void
.end method

.method static fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Image;
    .locals 1

    .line 24
    new-instance v0, Lorg/mozilla/geckoview/Image;

    invoke-static {p0}, Lorg/mozilla/gecko/util/ImageResource$Collection;->fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/gecko/util/ImageResource$Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/Image;-><init>(Lorg/mozilla/gecko/util/ImageResource$Collection;)V

    return-object v0
.end method


# virtual methods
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

    .line 37
    iget-object v0, p0, Lorg/mozilla/geckoview/Image;->mCollection:Lorg/mozilla/gecko/util/ImageResource$Collection;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/util/ImageResource$Collection;->getBitmap(I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
