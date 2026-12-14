.class public final synthetic Lorg/mozilla/gecko/util/ImageResource$Collection$Builder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;

    check-cast p2, Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;

    invoke-static {p1, p2}, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->lambda$build$0(Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;Lorg/mozilla/gecko/util/ImageResource$Collection$SizeIndexPair;)I

    move-result p1

    return p1
.end method
