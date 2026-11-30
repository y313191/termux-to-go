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

    .line 1504
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$1;)V
    .locals 0

    .line 1504
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesView$Adapter;-><init>(Lcom/termux/app/ux/UxFilesView;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 1506
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$1300(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 1510
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesView;->access$1300(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 1514
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 18

    .line 1520
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/termux/app/ux/UxFilesView$Holder;

    if-eqz v2, :cond_0

    .line 1521
    check-cast v1, Landroid/widget/LinearLayout;

    .line 1522
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxFilesView$Holder;

    goto/16 :goto_0

    .line 1524
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v2}, Lcom/termux/app/ux/UxFilesView;->access$3600(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1525
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1526
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1527
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v2, v6}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v2

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v8, 0x41100000    # 9.0f

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v7

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v9, v10}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v9

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v10, v8}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    invoke-virtual {v1, v2, v7, v9, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1528
    new-instance v2, Lcom/termux/app/ux/UxFilesView$Holder;

    invoke-direct {v2}, Lcom/termux/app/ux/UxFilesView$Holder;-><init>()V

    .line 1530
    new-instance v7, Landroid/widget/FrameLayout;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$3600(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->badge:Landroid/widget/FrameLayout;

    .line 1531
    new-instance v7, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$3600(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v8

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v9}, Lcom/termux/app/ux/UxFilesView;->access$3800(Lcom/termux/app/ux/UxFilesView;)I

    move-result v9

    invoke-direct {v7, v8, v3, v9}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    .line 1532
    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8, v6}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v9, v6}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v9

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v10, v6}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v10

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v11, v6}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v6

    invoke-virtual {v7, v8, v9, v10, v6}, Lcom/termux/app/ux/UxFilesView$Glyph;->setPadding(IIII)V

    .line 1533
    iput-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->icon:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 1534
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->badge:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1535
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->badge:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v10, 0x42280000    # 42.0f

    invoke-static {v8, v10}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v11, v10}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v10

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1537
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesView;->access$3600(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1538
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1539
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$3600(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    .line 1540
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    const/high16 v8, 0x41680000    # 14.5f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1541
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$3900(Lcom/termux/app/ux/UxFilesView;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1542
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1543
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1544
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1545
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1547
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$3600(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    .line 1548
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    const/high16 v8, 0x41380000    # 11.5f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1549
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$4000(Lcom/termux/app/ux/UxFilesView;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1550
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1551
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v12, -0x1

    const/4 v13, -0x2

    const/4 v14, 0x0

    const/4 v15, 0x3

    invoke-static/range {v11 .. v17}, Lcom/termux/app/ux/UxFilesView;->access$4100(Lcom/termux/app/ux/UxFilesView;IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1552
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v5, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1553
    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v9, v10}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v9

    invoke-virtual {v7, v8, v5, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1554
    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1556
    new-instance v6, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesView;->access$3600(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v7

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$4000(Lcom/termux/app/ux/UxFilesView;)I

    move-result v8

    const/16 v9, 0xcc

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesView;->access$4200(II)I

    move-result v8

    invoke-direct {v6, v7, v4, v8}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    iput-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->chevron:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 1557
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->chevron:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v8, v10}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v11, v10}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v10

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1559
    new-instance v6, Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesView;->access$3600(Lcom/termux/app/ux/UxFilesView;)Landroid/app/Activity;

    move-result-object v7

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesView;->access$4000(Lcom/termux/app/ux/UxFilesView;)I

    move-result v8

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesView;->access$4200(II)I

    move-result v8

    const/4 v9, 0x4

    invoke-direct {v6, v7, v9, v8}, Lcom/termux/app/ux/UxFilesView$Glyph;-><init>(Landroid/content/Context;II)V

    iput-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    .line 1560
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v7

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v9, v8}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v9

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v10, v8}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v10

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v11, v8}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    invoke-virtual {v6, v7, v9, v10, v8}, Lcom/termux/app/ux/UxFilesView$Glyph;->setPadding(IIII)V

    .line 1561
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v7, Lcom/termux/app/ux/UxFilesView$Adapter$1;

    invoke-direct {v7, v0}, Lcom/termux/app/ux/UxFilesView$Adapter$1;-><init>(Lcom/termux/app/ux/UxFilesView$Adapter;)V

    invoke-virtual {v6, v7}, Lcom/termux/app/ux/UxFilesView$Glyph;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1569
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    const/high16 v9, 0x41f00000    # 30.0f

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v8

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v10, v9}, Lcom/termux/app/ux/UxFilesView;->access$3700(Lcom/termux/app/ux/UxFilesView;F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1570
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1573
    :goto_0
    iget-object v6, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v6}, Lcom/termux/app/ux/UxFilesView;->access$1300(Lcom/termux/app/ux/UxFilesView;)Ljava/util/List;

    move-result-object v6

    move/from16 v7, p1

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/termux/app/ux/UxFilesView$Entry;

    .line 1574
    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v8, v6, Lcom/termux/app/ux/UxFilesView$Entry;->kind:Ljava/lang/String;

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxFilesView;->access$4300(Lcom/termux/app/ux/UxFilesView;Ljava/lang/String;)I

    move-result v7

    .line 1575
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->badge:Landroid/widget/FrameLayout;

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v10}, Lcom/termux/app/ux/UxFilesView;->access$4400(Lcom/termux/app/ux/UxFilesView;)Z

    move-result v10

    if-eqz v10, :cond_1

    const/16 v10, 0x2e

    goto :goto_1

    :cond_1
    const/16 v10, 0x1f

    :goto_1
    invoke-static {v7, v10}, Lcom/termux/app/ux/UxFilesView;->access$4200(II)I

    move-result v10

    const/16 v11, 0xc

    invoke-static {v9, v10, v11, v5, v5}, Lcom/termux/app/ux/UxFilesView;->access$4500(Lcom/termux/app/ux/UxFilesView;IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1576
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->icon:Lcom/termux/app/ux/UxFilesView$Glyph;

    const-string v9, "dir"

    iget-object v10, v6, Lcom/termux/app/ux/UxFilesView$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x7

    goto :goto_2

    :cond_2
    const/16 v9, 0x8

    :goto_2
    invoke-virtual {v8, v9}, Lcom/termux/app/ux/UxFilesView$Glyph;->setKind(I)V

    .line 1577
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesView$Holder;->icon:Lcom/termux/app/ux/UxFilesView$Glyph;

    invoke-virtual {v8, v7}, Lcom/termux/app/ux/UxFilesView$Glyph;->setGlyphColor(I)V

    .line 1578
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    iget-object v8, v6, Lcom/termux/app/ux/UxFilesView$Entry;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1579
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->meta:Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v8, v6}, Lcom/termux/app/ux/UxFilesView;->access$4600(Lcom/termux/app/ux/UxFilesView;Lcom/termux/app/ux/UxFilesView$Entry;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1580
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->chevron:Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-boolean v8, v6, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v8, :cond_3

    const/4 v8, 0x0

    goto :goto_3

    :cond_3
    const/16 v8, 0x8

    :goto_3
    invoke-virtual {v7, v8}, Lcom/termux/app/ux/UxFilesView$Glyph;->setVisibility(I)V

    .line 1581
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    iget-boolean v8, v6, Lcom/termux/app/ux/UxFilesView$Entry;->dir:Z

    if-eqz v8, :cond_4

    goto :goto_4

    :cond_4
    const/4 v3, 0x0

    :goto_4
    invoke-virtual {v7, v3}, Lcom/termux/app/ux/UxFilesView$Glyph;->setVisibility(I)V

    .line 1582
    iget-object v3, v2, Lcom/termux/app/ux/UxFilesView$Holder;->more:Lcom/termux/app/ux/UxFilesView$Glyph;

    invoke-virtual {v3, v6}, Lcom/termux/app/ux/UxFilesView$Glyph;->setTag(Ljava/lang/Object;)V

    .line 1583
    iget-object v2, v2, Lcom/termux/app/ux/UxFilesView$Holder;->name:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v3}, Lcom/termux/app/ux/UxFilesView;->access$3900(Lcom/termux/app/ux/UxFilesView;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1584
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    .line 1585
    invoke-static {v3}, Lcom/termux/app/ux/UxFilesView;->access$3800(Lcom/termux/app/ux/UxFilesView;)I

    move-result v3

    const v5, 0xffffff

    and-int/2addr v3, v5

    iget-object v5, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v5}, Lcom/termux/app/ux/UxFilesView;->access$4400(Lcom/termux/app/ux/UxFilesView;)Z

    move-result v5

    if-eqz v5, :cond_5

    const/high16 v5, 0x2a000000

    goto :goto_5

    :cond_5
    const/high16 v5, 0x1a000000

    :goto_5
    or-int/2addr v3, v5

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    iget-object v5, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    iget-object v6, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    .line 1586
    invoke-static {v6}, Lcom/termux/app/ux/UxFilesView;->access$4700(Lcom/termux/app/ux/UxFilesView;)I

    move-result v6

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesView$Adapter;->this$0:Lcom/termux/app/ux/UxFilesView;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesView;->access$4800(Lcom/termux/app/ux/UxFilesView;)I

    move-result v7

    const/16 v8, 0xd

    invoke-static {v5, v6, v8, v4, v7}, Lcom/termux/app/ux/UxFilesView;->access$4500(Lcom/termux/app/ux/UxFilesView;IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1584
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1587
    return-object v1
.end method
