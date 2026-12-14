.class final Lcom/termux/app/ux/UxFilesView$Adapter;
.super Landroid/widget/BaseAdapter;
.source "UxFilesView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxFilesView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Adapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesView;


# direct methods
.method private constructor <init>(Lcom/termux/app/ux/UxFilesView;)V
    .locals 0

    .line 1978
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$1;)V
    .locals 0

    .line 1978
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView$Adapter;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 1980
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$1800(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 1984
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$1800(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 1988
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 19

    .line 1994
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/termux/app/ux/UxFilesView$Holder;

    if-eqz v2, :cond_0

    .line 1995
    check-cast v1, Landroid/widget/LinearLayout;

    .line 1996
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxFilesView$Holder;

    goto/16 :goto_0

    .line 1998
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v2}, Lcom/termux/app/ux/UxFilesView;->access$4800(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1999
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2000
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2001
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v2, v6}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v2

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v7, v6}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v7

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v10, v6}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v10

    invoke-virtual {v1, v2, v7, v8, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2002
    new-instance v2, Lcom/termux/app/ux/UxFilesView$Holder;

    invoke-direct {v2}, Lcom/termux/app/ux/UxFilesView$Holder;-><init>()V

    .line 2004
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$4800(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->check:Landroid/widget/TextView;

    .line 2005
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->check:Landroid/widget/TextView;

    const/high16 v8, 0x41900000    # 18.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2006
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->check:Landroid/widget/TextView;

    const/16 v8, 0x11

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 2007
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->check:Landroid/widget/TextView;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 2008
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->check:Landroid/widget/TextView;

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2009
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->check:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v11, 0x41c00000    # 24.0f

    invoke-static {v10, v11}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v10

    iget-object v12, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v12, v11}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v11

    invoke-direct {v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2011
    new-instance v7, Landroid/widget/FrameLayout;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$4800(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->badge:Landroid/widget/FrameLayout;

    .line 2012
    new-instance v7, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$4800(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v8

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v10}, Lcom/termux/app/ux/UxFilesView;->access$5000(Lcom/termux/app/ux/UxFilesView;)I

    move-result v10

    invoke-direct {v7, v8, v4, v10}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    .line 2013
    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v10, v9}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v10

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v11, v9}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v11

    iget-object v12, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v12, v9}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v9

    invoke-virtual {v7, v8, v10, v11, v9}, Lcom/termux/app/ux/UxFilesView$Glyph;->setPadding(IIII)V

    .line 2014
    iput-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->icon:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 2015
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->badge:Landroid/widget/FrameLayout;

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v9, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v7, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2016
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->badge:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v11, 0x42280000    # 42.0f

    invoke-static {v9, v11}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v9

    iget-object v12, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v12, v11}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v11

    invoke-direct {v8, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2018
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$4800(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2019
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2020
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v9}, Lcom/termux/app/ux/UxFilesView;->access$4800(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    .line 2021
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    const/high16 v9, 0x41700000    # 15.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2022
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    sget v9, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2023
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2024
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2025
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 2026
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2028
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v9}, Lcom/termux/app/ux/UxFilesView;->access$4800(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    .line 2029
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    const/high16 v9, 0x41380000    # 11.5f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2030
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v9}, Lcom/termux/app/ux/UxFilesView;->access$5100(Lcom/termux/app/ux/UxFilesView;)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2031
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2032
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v13, -0x1

    const/4 v14, -0x2

    const/4 v15, 0x0

    const/16 v16, 0x3

    invoke-static/range {v12 .. v18}, Lcom/termux/app/ux/UxFilesView;->access$5200(Lcom/termux/app/ux/UxFilesView;IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2033
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2034
    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v9, v6}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v6

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v9, v10}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v9

    invoke-virtual {v8, v6, v5, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2035
    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2037
    new-instance v6, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesView;->access$4800(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v7

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$5100(Lcom/termux/app/ux/UxFilesView;)I

    move-result v8

    const/16 v9, 0xcc

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesView;->access$5300(II)I

    move-result v8

    invoke-direct {v6, v7, v3, v8}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    iput-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->chevron:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 2038
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->chevron:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v8, v10}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v11, v10}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v10

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2040
    new-instance v6, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesView;->access$4800(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v7

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$5100(Lcom/termux/app/ux/UxFilesView;)I

    move-result v8

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesView;->access$5300(II)I

    move-result v8

    const/4 v9, 0x4

    invoke-direct {v6, v7, v9, v8}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    iput-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 2041
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v7

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v9, v8}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v9

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v10, v8}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v10

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v11, v8}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    invoke-virtual {v6, v7, v9, v10, v8}, Lcom/termux/app/ux/UxFilesView$Glyph;->setPadding(IIII)V

    .line 2042
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v7, Lcom/termux/app/ux/UxFilesView$Adapter$1;

    invoke-direct {v7, v0}, Lcom/termux/app/ux/UxFilesView$Adapter$1;-><init>(Lcom/termux/app/ux/UxFilesView$Adapter;)V

    invoke-virtual {v6, v7}, Lcom/termux/app/ux/UxFilesView$Glyph;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2050
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v9, 0x41f00000    # 30.0f

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v10, v9}, Lcom/termux/app/ux/UxFilesView;->access$4900(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2051
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 2054
    :goto_0
    iget-object v6, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v6}, Lcom/termux/app/ux/UxFilesView;->access$1800(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;

    move-result-object v6

    move/from16 v7, p1

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/termux/app/ux/UxFilesView$Entry;

    .line 2055
    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesView;->access$1900(Lcom/termux/app/ux/UxFilesView;)Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v7, v6}, Lcom/termux/app/ux/UxFilesView;->access$5400(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)Z

    move-result v7

    if-eqz v7, :cond_1

    move v7, v3

    goto :goto_1

    :cond_1
    move v7, v5

    .line 2056
    :goto_1
    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v9, v6, Lcom/termux/app/ux/UxFilesView$Entry;->kind:Ljava/lang/String;

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesView;->access$5500(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)I

    move-result v8

    .line 2057
    iget-object v9, v2, Lcom/termux/app/ux/UxFilesView$Holder;->check:Landroid/widget/TextView;

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v10}, Lcom/termux/app/ux/UxFilesView;->access$1900(Lcom/termux/app/ux/UxFilesView;)Z

    move-result v10

    if-eqz v10, :cond_2

    move v10, v5

    goto :goto_2

    :cond_2
    move v10, v4

    :goto_2
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2058
    iget-object v9, v2, Lcom/termux/app/ux/UxFilesView$Holder;->check:Landroid/widget/TextView;

    if-eqz v7, :cond_3

    const-string v10, "\u25cf"

    goto :goto_3

    :cond_3
    const-string v10, "\u25cb"

    :goto_3
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2059
    iget-object v9, v2, Lcom/termux/app/ux/UxFilesView$Holder;->check:Landroid/widget/TextView;

    if-eqz v7, :cond_4

    sget v10, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_4

    :cond_4
    sget v10, Lcom/termux/app/ux/UxTokens;->MUTED:I

    :goto_4
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2060
    iget-object v9, v2, Lcom/termux/app/ux/UxFilesView$Holder;->badge:Landroid/widget/FrameLayout;

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    sget v11, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v12, 0xa

    invoke-static {v10, v11, v12, v5, v5}, Lcom/termux/app/ux/UxFilesView;->access$5600(Lcom/termux/app/ux/UxFilesView;IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2061
    iget-object v9, v2, Lcom/termux/app/ux/UxFilesView$Holder;->icon:Lcom/termux/app/ux/UxFilesView$Glyph;

    const-string v10, "dir"

    iget-object v11, v6, Lcom/termux/app/ux/UxFilesView$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    const/4 v10, 0x7

    goto :goto_5

    :cond_5
    move v10, v4

    :goto_5
    invoke-virtual {v9, v10}, Lcom/termux/app/ux/UxFilesView$Glyph;->setKind(I)V

    .line 2062
    iget-object v9, v2, Lcom/termux/app/ux/UxFilesView$Holder;->icon:Lcom/termux/app/ux/UxFilesView$Glyph;

    invoke-virtual {v9, v8}, Lcom/termux/app/ux/UxFilesView$Glyph;->setGlyphColor(I)V

    .line 2063
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    iget-object v9, v6, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2064
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v9, v6}, Lcom/termux/app/ux/UxFilesView;->access$5700(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2065
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->chevron:Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-boolean v9, v6, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v9, :cond_6

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v9}, Lcom/termux/app/ux/UxFilesView;->access$1900(Lcom/termux/app/ux/UxFilesView;)Z

    move-result v9

    if-nez v9, :cond_6

    move v9, v5

    goto :goto_6

    :cond_6
    move v9, v4

    :goto_6
    invoke-virtual {v8, v9}, Lcom/termux/app/ux/UxFilesView$Glyph;->setVisibility(I)V

    .line 2066
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-boolean v9, v6, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-nez v9, :cond_7

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v9}, Lcom/termux/app/ux/UxFilesView;->access$1900(Lcom/termux/app/ux/UxFilesView;)Z

    move-result v9

    if-nez v9, :cond_7

    move v4, v5

    :cond_7
    invoke-virtual {v8, v4}, Lcom/termux/app/ux/UxFilesView$Glyph;->setVisibility(I)V

    .line 2067
    iget-object v4, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    invoke-virtual {v4, v6}, Lcom/termux/app/ux/UxFilesView$Glyph;->setTag(Ljava/lang/Object;)V

    .line 2068
    iget-object v2, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    iget-object v4, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v4}, Lcom/termux/app/ux/UxFilesView;->access$5800(Lcom/termux/app/ux/UxFilesView;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2069
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    iget-object v4, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    .line 2070
    invoke-static {v4}, Lcom/termux/app/ux/UxFilesView;->access$5000(Lcom/termux/app/ux/UxFilesView;)I

    move-result v4

    const v5, 0xffffff

    and-int/2addr v4, v5

    iget-object v5, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v5}, Lcom/termux/app/ux/UxFilesView;->access$5900(Lcom/termux/app/ux/UxFilesView;)Z

    move-result v5

    if-eqz v5, :cond_8

    const/high16 v5, 0x2a000000

    goto :goto_7

    :cond_8
    const/high16 v5, 0x1a000000

    :goto_7
    or-int/2addr v4, v5

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    iget-object v5, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    .line 2071
    if-eqz v7, :cond_9

    sget v6, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    goto :goto_8

    :cond_9
    iget-object v6, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v6}, Lcom/termux/app/ux/UxFilesView;->access$6000(Lcom/termux/app/ux/UxFilesView;)I

    move-result v6

    .line 2072
    :goto_8
    if-eqz v7, :cond_a

    sget v7, Lcom/termux/app/ux/UxTokens;->MUTED:I

    goto :goto_9

    :cond_a
    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesView;->access$6100(Lcom/termux/app/ux/UxFilesView;)I

    move-result v7

    .line 2071
    :goto_9
    const/16 v8, 0xd

    invoke-static {v5, v6, v8, v3, v7}, Lcom/termux/app/ux/UxFilesView;->access$5600(Lcom/termux/app/ux/UxFilesView;IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    const/4 v5, 0x0

    invoke-direct {v2, v4, v3, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 2069
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2073
    return-object v1
.end method
