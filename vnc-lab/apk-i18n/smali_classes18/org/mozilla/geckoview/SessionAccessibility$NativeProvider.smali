.class final Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "SessionAccessibility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/SessionAccessibility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "NativeProvider"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/SessionAccessibility;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/SessionAccessibility;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 684
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    return-void
.end method

.method private addSpansToText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 2

    .line 747
    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_1

    .line 751
    :cond_0
    invoke-static {p2}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p2

    .line 752
    if-eqz p2, :cond_2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 756
    :cond_1
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 757
    new-instance p1, Landroid/text/style/LocaleSpan;

    invoke-direct {p1, p2}, Landroid/text/style/LocaleSpan;-><init>(Ljava/util/Locale;)V

    invoke-virtual {v0}, Landroid/text/SpannableString;->length()I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2, v1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 758
    return-object v0

    .line 753
    :cond_2
    :goto_0
    return-object p1

    .line 748
    :cond_3
    :goto_1
    return-object p1
.end method

.method private populateNodeCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo;IIIZ)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 961
    nop

    .line 962
    invoke-static {p2, p3, p5, p4}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;->obtain(IIZI)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    move-result-object p2

    .line 963
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V

    .line 964
    return-void
.end method

.method private populateNodeCollectionItemInfo(Landroid/view/accessibility/AccessibilityNodeInfo;IIII)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 948
    nop

    .line 949
    const/4 v0, 0x0

    invoke-static {p2, p3, p4, p5, v0}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;->obtain(IIIIZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;

    move-result-object p2

    .line 950
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionItemInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;)V

    .line 951
    return-void
.end method

