.class public Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;
.super Ljava/lang/Object;
.source "PanZoomController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PanZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InputResultDetail"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field private final mHandledResult:I

.field private final mOverscrollDirections:I

.field private final mScrollableDirections:I


# direct methods
.method protected constructor <init>(III)V
    .locals 0

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    iput p1, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mHandledResult:I

    .line 179
    iput p2, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mScrollableDirections:I

    .line 180
    iput p3, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mOverscrollDirections:I

    .line 181
    return-void
.end method


# virtual methods
.method public handledResult()I
    .locals 1

    .line 189
    iget v0, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mHandledResult:I

    return v0
.end method

.method public overscrollDirections()I
    .locals 1

    .line 207
    iget v0, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mOverscrollDirections:I

    return v0
.end method

.method public scrollableDirections()I
    .locals 1

    .line 198
    iget v0, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mScrollableDirections:I

    return v0
.end method
