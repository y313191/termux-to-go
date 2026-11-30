.class final Lcom/termux/app/ux/UxFilesPage$Adapter;
.super Landroid/widget/BaseAdapter;
.source "UxFilesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxFilesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Adapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxFilesPage;


# direct methods
.method private constructor <init>(Lcom/termux/app/ux/UxFilesPage;)V
    .locals 0

    .line 1382
    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/termux/app/ux/UxFilesPage;Lcom/termux/app/ux/UxFilesPage$1;)V
    .locals 0

    .line 1382
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFilesPage$Adapter;-><init>(Lcom/termux/app/ux/UxFilesPage;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 1384
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesPage;->access$1200(Lcom/termux/app/ux/UxFilesPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 1388
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxFilesPage;->access$1200(Lcom/termux/app/ux/UxFilesPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 1398
    instance-of v2, v1, Landroid/widget/LinearLayout;

    const-string v3, "drawable"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/termux/app/ux/UxFilesPage$Holder;

    if-eqz v2, :cond_0

    .line 1399
    check-cast v1, Landroid/widget/LinearLayout;

    .line 1400
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxFilesPage$Holder;

    goto/16 :goto_0

    .line 1402
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v2}, Lcom/termux/app/ux/UxFilesPage;->access$3900(Lcom/termux/app/ux/UxFilesPage;)Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1403
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1404
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1405
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v2, v6}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v2

    iget-object v6, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/high16 v7, 0x41100000    # 9.0f

    invoke-static {v6, v7}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v6

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v8

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v9, v7}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v9

    invoke-virtual {v1, v2, v6, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1406
    new-instance v2, Lcom/termux/app/ux/UxFilesPage$Holder;

    invoke-direct {v2}, Lcom/termux/app/ux/UxFilesPage$Holder;-><init>()V

    .line 1408
    new-instance v6, Landroid/widget/FrameLayout;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesPage;->access$3900(Lcom/termux/app/ux/UxFilesPage;)Landroid/app/Activity;

    move-result-object v8

    invoke-direct {v6, v8}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->badge:Landroid/widget/FrameLayout;

    .line 1409
    new-instance v6, Landroid/widget/ImageView;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesPage;->access$3900(Lcom/termux/app/ux/UxFilesPage;)Landroid/app/Activity;

    move-result-object v8

    invoke-direct {v6, v8}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1410
    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v8, v7}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v8

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v9, v7}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v9

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v10, v7}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v10

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v11, v7}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v7

    invoke-virtual {v6, v8, v9, v10, v7}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 1411
    iput-object v6, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->icon:Landroid/widget/ImageView;

    .line 1412
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->badge:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1413
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->badge:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/high16 v10, 0x42280000    # 42.0f

    invoke-static {v8, v10}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v8

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v11, v10}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v10

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1415
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesPage;->access$3900(Lcom/termux/app/ux/UxFilesPage;)Landroid/app/Activity;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1416
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1417
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesPage;->access$3900(Lcom/termux/app/ux/UxFilesPage;)Landroid/app/Activity;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->name:Landroid/widget/TextView;

    .line 1418
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->name:Landroid/widget/TextView;

    const/high16 v8, 0x41680000    # 14.5f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1419
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->name:Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesPage;->access$4100(Lcom/termux/app/ux/UxFilesPage;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1420
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->name:Landroid/widget/TextView;

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1421
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->name:Landroid/widget/TextView;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1422
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->name:Landroid/widget/TextView;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1423
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->name:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1425
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesPage;->access$3900(Lcom/termux/app/ux/UxFilesPage;)Landroid/app/Activity;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->meta:Landroid/widget/TextView;

    .line 1426
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->meta:Landroid/widget/TextView;

    const/high16 v8, 0x41380000    # 11.5f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1427
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->meta:Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesPage;->access$4200(Lcom/termux/app/ux/UxFilesPage;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1428
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->meta:Landroid/widget/TextView;

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1429
    iget-object v7, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->meta:Landroid/widget/TextView;

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v12, -0x1

    const/4 v13, -0x2

    const/4 v14, 0x0

    const/4 v15, 0x3

    invoke-static/range {v11 .. v17}, Lcom/termux/app/ux/UxFilesPage;->access$4300(Lcom/termux/app/ux/UxFilesPage;IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1430
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v5, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1431
    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v8

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v9, v10}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v9

    invoke-virtual {v7, v8, v5, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1432
    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1434
    new-instance v6, Lcom/termux/app/ux/UxFilesPage$Glyph;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesPage;->access$3900(Lcom/termux/app/ux/UxFilesPage;)Landroid/app/Activity;

    move-result-object v7

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v8}, Lcom/termux/app/ux/UxFilesPage;->access$4200(Lcom/termux/app/ux/UxFilesPage;)I

    move-result v8

    const/16 v9, 0xcc

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesPage;->access$4400(II)I

    move-result v8

    invoke-direct {v6, v7, v4, v8}, Lcom/termux/app/ux/UxFilesPage$Glyph;-><init>(Landroid/content/Context;II)V

    iput-object v6, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->chevron:Lcom/termux/app/ux/UxFilesPage$Glyph;

    .line 1435
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->chevron:Lcom/termux/app/ux/UxFilesPage$Glyph;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v8, v10}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v8

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v11, v10}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v10

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1437
    new-instance v6, Landroid/widget/ImageView;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesPage;->access$3900(Lcom/termux/app/ux/UxFilesPage;)Landroid/app/Activity;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->more:Landroid/widget/ImageView;

    .line 1438
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->more:Landroid/widget/ImageView;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const-string v8, "ux_ic_more"

    invoke-static {v7, v8, v3}, Lcom/termux/app/ux/UxFilesPage;->access$4500(Lcom/termux/app/ux/UxFilesPage;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1439
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->more:Landroid/widget/ImageView;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesPage;->access$4200(Lcom/termux/app/ux/UxFilesPage;)I

    move-result v7

    invoke-static {v7, v9}, Lcom/termux/app/ux/UxFilesPage;->access$4400(II)I

    move-result v7

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1440
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->more:Landroid/widget/ImageView;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v7

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v9, v8}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v9

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v10, v8}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v10

    iget-object v11, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v11, v8}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v8

    invoke-virtual {v6, v7, v9, v10, v8}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 1441
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->more:Landroid/widget/ImageView;

    new-instance v7, Lcom/termux/app/ux/UxFilesPage$Adapter$1;

    invoke-direct {v7, v0}, Lcom/termux/app/ux/UxFilesPage$Adapter$1;-><init>(Lcom/termux/app/ux/UxFilesPage$Adapter;)V

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1449
    iget-object v6, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->more:Landroid/widget/ImageView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const/high16 v9, 0x41f00000    # 30.0f

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v8

    iget-object v10, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v10, v9}, Lcom/termux/app/ux/UxFilesPage;->access$4000(Lcom/termux/app/ux/UxFilesPage;F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1450
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1453
    :goto_0
    iget-object v6, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v6}, Lcom/termux/app/ux/UxFilesPage;->access$1200(Lcom/termux/app/ux/UxFilesPage;)Ljava/util/List;

    move-result-object v6

    move/from16 v7, p1

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/termux/app/ux/UxFilesPage$Entry;

    .line 1454
    iget-object v7, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    iget-object v8, v6, Lcom/termux/app/ux/UxFilesPage$Entry;->kind:Ljava/lang/String;

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxFilesPage;->access$4600(Lcom/termux/app/ux/UxFilesPage;Ljava/lang/String;)I

    move-result v7

    .line 1455
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->badge:Landroid/widget/FrameLayout;

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v9}, Lcom/termux/app/ux/UxFilesPage;->access$4700(Lcom/termux/app/ux/UxFilesPage;)Z

    move-result v10

    if-eqz v10, :cond_1

    const/16 v10, 0x2e

    goto :goto_1

    :cond_1
    const/16 v10, 0x1f

    :goto_1
    invoke-static {v7, v10}, Lcom/termux/app/ux/UxFilesPage;->access$4400(II)I

    move-result v10

    const/16 v11, 0xc

    invoke-static {v9, v10, v11, v5, v5}, Lcom/termux/app/ux/UxFilesPage;->access$4800(Lcom/termux/app/ux/UxFilesPage;IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1456
    iget-object v8, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->icon:Landroid/widget/ImageView;

    iget-object v9, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    const-string v10, "dir"

    iget-object v11, v6, Lcom/termux/app/ux/UxFilesPage$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    const-string v10, "ux_ic_folder"

    goto :goto_2

    :cond_2
    const-string v10, "ux_ic_file"

    :goto_2
    invoke-static {v9, v10, v3}, Lcom/termux/app/ux/UxFilesPage;->access$4500(Lcom/termux/app/ux/UxFilesPage;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v8, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1457
    iget-object v3, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->icon:Landroid/widget/ImageView;

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1458
    iget-object v3, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->name:Landroid/widget/TextView;

    iget-object v7, v6, Lcom/termux/app/ux/UxFilesPage$Entry;->name:Ljava/lang/String;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1459
    iget-object v3, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->meta:Landroid/widget/TextView;

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v7, v6}, Lcom/termux/app/ux/UxFilesPage;->access$4900(Lcom/termux/app/ux/UxFilesPage;Lcom/termux/app/ux/UxFilesPage$Entry;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1460
    iget-object v3, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->chevron:Lcom/termux/app/ux/UxFilesPage$Glyph;

    iget-boolean v7, v6, Lcom/termux/app/ux/UxFilesPage$Entry;->dir:Z

    const/16 v8, 0x8

    if-eqz v7, :cond_3

    const/4 v7, 0x0

    goto :goto_3

    :cond_3
    const/16 v7, 0x8

    :goto_3
    invoke-virtual {v3, v7}, Lcom/termux/app/ux/UxFilesPage$Glyph;->setVisibility(I)V

    .line 1461
    iget-object v3, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->more:Landroid/widget/ImageView;

    iget-boolean v7, v6, Lcom/termux/app/ux/UxFilesPage$Entry;->dir:Z

    if-eqz v7, :cond_4

    const/16 v5, 0x8

    :cond_4
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1462
    iget-object v3, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->more:Landroid/widget/ImageView;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 1463
    iget-object v2, v2, Lcom/termux/app/ux/UxFilesPage$Holder;->name:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v3}, Lcom/termux/app/ux/UxFilesPage;->access$4100(Lcom/termux/app/ux/UxFilesPage;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1464
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    iget-object v3, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    .line 1465
    invoke-static {v3}, Lcom/termux/app/ux/UxFilesPage;->access$5000(Lcom/termux/app/ux/UxFilesPage;)I

    move-result v3

    const v5, 0xffffff

    and-int/2addr v3, v5

    iget-object v5, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v5}, Lcom/termux/app/ux/UxFilesPage;->access$4700(Lcom/termux/app/ux/UxFilesPage;)Z

    move-result v5

    if-eqz v5, :cond_5

    const/high16 v5, 0x2a000000

    goto :goto_4

    :cond_5
    const/high16 v5, 0x1a000000

    :goto_4
    or-int/2addr v3, v5

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    iget-object v5, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    .line 1466
    invoke-static {v5}, Lcom/termux/app/ux/UxFilesPage;->access$5100(Lcom/termux/app/ux/UxFilesPage;)I

    move-result v6

    iget-object v7, v0, Lcom/termux/app/ux/UxFilesPage$Adapter;->this$0:Lcom/termux/app/ux/UxFilesPage;

    invoke-static {v7}, Lcom/termux/app/ux/UxFilesPage;->access$5200(Lcom/termux/app/ux/UxFilesPage;)I

    move-result v7

    const/16 v8, 0xd

    invoke-static {v5, v6, v8, v4, v7}, Lcom/termux/app/ux/UxFilesPage;->access$4800(Lcom/termux/app/ux/UxFilesPage;IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1464
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method
