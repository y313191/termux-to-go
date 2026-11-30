.class public Lio/noties/markwon/core/spans/ThematicBreakSpan;
.super Ljava/lang/Object;
.source "ThematicBreakSpan.java"

# interfaces
.implements Landroid/text/style/LeadingMarginSpan;


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/Rect;

.field private final theme:Lio/noties/markwon/core/MarkwonTheme;


# direct methods
.method public constructor <init>(Lio/noties/markwon/core/MarkwonTheme;)V
    .locals 1
    .param p1, "theme"    # Lio/noties/markwon/core/MarkwonTheme;

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    invoke-static {}, Lio/noties/markwon/core/spans/ObjectsPool;->rect()Landroid/graphics/Rect;

    move-result-object v0

    iput-object v0, p0, Lio/noties/markwon/core/spans/ThematicBreakSpan;->rect:Landroid/graphics/Rect;

    .line 17
    invoke-static {}, Lio/noties/markwon/core/spans/ObjectsPool;->paint()Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lio/noties/markwon/core/spans/ThematicBreakSpan;->paint:Landroid/graphics/Paint;

    .line 20
    iput-object p1, p0, Lio/noties/markwon/core/spans/ThematicBreakSpan;->theme:Lio/noties/markwon/core/MarkwonTheme;

    .line 21
    return-void
.end method


# virtual methods
.method public drawLeadingMargin(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLandroid/text/Layout;)V
    .locals 8
    .param p1, "c"    # Landroid/graphics/Canvas;
    .param p2, "p"    # Landroid/graphics/Paint;
    .param p3, "x"    # I
    .param p4, "dir"    # I
    .param p5, "top"    # I
    .param p6, "baseline"    # I
    .param p7, "bottom"    # I
    .param p8, "text"    # Ljava/lang/CharSequence;
    .param p9, "start"    # I
    .param p10, "end"    # I
    .param p11, "first"    # Z
    .param p12, "layout"    # Landroid/text/Layout;

    .line 31
    sub-int v0, p7, p5

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p5

    .line 33
    .local v0, "middle":I
    iget-object v1, p0, Lio/noties/markwon/core/spans/ThematicBreakSpan;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    .line 34
    iget-object v1, p0, Lio/noties/markwon/core/spans/ThematicBreakSpan;->theme:Lio/noties/markwon/core/MarkwonTheme;

    iget-object v2, p0, Lio/noties/markwon/core/spans/ThematicBreakSpan;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Lio/noties/markwon/core/MarkwonTheme;->applyThematicBreakStyle(Landroid/graphics/Paint;)V

    .line 36
    iget-object v1, p0, Lio/noties/markwon/core/spans/ThematicBreakSpan;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 37
    .local v1, "height":I
    int-to-float v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v3, v2

    float-to-int v2, v3

    .line 41
    .local v2, "halfHeight":I
    if-lez p4, :cond_0

    .line 42
    move v3, p3

    .line 43
    .local v3, "left":I
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v4

    .local v4, "right":I
    goto :goto_0

    .line 45
    .end local v3    # "left":I
    .end local v4    # "right":I
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v3

    sub-int v3, p3, v3

    .line 46
    .restart local v3    # "left":I
    move v4, p3

    .line 49
    .restart local v4    # "right":I
    :goto_0
    iget-object v5, p0, Lio/noties/markwon/core/spans/ThematicBreakSpan;->rect:Landroid/graphics/Rect;

    sub-int v6, v0, v2

    add-int v7, v0, v2

    invoke-virtual {v5, v3, v6, v4, v7}, Landroid/graphics/Rect;->set(IIII)V

    .line 50
    iget-object v5, p0, Lio/noties/markwon/core/spans/ThematicBreakSpan;->rect:Landroid/graphics/Rect;

    iget-object v6, p0, Lio/noties/markwon/core/spans/ThematicBreakSpan;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 51
    return-void
.end method

.method public getLeadingMargin(Z)I
    .locals 1
    .param p1, "first"    # Z

    .line 25
    const/4 v0, 0x0

    return v0
.end method
