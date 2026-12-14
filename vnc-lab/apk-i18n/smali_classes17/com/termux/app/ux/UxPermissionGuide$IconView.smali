.class final Lcom/termux/app/ux/UxPermissionGuide$IconView;
.super Landroid/view/View;
.source "UxPermissionGuide.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxPermissionGuide;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "IconView"
.end annotation


# instance fields
.field private final color:I

.field private final fill:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final r:Landroid/graphics/RectF;

.field private final stroke:Landroid/graphics/Paint;

.field private final type:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 1

    .line 794
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 788
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    .line 789
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->fill:Landroid/graphics/Paint;

    .line 790
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    .line 791
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    .line 795
    iput p2, p0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->type:I

    .line 796
    iput p3, p0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->color:I

    .line 797
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 798
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 799
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->fill:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 800
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 801
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27

    .line 805
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lcom/termux/app/ux/UxPermissionGuide$IconView;->getWidth()I

    move-result v2

    .line 806
    invoke-virtual {v0}, Lcom/termux/app/ux/UxPermissionGuide$IconView;->getHeight()I

    move-result v3

    .line 807
    int-to-float v2, v2

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, v2

    .line 810
    new-instance v5, Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(I)V

    .line 811
    iget v6, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->color:I

    const v7, 0xffffff

    and-int/2addr v6, v7

    const/high16 v7, 0x1f000000

    or-int/2addr v6, v7

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 812
    iget-object v6, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    const/4 v7, 0x0

    int-to-float v3, v3

    invoke-virtual {v6, v7, v7, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 813
    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    const v6, 0x3e99999a    # 0.3f

    mul-float/2addr v6, v2

    invoke-virtual {v1, v3, v6, v6, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 815
    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    const/high16 v3, 0x41c00000    # 24.0f

    div-float/2addr v2, v3

    .line 816
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 817
    invoke-virtual {v1, v4, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 818
    invoke-virtual {v1, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 819
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    const v3, 0x3ff33333    # 1.9f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 820
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 821
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 823
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 824
    iget v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->type:I

    const/high16 v3, 0x41400000    # 12.0f

    const v4, 0x41333333    # 11.2f

    const v5, 0x418b3333    # 17.4f

    const v6, 0x4109999a    # 8.6f

    const v7, 0x41766666    # 15.4f

    const v8, 0x419b3333    # 19.4f

    const v9, 0x41a1999a    # 20.2f

    const v10, 0x4169999a    # 14.6f

    const v11, 0x40cccccd    # 6.4f

    const/high16 v12, 0x41200000    # 10.0f

    packed-switch v2, :pswitch_data_0

    .line 875
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v5, 0x40666666    # 3.6f

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 876
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v8, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 877
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v3, 0x4139999a    # 11.6f

    invoke-virtual {v2, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 878
    iget-object v13, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const/high16 v18, 0x41400000    # 12.0f

    const v19, 0x41a4cccd    # 20.6f

    const v14, 0x419b3333    # 19.4f

    const v15, 0x4181999a    # 16.2f

    const v16, 0x4181999a    # 16.2f

    const v17, 0x419b3333    # 19.4f

    invoke-virtual/range {v13 .. v19}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 879
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v25, 0x40933333    # 4.6f

    const v26, 0x4139999a    # 11.6f

    const v21, 0x40f9999a    # 7.8f

    const v22, 0x419b3333    # 19.4f

    const v23, 0x40933333    # 4.6f

    const v24, 0x4181999a    # 16.2f

    move-object/from16 v20, v2

    invoke-virtual/range {v20 .. v26}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 880
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v3, 0x40933333    # 4.6f

    invoke-virtual {v2, v3, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 881
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 882
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 883
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 884
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v3, 0x410ccccd    # 8.8f

    const v5, 0x41433333    # 12.2f

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 885
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 886
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v7, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 887
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 868
    :pswitch_0
    const v2, 0x40c66666    # 6.2f

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 869
    const v2, 0x40066666    # 2.1f

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 870
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v10, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 871
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v9, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 872
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 873
    goto/16 :goto_0

    .line 862
    :pswitch_1
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    const v3, 0x4059999a    # 3.4f

    const v4, 0x40accccd    # 5.4f

    invoke-virtual {v2, v3, v4, v7, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 863
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    const v4, 0x4019999a    # 2.4f

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 864
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    const v3, 0x41a4cccd    # 20.6f

    const v5, 0x419ccccd    # 19.6f

    const v7, 0x4119999a    # 9.6f

    invoke-virtual {v2, v6, v7, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 865
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 866
    goto/16 :goto_0

    .line 854
    :pswitch_2
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    const v3, 0x40eccccd    # 7.4f

    const v4, 0x4194cccd    # 18.6f

    const v6, 0x404ccccd    # 3.2f

    invoke-virtual {v2, v6, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 855
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    const v4, 0x40266666    # 2.6f

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 856
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    const v3, 0x41a9999a    # 21.2f

    const v4, 0x41666666    # 14.4f

    const v5, 0x41266666    # 10.4f

    invoke-virtual {v2, v8, v5, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 857
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->fill:Landroid/graphics/Paint;

    const v4, 0x3f99999a    # 1.2f

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 858
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    const v3, 0x41233333    # 10.2f

    const v4, 0x4179999a    # 15.6f

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-virtual {v2, v5, v3, v4, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 859
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->fill:Landroid/graphics/Paint;

    const v4, 0x3fb33333    # 1.4f

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 860
    goto/16 :goto_0

    .line 842
    :pswitch_3
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v5, 0x41833333    # 16.4f

    invoke-virtual {v2, v11, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 843
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v11, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 844
    iget-object v12, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const/high16 v17, 0x41400000    # 12.0f

    const v18, 0x40b33333    # 5.6f

    const v13, 0x40cccccd    # 6.4f

    const v14, 0x4101999a    # 8.1f

    const v15, 0x410e6666    # 8.9f

    const v16, 0x40b33333    # 5.6f

    invoke-virtual/range {v12 .. v18}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 845
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v24, 0x418ccccd    # 17.6f

    const v25, 0x41333333    # 11.2f

    const v20, 0x4171999a    # 15.1f

    const v21, 0x40b33333    # 5.6f

    const v22, 0x418ccccd    # 17.6f

    const v23, 0x4101999a    # 8.1f

    move-object/from16 v19, v2

    invoke-virtual/range {v19 .. v25}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 846
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v4, 0x418ccccd    # 17.6f

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 847
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v4, 0x419a6666    # 19.3f

    const v5, 0x4191999a    # 18.2f

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 848
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v4, 0x40966666    # 4.7f

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 849
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 850
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    iget-object v4, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 851
    const/high16 v2, 0x3fc00000    # 1.5f

    iget-object v4, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v9, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 852
    goto/16 :goto_0

    .line 826
    :pswitch_4
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const/high16 v3, 0x41080000    # 8.5f

    const/high16 v4, 0x40600000    # 3.5f

    invoke-virtual {v2, v4, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 827
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v3, 0x40d33333    # 6.6f

    invoke-virtual {v2, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 828
    iget-object v7, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v12, 0x409ccccd    # 4.9f

    const v13, 0x40a66666    # 5.2f

    const/high16 v8, 0x40600000    # 3.5f

    const v9, 0x40b9999a    # 5.8f

    const v10, 0x40833333    # 4.1f

    const v11, 0x40a66666    # 5.2f

    invoke-virtual/range {v7 .. v13}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 829
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v3, 0x40a66666    # 5.2f

    invoke-virtual {v2, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 830
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v3, 0x4129999a    # 10.6f

    const v4, 0x40f33333    # 7.6f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 831
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v3, 0x4198cccd    # 19.1f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 832
    iget-object v6, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const/high16 v11, 0x41a40000    # 20.5f

    const/high16 v12, 0x41100000    # 9.0f

    const v7, 0x419f3333    # 19.9f

    const v8, 0x40f33333    # 7.6f

    const/high16 v9, 0x41a40000    # 20.5f

    const v10, 0x41033333    # 8.2f

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 833
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const/high16 v3, 0x41a40000    # 20.5f

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 834
    iget-object v6, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v11, 0x4198cccd    # 19.1f

    const v12, 0x41966666    # 18.8f

    const/high16 v7, 0x41a40000    # 20.5f

    const v8, 0x4191999a    # 18.2f

    const v9, 0x419f3333    # 19.9f

    const v10, 0x41966666    # 18.8f

    invoke-virtual/range {v6 .. v12}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 835
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const v3, 0x409ccccd    # 4.9f

    const v4, 0x41966666    # 18.8f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 836
    iget-object v5, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    const/high16 v10, 0x40600000    # 3.5f

    const v11, 0x418b3333    # 17.4f

    const v6, 0x40833333    # 4.1f

    const v7, 0x41966666    # 18.8f

    const/high16 v8, 0x40600000    # 3.5f

    const v9, 0x4191999a    # 18.2f

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 837
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 838
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 839
    const v5, 0x4129999a    # 10.6f

    iget-object v6, v0, Lcom/termux/app/ux/UxPermissionGuide$IconView;->stroke:Landroid/graphics/Paint;

    const/high16 v2, 0x40600000    # 3.5f

    const v3, 0x4129999a    # 10.6f

    const/high16 v4, 0x41a40000    # 20.5f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 840
    nop

    .line 890
    :goto_0
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 891
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
