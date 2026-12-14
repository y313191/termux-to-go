.class public final Lorg/mozilla/geckoview/Autofill$Session;
.super Ljava/lang/Object;
.source "Autofill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Session"
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "AutofillSession"


# instance fields
.field private mCurrentIndex:I

.field private mFocusedUuid:Ljava/lang/String;

.field private final mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mId:Ljava/lang/String;

.field private mIdToNode:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation
.end field

.field private mRoot:Lorg/mozilla/geckoview/Autofill$Node;

.field private mUuidToNodeData:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/Autofill$NodeData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 176
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    .line 177
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 180
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 188
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 190
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->clear(Ljava/lang/String;)V

    .line 191
    return-void
.end method


# virtual methods
.method addNode(Lorg/mozilla/geckoview/Autofill$Node;)V
    .locals 3

    .line 319
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 320
    if-nez v0, :cond_0

    .line 321
    iget v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    .line 322
    new-instance v1, Lorg/mozilla/geckoview/Autofill$NodeData;

    invoke-direct {v1, v0, p1}, Lorg/mozilla/geckoview/Autofill$NodeData;-><init>(ILorg/mozilla/geckoview/Autofill$Node;)V

    .line 323
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    move-object v0, v1

    goto :goto_0

    .line 325
    :cond_0
    iput-object p1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->node:Lorg/mozilla/geckoview/Autofill$Node;

    .line 328
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    iget v0, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    invoke-virtual {v1, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 329
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/Autofill$Node;

    .line 330
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 331
    goto :goto_1

    .line 332
    :cond_1
    return-void
.end method

.method addRoot(Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 304
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Node;->addChild(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$Node;

    .line 305
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 306
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object p1

    iput-object p2, p1, Lorg/mozilla/geckoview/Autofill$NodeData;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 307
    return-void
.end method

.method public autofill(Landroid/util/SparseArray;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    .line 249
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 251
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 252
    return-void

    .line 255
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 257
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 258
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 259
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(I)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v3

    .line 260
    const-string v4, "AutofillSession"

    if-nez v3, :cond_1

    .line 261
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not find node id="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    goto :goto_1

    .line 265
    :cond_1
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 271
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v5

    if-ne v3, v5, :cond_2

    .line 274
    const-string v2, "Ignoring autofill on session root."

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    goto :goto_1

    .line 278
    :cond_2
    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v4

    .line 279
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 280
    new-instance v5, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v5}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    :cond_3
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 285
    :cond_4
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/Autofill$Node;

    .line 286
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    .line 287
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    iget-object v2, v2, Lorg/mozilla/geckoview/Autofill$NodeData;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 289
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 290
    goto :goto_2

    .line 291
    :cond_5
    return-void
.end method

.method clear(Ljava/lang/String;)V
    .locals 1

    .line 211
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 212
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 213
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getDefaultDimensions()Landroid/graphics/Rect;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/Autofill$Node;->newDummyRoot(Landroid/graphics/Rect;Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 214
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    .line 215
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    .line 216
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 217
    return-void
.end method

.method public dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;
    .locals 1

    .line 237
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 238
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    return-object p1
.end method

.method public fillViewStructure(Landroid/view/View;Landroid/view/ViewStructure;I)V
    .locals 1

    .line 472
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 473
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 474
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 475
    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    :goto_1
    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/mozilla/geckoview/Autofill$Session;->fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V

    .line 476
    return-void
.end method

.method public fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V
    .locals 8

    .line 492
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 498
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    .line 499
    if-nez v0, :cond_0

    .line 500
    return-void

    .line 503
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getAutofillId()Landroid/view/autofill/AutofillId;

    move-result-object v1

    iget v2, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    invoke-virtual {p3, v1, v2}, Landroid/view/ViewStructure;->setAutofillId(Landroid/view/autofill/AutofillId;I)V

    .line 504
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDomain()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/view/ViewStructure;->setWebDomain(Ljava/lang/String;)V

    .line 505
    iget-object v1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    invoke-static {v1}, Landroid/view/autofill/AutofillValue;->forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/view/ViewStructure;->setAutofillValue(Landroid/view/autofill/AutofillValue;)V

    .line 507
    iget v0, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1, v1, v1}, Landroid/view/ViewStructure;->setId(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v7

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p3

    invoke-virtual/range {v1 .. v7}, Landroid/view/ViewStructure;->setDimens(IIIIII)V

    .line 511
    nop

    .line 512
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/view/ViewStructure;->newHtmlInfoBuilder(Ljava/lang/String;)Landroid/view/ViewStructure$HtmlInfo$Builder;

    move-result-object v0

    .line 513
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getAttributes()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 514
    invoke-virtual {p1, v2}, Lorg/mozilla/geckoview/Autofill$Node;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewStructure$HtmlInfo$Builder;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewStructure$HtmlInfo$Builder;

    .line 515
    goto :goto_0

    .line 517
    :cond_1
    invoke-virtual {v0}, Landroid/view/ViewStructure$HtmlInfo$Builder;->build()Landroid/view/ViewStructure$HtmlInfo;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/view/ViewStructure;->setHtmlInfo(Landroid/view/ViewStructure$HtmlInfo;)V

    .line 519
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/view/ViewStructure;->setChildCount(I)V

    .line 520
    nop

    .line 522
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/geckoview/Autofill$Node;

    .line 523
    invoke-virtual {p3, v2}, Landroid/view/ViewStructure;->newChild(I)Landroid/view/ViewStructure;

    move-result-object v4

    .line 524
    invoke-virtual {p0, v3, p2, v4, p4}, Lorg/mozilla/geckoview/Autofill$Session;->fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V

    .line 525
    add-int/lit8 v2, v2, 0x1

    .line 526
    goto :goto_1

    .line 528
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p4

    const-string v0, "input"

    const/4 v3, -0x1

    const/4 v4, 0x1

    sparse-switch p4, :sswitch_data_0

    :cond_3
    goto :goto_2

    :sswitch_0
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    move p2, v1

    goto :goto_3

    :sswitch_1
    const-string p4, "textarea"

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    move p2, v4

    goto :goto_3

    :goto_2
    move p2, v3

    :goto_3
    packed-switch p2, :pswitch_data_0

    .line 539
    if-lez v2, :cond_5

    .line 540
    const-string p2, "android.view.ViewGroup"

    invoke-virtual {p3, p2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    goto :goto_5

    .line 531
    :pswitch_0
    const-string p2, "android.widget.EditText"

    invoke-virtual {p3, p2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    .line 532
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getEnabled()Z

    move-result p2

    invoke-virtual {p3, p2}, Landroid/view/ViewStructure;->setEnabled(Z)V

    .line 533
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getFocusable()Z

    move-result p2

    invoke-virtual {p3, p2}, Landroid/view/ViewStructure;->setFocusable(Z)V

    .line 534
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    invoke-virtual {p3, p2}, Landroid/view/ViewStructure;->setFocused(Z)V

    .line 535
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z

    move-result p2

    if-eqz p2, :cond_4

    goto :goto_4

    :cond_4
    const/4 v1, 0x4

    :goto_4
    invoke-virtual {p3, v1}, Landroid/view/ViewStructure;->setVisibility(I)V

    .line 536
    invoke-virtual {p3, v4}, Landroid/view/ViewStructure;->setAutofillType(I)V

    .line 537
    goto :goto_5

    .line 542
    :cond_5
    const-string p2, "android.view.View"

    invoke-virtual {p3, p2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    .line 547
    :goto_5
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 548
    return-void

    .line 552
    :cond_6
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getHint()I

    move-result p2

    packed-switch p2, :pswitch_data_1

    .line 590
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getInputType()I

    move-result p2

    packed-switch p2, :pswitch_data_2

    .line 616
    return-void

    .line 578
    :pswitch_1
    const-string p1, "username"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 579
    const/16 p1, 0xa1

    invoke-virtual {p3, p1}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 582
    return-void

    .line 571
    :pswitch_2
    const/16 p1, 0x11

    invoke-virtual {p3, p1}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 574
    return-void

    .line 563
    :pswitch_3
    const-string p1, "password"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 564
    const/16 p1, 0xe1

    invoke-virtual {p3, p1}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 567
    return-void

    .line 555
    :pswitch_4
    const-string p1, "emailAddress"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 556
    const/16 p1, 0x21

    invoke-virtual {p3, p1}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 559
    return-void

    .line 598
    :pswitch_5
    const-string p1, "phone"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 599
    const/4 p1, 0x3

    invoke-virtual {p3, p1}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 600
    return-void

    .line 593
    :pswitch_6
    const/4 p1, 0x2

    invoke-virtual {p3, p1}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 594
    return-void

    .line 604
    :pswitch_7
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x1b

    if-lt p2, p4, :cond_8

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getHint()I

    move-result p2

    if-eq p2, v3, :cond_7

    .line 605
    goto :goto_6

    .line 607
    :cond_7
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDatalist()[Ljava/lang/String;

    move-result-object p1

    .line 608
    if-eqz p1, :cond_8

    array-length p2, p1

    if-lez p2, :cond_8

    .line 609
    invoke-virtual {p3, v4}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 610
    invoke-virtual {p3, p1}, Landroid/view/ViewStructure;->setAutofillOptions([Ljava/lang/CharSequence;)V

    .line 618
    :cond_8
    :goto_6
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x3bcc48c6 -> :sswitch_1
        0x5fb57ca -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch
.end method

.method public getDefaultDimensions()Landroid/graphics/Rect;
    .locals 2

    .line 200
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 201
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 202
    return-object v0
.end method

.method public getFocused()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 372
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    return-object v0
.end method

.method public getFocusedData()Lorg/mozilla/geckoview/Autofill$NodeData;
    .locals 1

    .line 391
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 392
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method getId()Ljava/lang/String;
    .locals 1

    .line 440
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    return-object v0
.end method

.method getNode(I)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 420
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/Autofill$Node;

    return-object p1
.end method

.method getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 2

    .line 403
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 404
    return-object v0

    .line 406
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 407
    if-nez p1, :cond_1

    .line 408
    return-object v0

    .line 410
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/Autofill$NodeData;->node:Lorg/mozilla/geckoview/Autofill$Node;

    return-object p1
.end method

.method public getRoot()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 431
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    return-object v0
.end method

.method isEmpty()Z
    .locals 2

    .line 226
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z
    .locals 7

    .line 342
    invoke-static {p1}, Lorg/mozilla/geckoview/Autofill$Node;->-$$Nest$fgetmSessionId(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Requesting visibility for older session "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/mozilla/geckoview/Autofill$Node;->-$$Nest$fgetmSessionId(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSession"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    return v1

    .line 346
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    const/4 v2, 0x1

    if-ne v0, p1, :cond_1

    .line 348
    return v2

    .line 350
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 351
    if-nez v0, :cond_2

    .line 352
    return v1

    .line 354
    :cond_2
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v3

    .line 355
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 357
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v4

    invoke-virtual {v4}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_3
    move-object v4, v5

    .line 358
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v5

    .line 360
    :cond_4
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    :cond_5
    if-eqz v3, :cond_7

    .line 361
    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    :cond_6
    move v1, v2

    goto :goto_1

    :cond_7
    nop

    .line 360
    :goto_1
    return v1
.end method

.method setFocus(Lorg/mozilla/geckoview/Autofill$Node;)V
    .locals 0

    .line 381
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 382
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Session {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 447
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    .line 448
    nop

    .line 449
    const-string v2, "id="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 450
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 451
    const-string v3, ", focused="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 452
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 453
    const-string v3, ", focusedRoot="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 455
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 454
    :goto_0
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 456
    const-string v2, ", root="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 457
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 458
    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 459
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