.method private populateNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;II[III[ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 16
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 780
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v5, p9

    move-object/from16 v6, p10

    move-object/from16 v7, p11

    move-object/from16 v8, p12

    move-object/from16 v9, p14

    move-object/from16 v10, p15

    move/from16 v11, p16

    iget-object v12, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v12}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v12

    if-nez v12, :cond_0

    .line 781
    return-void

    .line 784
    :cond_0
    const/4 v12, -0x1

    if-ne v2, v12, :cond_1

    const/4 v12, 0x1

    goto :goto_0

    :cond_1
    const/4 v12, 0x0

    .line 785
    :goto_0
    if-eqz v12, :cond_3

    .line 786
    iget-object v15, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v15}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v15

    invoke-virtual {v15}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v15

    if-eqz v15, :cond_2

    .line 788
    iget-object v15, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v15}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v15

    invoke-virtual {v15, v1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 790
    :cond_2
    sget-object v15, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v15}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 791
    sget-object v15, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v15}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_1

    .line 793
    :cond_3
    iget-object v15, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v15}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v15

    move/from16 v13, p3

    invoke-virtual {v1, v15, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;I)V

    .line 797
    :goto_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPackageName(Ljava/lang/CharSequence;)V

    .line 798
    invoke-static/range {p6 .. p6}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$smgetClassName(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 800
    move-object/from16 v13, p8

    invoke-direct {v0, v13, v10}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->addSpansToText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v1, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V

    .line 802
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 803
    if-eqz v5, :cond_4

    invoke-virtual/range {p9 .. p9}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_4

    .line 804
    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 807
    :cond_4
    if-eqz v9, :cond_6

    invoke-virtual/range {p14 .. p14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_6

    .line 808
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v14, 0x22

    if-lt v15, v14, :cond_5

    .line 809
    invoke-direct {v0, v9, v10}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->addSpansToText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContainerTitle(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 812
    :cond_5
    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 816
    :cond_6
    :goto_2
    const-string v5, " "

    invoke-static {v5, v13}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5, v10}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->addSpansToText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 819
    move/from16 v5, p17

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLiveRegion(I)V

    .line 822
    sget-object v5, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_NEXT_HTML_ELEMENT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 823
    sget-object v5, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PREVIOUS_HTML_ELEMENT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 824
    sget-object v5, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PREVIOUS_AT_MOVEMENT_GRANULARITY:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 825
    sget-object v5, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_NEXT_AT_MOVEMENT_GRANULARITY:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 826
    const/16 v5, 0xf

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setMovementGranularities(I)V

    .line 831
    and-int/lit8 v5, v4, 0x8

    if-eqz v5, :cond_7

    .line 832
    sget-object v9, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_CLICK:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 836
    :cond_7
    and-int/lit8 v9, v4, 0x2

    if-eqz v9, :cond_8

    const/4 v9, 0x1

    goto :goto_3

    :cond_8
    const/4 v9, 0x0

    :goto_3
    invoke-virtual {v1, v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V

    .line 837
    if-eqz v5, :cond_9

    const/4 v5, 0x1

    goto :goto_4

    :cond_9
    const/4 v5, 0x0

    :goto_4
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    .line 838
    and-int/lit16 v5, v4, 0x80

    if-eqz v5, :cond_a

    const/4 v5, 0x1

    goto :goto_5

    :cond_a
    const/4 v5, 0x0

    :goto_5
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    .line 839
    and-int/lit16 v5, v4, 0x100

    if-eqz v5, :cond_b

    const/4 v5, 0x1

    goto :goto_6

    :cond_b
    const/4 v5, 0x0

    :goto_6
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocusable(Z)V

    .line 840
    and-int/lit16 v5, v4, 0x400

    if-eqz v5, :cond_c

    const/4 v5, 0x1

    goto :goto_7

    :cond_c
    const/4 v5, 0x0

    :goto_7
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLongClickable(Z)V

    .line 841
    and-int/lit16 v5, v4, 0x1000

    if-eqz v5, :cond_d

    const/4 v5, 0x1

    goto :goto_8

    :cond_d
    const/4 v5, 0x0

    :goto_8
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPassword(Z)V

    .line 842
    and-int/lit16 v5, v4, 0x2000

    if-eqz v5, :cond_e

    const/4 v5, 0x1

    goto :goto_9

    :cond_e
    const/4 v5, 0x0

    :goto_9
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    .line 843
    and-int/lit16 v5, v4, 0x4000

    if-eqz v5, :cond_f

    const/4 v5, 0x1

    goto :goto_a

    :cond_f
    const/4 v5, 0x0

    :goto_a
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSelected(Z)V

    .line 844
    const v5, 0x8000

    and-int/2addr v5, v4

    if-eqz v5, :cond_10

    const/4 v5, 0x1

    goto :goto_b

    :cond_10
    const/4 v5, 0x0

    :goto_b
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    .line 849
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x24

    if-lt v5, v9, :cond_12

    .line 850
    const/high16 v5, 0x100000

    and-int/2addr v5, v4

    if-eqz v5, :cond_11

    const/4 v5, 0x1

    goto :goto_c

    :cond_11
    const/4 v5, 0x0

    :goto_c
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFieldRequired(Z)V

    .line 854
    :cond_12
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v13, 0x2

    if-lt v5, v9, :cond_14

    .line 855
    and-int/lit8 v5, v4, 0x4

    if-eqz v5, :cond_13

    .line 856
    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(I)V

    goto :goto_e

    .line 857
    :cond_13
    const/high16 v5, 0x80000

    and-int/2addr v5, v4

    if-eqz v5, :cond_16

    .line 858
    invoke-virtual {v1, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(I)V

    goto :goto_e

    .line 861
    :cond_14
    and-int/lit8 v5, v4, 0x4

    if-eqz v5, :cond_15

    const/4 v5, 0x1

    goto :goto_d

    :cond_15
    const/4 v5, 0x0

    :goto_d
    invoke-direct {v0, v1, v5}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->setCheckedLegacy(Landroid/view/accessibility/AccessibilityNodeInfo;Z)V

    .line 864
    :cond_16
    :goto_e
    iget-object v5, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v5}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAccessibilityFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v5

    if-ne v5, v2, :cond_17

    .line 865
    sget-object v5, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_CLEAR_ACCESSIBILITY_FOCUS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 866
    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    goto :goto_f

    .line 868
    :cond_17
    sget-object v5, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_ACCESSIBILITY_FOCUS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 870
    :goto_f
    iget-object v5, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v5}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v5

    if-ne v5, v2, :cond_18

    const/4 v2, 0x1

    goto :goto_10

    :cond_18
    const/4 v2, 0x0

    :goto_10
    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocused(Z)V

    .line 872
    new-instance v2, Landroid/graphics/Rect;

    const/4 v5, 0x0

    aget v9, p7, v5

    const/4 v14, 0x1

    aget v15, p7, v14

    aget v13, p7, v13

    const/4 v14, 0x3

    aget v14, p7, v14

    invoke-direct {v2, v9, v15, v13, v14}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 873
    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->setBoundsInParent(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;)V

    .line 875
    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    .line 877
    array-length v2, v3

    move v9, v5

    :goto_11
    if-ge v9, v2, :cond_19

    aget v13, v3, v9

    .line 878
    iget-object v14, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v14}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v14

    invoke-virtual {v1, v14, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    .line 877
    add-int/lit8 v9, v9, 0x1

    goto :goto_11

    .line 881
    :cond_19
    move-object/from16 v2, p13

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setViewIdResourceName(Ljava/lang/String;)V

    .line 883
    and-int/lit8 v2, v4, 0x40

    if-eqz v2, :cond_1a

    .line 884
    sget-object v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SET_SELECTION:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 885
    sget-object v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_CUT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 886
    sget-object v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_COPY:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 887
    sget-object v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PASTE:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 888
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEditable(Z)V

    goto :goto_12

    .line 883
    :cond_1a
    const/4 v2, 0x1

    .line 891
    :goto_12
    and-int/lit16 v3, v4, 0x800

    if-eqz v3, :cond_1b

    move v3, v2

    goto :goto_13

    :cond_1b
    move v3, v5

    :goto_13
    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setMultiLine(Z)V

    .line 892
    and-int/lit8 v3, v4, 0x10

    if-eqz v3, :cond_1c

    move v3, v2

    goto :goto_14

    :cond_1c
    move v3, v5

    :goto_14
    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentInvalid(Z)V

    .line 894
    if-eqz v6, :cond_1d

    .line 895
    invoke-direct {v0, v6, v10}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->addSpansToText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setHintText(Ljava/lang/CharSequence;)V

    .line 899
    :cond_1d
    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 900
    if-eqz v7, :cond_1e

    .line 901
    const-string v6, "AccessibilityNodeInfo.geckoRole"

    invoke-virtual {v3, v6, v7}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 903
    :cond_1e
    if-eqz v8, :cond_1f

    .line 904
    const-string v6, "AccessibilityNodeInfo.roleDescription"

    invoke-virtual {v3, v6, v8}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 906
    :cond_1f
    if-eqz v12, :cond_20

    .line 909
    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$sfgetsHtmlGranularities()[Ljava/lang/String;

    move-result-object v6

    .line 910
    const-string v7, ","

    invoke-static {v7, v6}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 909
    const-string v7, "ACTION_ARGUMENT_HTML_ELEMENT_STRING_VALUES"

    invoke-virtual {v3, v7, v6}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 913
    :cond_20
    if-eqz v11, :cond_21

    .line 914
    invoke-virtual {v1, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->setInputType(I)V

    .line 917
    :cond_21
    const/high16 v3, 0x20000

    and-int/2addr v3, v4

    if-eqz v3, :cond_23

    .line 918
    const/high16 v3, 0x40000

    and-int/2addr v3, v4

    if-eqz v3, :cond_22

    .line 919
    sget-object v3, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_EXPAND:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->removeAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)Z

    .line 920
    sget-object v3, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_COLLAPSE:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_15

    .line 922
    :cond_22
    sget-object v3, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_COLLAPSE:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->removeAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)Z

    .line 923
    sget-object v3, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_EXPAND:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 927
    :cond_23
    :goto_15
    and-int/lit8 v3, v4, 0x20

    if-eqz v3, :cond_24

    move v13, v2

    goto :goto_16

    :cond_24
    move v13, v5

    :goto_16
    invoke-virtual {v1, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContextClickable(Z)V

    .line 928
    return-void
.end method

.method private populateNodeRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;IFFFZ)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 975
    invoke-static {p2, p3, p4, p5}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    move-result-object p2

    .line 976
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    .line 978
    if-eqz p6, :cond_1

    .line 980
    cmpl-float p2, p5, p3

    if-lez p2, :cond_0

    .line 981
    sget-object p2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 983
    :cond_0
    cmpg-float p2, p5, p4

    if-gez p2, :cond_1

    .line 984
    sget-object p2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 987
    :cond_1
    return-void
.end method

.method private sendEventNative(IIILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
        stubName = "SendEvent"
    .end annotation

    .line 736
    new-instance v6, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;-><init>(Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;IIILorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-static {v6}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 743
    return-void
.end method

.method private setAttached(Z)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 687
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fputmAttached(Lorg/mozilla/geckoview/SessionAccessibility;Z)V

    .line 688
    return-void
.end method

.method private setBoundsInParent(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;)V
    .locals 0

    .line 937
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    .line 938
    return-void
.end method

.method private setCheckedLegacy(Landroid/view/accessibility/AccessibilityNodeInfo;Z)V
    .locals 0

    .line 932
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    .line 933
    return-void
.end method


# virtual methods
.method public native changeValueBySteps(ID)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native click(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native copy(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native cut(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method protected disposeNative()V
    .locals 1

    .line 693
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public native exploreByTouch(IFF)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native getNodeClassName(I)I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "current"
    .end annotation
.end method

.method public native getNodeInfo(ILandroid/view/accessibility/AccessibilityNodeInfo;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "current"
    .end annotation
.end method

.method public native navigateText(IIIIZZ)Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "current"
    .end annotation
.end method

.method public native paste(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native pivotNative(IIZZ)Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "current"
        stubName = "Pivot"
    .end annotation
.end method

.method public native setSelection(III)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native setText(ILjava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method
