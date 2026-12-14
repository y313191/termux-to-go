.class Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;
.super Ljava/lang/Object;
.source "PanZoomController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PanZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SynthesizedEventState"
.end annotation


# instance fields
.field public downTime:J

.field public final pointers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/geckoview/PanZoomController$PointerInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 737
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 738
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 739
    return-void
.end method


# virtual methods
.method addPointer(II)I
    .locals 2

    .line 751
    new-instance v0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;-><init>(Lorg/mozilla/geckoview/PanZoomController$PointerInfo-IA;)V

    .line 752
    iput p1, v0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->pointerId:I

    .line 753
    iput p2, v0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->source:I

    .line 754
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 755
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method getPointerButtonState(I)I
    .locals 3

    .line 769
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 770
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    iget v2, v2, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->source:I

    if-ne v2, p1, :cond_0

    .line 771
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    iget p1, p1, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    return p1

    .line 769
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 774
    :cond_1
    return v0
.end method

.method getPointerCoords(I)[Landroid/view/MotionEvent$PointerCoords;
    .locals 5

    .line 800
    nop

    .line 801
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerCount(I)I

    move-result v0

    new-array v0, v0, [Landroid/view/MotionEvent$PointerCoords;

    .line 802
    nop

    .line 803
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 804
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    iget v3, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->source:I

    if-ne v3, p1, :cond_0

    .line 805
    add-int/lit8 v3, v2, 0x1

    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    invoke-virtual {v4}, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->getCoords()Landroid/view/MotionEvent$PointerCoords;

    move-result-object v4

    aput-object v4, v0, v2

    move v2, v3

    .line 803
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 808
    :cond_1
    return-object v0
.end method

.method getPointerCount(I)I
    .locals 3

    .line 759
    nop

    .line 760
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 761
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    iget v2, v2, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->source:I

    if-ne v2, p1, :cond_0

    .line 762
    add-int/lit8 v1, v1, 0x1

    .line 760
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 765
    :cond_1
    return v1
.end method

.method getPointerIndex(I)I
    .locals 2

    .line 742
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 743
    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    iget v1, v1, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->pointerId:I

    if-ne v1, p1, :cond_0

    .line 744
    return v0

    .line 742
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 747
    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method getPointerProperties(I)[Landroid/view/MotionEvent$PointerProperties;
    .locals 5

    .line 778
    nop

    .line 779
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerCount(I)I

    move-result v0

    new-array v0, v0, [Landroid/view/MotionEvent$PointerProperties;

    .line 780
    nop

    .line 781
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 782
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    iget v3, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->source:I

    if-ne v3, p1, :cond_0

    .line 783
    new-instance v3, Landroid/view/MotionEvent$PointerProperties;

    invoke-direct {v3}, Landroid/view/MotionEvent$PointerProperties;-><init>()V

    .line 784
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    iget v4, v4, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->pointerId:I

    iput v4, v3, Landroid/view/MotionEvent$PointerProperties;->id:I

    .line 785
    sparse-switch p1, :sswitch_data_0

    goto :goto_1

    .line 790
    :sswitch_0
    const/4 v4, 0x3

    iput v4, v3, Landroid/view/MotionEvent$PointerProperties;->toolType:I

    goto :goto_1

    .line 787
    :sswitch_1
    const/4 v4, 0x1

    iput v4, v3, Landroid/view/MotionEvent$PointerProperties;->toolType:I

    .line 788
    nop

    .line 793
    :goto_1
    add-int/lit8 v4, v2, 0x1

    aput-object v3, v0, v2

    move v2, v4

    .line 781
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 796
    :cond_1
    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x1002 -> :sswitch_1
        0x2002 -> :sswitch_0
    .end sparse-switch
.end method
