.class final Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;
.super Landroid/view/accessibility/AccessibilityNodeProvider;
.source "SessionAccessibility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/SessionAccessibility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "NodeProvider"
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

    .line 180
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-direct {p0}, Landroid/view/accessibility/AccessibilityNodeProvider;-><init>()V

    return-void
.end method

.method private getNodeFromGecko(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 4

    .line 369
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 370
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->obtainNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 371
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v1, v1, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v1, p1, v0}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->getNodeInfo(ILandroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 374
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 375
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 377
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 378
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v2, v2, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToScreenMatrix(Landroid/graphics/Matrix;)V

    .line 379
    const/4 v2, 0x2

    new-array v2, v2, [F

    .line 380
    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 381
    const/4 v1, 0x0

    aget v1, v2, v1

    float-to-int v1, v1

    const/4 v3, 0x1

    aget v2, v2, v3

    float-to-int v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    .line 382
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    .line 384
    return-object v0
.end method

.method private obtainNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 1

    .line 365
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 2

    .line 183
    nop

    .line 184
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAttached(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 185
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->getNodeFromGecko(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    goto :goto_0

    .line 184
    :cond_0
    const/4 v0, 0x0

    .line 188
    :goto_0
    if-nez v0, :cond_2

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to retrieve accessible node virtualDescendantId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " mAttached="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAttached(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GeckoAccessibility"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    const/4 p1, -0x1

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->obtainNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 196
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 198
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 200
    :cond_1
    const-string p1, "android.webkit.WebView"

    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 203
    :cond_2
    return-object v0
.end method

.method public findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 1

    .line 347
    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 349
    :pswitch_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAccessibilityFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 350
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAccessibilityFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    .line 354
    :pswitch_1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 355
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    .line 360
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroid/view/accessibility/AccessibilityNodeProvider;->findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public performAction(IILandroid/os/Bundle;)Z
    .locals 9

    .line 211
    const-string v3, "ACTION_ARGUMENT_HTML_ELEMENT_STRING"

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    sparse-switch p2, :sswitch_data_0

    .line 342
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result v0

    return v0

    .line 331
    :sswitch_0
    if-nez p3, :cond_0

    .line 332
    return v7

    .line 334
    :cond_0
    nop

    .line 335
    const-string v0, "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 336
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAttached(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 337
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v2, v2, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v2, p1, v0}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->setText(ILjava/lang/String;)V

    .line 339
    :cond_1
    return v8

    .line 312
    :sswitch_1
    if-nez p3, :cond_2

    .line 313
    return v7

    .line 315
    :cond_2
    nop

    .line 316
    const-string v0, "ACTION_ARGUMENT_SELECTION_START_INT"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 317
    nop

    .line 318
    const-string v3, "ACTION_ARGUMENT_SELECTION_END_INT"

    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 319
    iget-object v3, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v3, v3, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v3, p1, v0, v2}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->setSelection(III)V

    .line 320
    return v8

    .line 322
    :sswitch_2
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->cut(I)V

    .line 323
    return v8

    .line 328
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->paste(I)V

    .line 329
    return v8

    .line 325
    :sswitch_4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->copy(I)V

    .line 326
    return v8

    .line 248
    :sswitch_5
    if-ne p1, v6, :cond_3

    .line 250
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 251
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    .line 253
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v1

    .line 254
    const-wide v2, -0x4016666666666666L    # -0.8

    invoke-static {v2, v3}, Lorg/mozilla/geckoview/ScreenLength;->fromVisualViewportHeight(D)Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v2

    .line 252
    invoke-virtual {v0, v1, v2, v8}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    goto :goto_0

    .line 257
    :cond_3
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    invoke-virtual {v0, p1, v2, v3}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->changeValueBySteps(ID)V

    .line 259
    :goto_0
    return v8

    .line 235
    :sswitch_6
    if-ne p1, v6, :cond_4

    .line 237
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 238
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    .line 240
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v1

    .line 241
    const-wide v2, 0x3fe999999999999aL    # 0.8

    invoke-static {v2, v3}, Lorg/mozilla/geckoview/ScreenLength;->fromVisualViewportHeight(D)Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v2

    .line 239
    invoke-virtual {v0, v1, v2, v8}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    goto :goto_1

    .line 244
    :cond_4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, p1, v2, v3}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->changeValueBySteps(ID)V

    .line 246
    :goto_1
    return v8

    .line 273
    :sswitch_7
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mrequestViewFocus(Lorg/mozilla/geckoview/SessionAccessibility;)V

    .line 274
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 276
    if-eqz p3, :cond_5

    .line 277
    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    .line 278
    :cond_5
    nop

    :goto_2
    nop

    .line 274
    invoke-static {v0, p1, v4, v7, v7}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mpivot(Lorg/mozilla/geckoview/SessionAccessibility;ILjava/lang/String;ZZ)Z

    move-result v0

    return v0

    .line 264
    :sswitch_8
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mrequestViewFocus(Lorg/mozilla/geckoview/SessionAccessibility;)V

    .line 265
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 267
    if-eqz p3, :cond_6

    .line 268
    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    .line 269
    :cond_6
    nop

    :goto_3
    nop

    .line 265
    invoke-static {v0, p1, v4, v8, v7}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mpivot(Lorg/mozilla/geckoview/SessionAccessibility;ILjava/lang/String;ZZ)Z

    move-result v0

    return v0

    .line 292
    :sswitch_9
    if-nez p3, :cond_7

    .line 293
    return v7

    .line 295
    :cond_7
    nop

    .line 296
    const-string v3, "ACTION_ARGUMENT_MOVEMENT_GRANULARITY_INT"

    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 297
    const v4, -0x10642ac0

    if-gt v3, v4, :cond_8

    .line 300
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    goto :goto_5

    .line 301
    :cond_8
    if-lez v3, :cond_a

    .line 302
    nop

    .line 303
    const-string v4, "ACTION_ARGUMENT_EXTEND_SELECTION_BOOLEAN"

    invoke-virtual {p3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    .line 305
    const/16 v2, 0x100

    if-ne p2, v2, :cond_9

    move v5, v8

    goto :goto_4

    :cond_9
    move v5, v7

    .line 307
    :goto_4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmStartOffset(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v4

    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmEndOffset(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v7

    move v1, p1

    move v2, v3

    move v3, v4

    move v4, v7

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->navigateText(IIIIZZ)Z

    move-result v0

    return v0

    .line 310
    :cond_a
    :goto_5
    return v8

    .line 213
    :sswitch_a
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    const/high16 v2, 0x10000

    invoke-virtual {v0, v2, p1, v6, v5}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 218
    return v8

    .line 220
    :sswitch_b
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 223
    if-ne p1, v6, :cond_b

    const/16 v6, 0xf

    .line 220
    :cond_b
    const v2, 0x8000

    invoke-virtual {v0, v2, p1, v6, v5}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 225
    return v8

    .line 233
    :sswitch_c
    return v8

    .line 229
    :sswitch_d
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    .line 230
    return v8

    .line 261
    :sswitch_e
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    .line 262
    return v8

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_e
        0x10 -> :sswitch_d
        0x20 -> :sswitch_c
        0x40 -> :sswitch_b
        0x80 -> :sswitch_a
        0x100 -> :sswitch_9
        0x200 -> :sswitch_9
        0x400 -> :sswitch_8
        0x800 -> :sswitch_7
        0x1000 -> :sswitch_6
        0x2000 -> :sswitch_5
        0x4000 -> :sswitch_4
        0x8000 -> :sswitch_3
        0x10000 -> :sswitch_2
        0x20000 -> :sswitch_1
        0x40000 -> :sswitch_d
        0x80000 -> :sswitch_d
        0x200000 -> :sswitch_0
    .end sparse-switch
.end method
